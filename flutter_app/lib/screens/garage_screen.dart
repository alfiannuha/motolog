import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../api.dart';
import '../app/app_providers.dart';
import '../components.dart';
import '../core/database/app_database.dart';
import '../core/sync/sync_conflict_button.dart';
import '../core/sync/sync_conflicts_provider.dart';
import '../logic/documents.dart';
import '../logic/format.dart';
import '../main.dart';
import '../models.dart';
import '../ui.dart';

class GarageScreen extends ConsumerWidget {
  const GarageScreen({
    super.key,
    required this.vehicles,
    required this.error,
    required this.activeVehicleId,
    required this.onRefresh,
    required this.onOpenVehicle,
  });

  final List<Vehicle>? vehicles;
  final String? error;
  final String? activeVehicleId;
  final Future<void> Function() onRefresh;
  final ValueChanged<String> onOpenVehicle;

  Future<void> _openAdd(
    BuildContext context,
    Future<void> Function() reload,
  ) async {
    await showFormDialog(
      context: context,
      title: 'Tambah kendaraan',
      builder: (sheetContext) => _AddVehicleForm(
        onSaved: () {
          Navigator.pop(sheetContext);
          reload();
        },
      ),
    );
  }

  Future<void> _logout(BuildContext context, WidgetRef ref) async {
    final ok = await confirmAction(
      context,
      title: 'Keluar',
      message: 'Kunci aplikasi dan minta PIN lagi?',
      confirmLabel: 'Keluar',
    );
    if (!ok || !context.mounted) return;
    await ref.read(apiProvider).clearToken();
    if (context.mounted) pushLocked(context);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tokens = context.tokens;
    final queue = ref.watch(syncQueueProvider).value ?? const <SyncQueueRow>[];
    final queueStatus = {for (final row in queue) row.entityId: row.status};
    return Scaffold(
      appBar: AppBar(
        title: const Text('Garasi'),
        actions: [
          const SyncConflictButton(),
          PopupMenuButton<String>(
            tooltip: 'Menu',
            color: tokens.surfaceAlt,
            icon: const Icon(Icons.more_horiz_rounded),
            onSelected: (value) {
              if (value == 'logout') _logout(context, ref);
            },
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'logout', child: Text('Keluar')),
            ],
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openAdd(context, onRefresh),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Tambah'),
      ),
      body: RefreshIndicator(
        onRefresh: onRefresh,
        child: _buildBody(context, tokens, queueStatus),
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    MotoLogTokens tokens,
    Map<String, String> queueStatus,
  ) {
    if (error != null) {
      return ListView(
        padding: const EdgeInsets.all(MotoSpacing.screen),
        children: [ErrorBox(message: error!, onRetry: onRefresh)],
      );
    }
    final list = vehicles;
    if (list == null) {
      return const ListSkeleton(count: 3);
    }
    if (list.isEmpty) {
      return ListView(
        padding: const EdgeInsets.symmetric(horizontal: MotoSpacing.screen),
        children: [
          const SizedBox(height: 64),
          EmptyState(
            icon: Icons.garage_outlined,
            title: 'Belum ada kendaraan',
            message:
                'Tambahkan kendaraan untuk mulai mencatat servis, BBM, dan perjalanan.',
            actionLabel: 'Tambah kendaraan',
            onAction: () => _openAdd(context, onRefresh),
          ),
        ],
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(
        MotoSpacing.screen,
        MotoSpacing.sm,
        MotoSpacing.screen,
        96,
      ),
      itemCount: list.length,
      separatorBuilder: (_, _) => const SizedBox(height: MotoSpacing.md),
      itemBuilder: (context, index) {
        final vehicle = list[index];
        return _GarageCard(
          vehicle: vehicle,
          queueStatus: queueStatus[vehicle.id],
          active: vehicle.id == activeVehicleId,
          index: index,
          onTap: () => onOpenVehicle(vehicle.id),
        );
      },
    );
  }
}

class _GarageCard extends StatelessWidget {
  const _GarageCard({
    required this.vehicle,
    required this.queueStatus,
    required this.active,
    required this.index,
    required this.onTap,
  });

  final Vehicle vehicle;
  final String? queueStatus;
  final bool active;
  final int index;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final isCar = vehicle.vehicleType == 'car';
    final urgentDue = documentReminders(
      vehicle,
    ).where((due) => due.urgent).firstOrNull;
    return EntranceItem(
      index: index,
      child: MotoCard(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            border: Border(
              left: BorderSide(
                color: active ? tokens.accent : Colors.transparent,
                width: 3,
              ),
            ),
          ),
          padding: const EdgeInsets.all(MotoSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: tokens.surfaceAlt,
                      borderRadius: BorderRadius.circular(
                        MotoDims.controlRadius,
                      ),
                    ),
                    child: Icon(
                      isCar
                          ? Icons.directions_car_rounded
                          : Icons.two_wheeler_rounded,
                      color: active ? tokens.accent : tokens.textSecondary,
                    ),
                  ),
                  const SizedBox(width: MotoSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                vehicle.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: MotoType.cardTitle.copyWith(
                                  color: tokens.textPrimary,
                                  fontSize: MotoType.title,
                                ),
                              ),
                            ),
                            if (active) ...[
                              const SizedBox(width: MotoSpacing.sm),
                              Text(
                                'AKTIF',
                                style: MotoType.overline.copyWith(
                                  color: tokens.accent,
                                ),
                              ),
                            ],
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(
                          [
                            vehicle.licensePlate,
                            if (vehicle.manufactureYear != null)
                              '${vehicle.manufactureYear}',
                            vehicle.kindLabel,
                          ].join(' · '),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: MotoType.captionStyle.copyWith(
                            color: tokens.textSecondary,
                          ),
                        ),
                        if (urgentDue != null) ...[
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Icon(
                                Icons.description_outlined,
                                size: 13,
                                color: tokens.statusOverdue,
                              ),
                              const SizedBox(width: 4),
                              Flexible(
                                child: Text(
                                  '${urgentDue.label}: ${urgentDue.statusLabel}',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: MotoType.captionStyle.copyWith(
                                    color: tokens.statusOverdue,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                        if (queueStatus != null ||
                            vehicle.syncStatus != 'synced') ...[
                          const SizedBox(height: 4),
                          SyncStatusBadge(conflict: queueStatus == 'conflict'),
                        ],
                      ],
                    ),
                  ),
                  Icon(Icons.chevron_right_rounded, color: tokens.textMuted),
                ],
              ),
              const SizedBox(height: MotoSpacing.lg),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Odometer',
                          style: MotoType.captionStyle.copyWith(
                            color: tokens.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          Format.km(vehicle.displayOdometer),
                          style: MotoType.statStyle.copyWith(
                            color: tokens.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        vehicle.lastServiceDate == null
                            ? 'Belum ada servis'
                            : 'Servis terakhir ${Format.date(vehicle.lastServiceDate)}',
                        style: MotoType.captionStyle.copyWith(
                          color: tokens.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${vehicle.logCount} catatan · ${Format.rupiah(vehicle.lastTotalCost)}',
                        style: MotoType.captionStyle.copyWith(
                          color: tokens.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AddVehicleForm extends ConsumerStatefulWidget {
  const _AddVehicleForm({required this.onSaved});
  final VoidCallback onSaved;

  @override
  ConsumerState<_AddVehicleForm> createState() => _AddVehicleFormState();
}

class _AddVehicleFormState extends ConsumerState<_AddVehicleForm> {
  final _name = TextEditingController();
  final _plate = TextEditingController();
  final _year = TextEditingController();
  final _odometer = TextEditingController();
  String _type = 'motorcycle';
  String _transmission = 'matic';
  String? _error;
  bool _busy = false;

  @override
  void dispose() {
    _name.dispose();
    _plate.dispose();
    _year.dispose();
    _odometer.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await ref
          .read(vehicleRepositoryProvider)
          .create(
            name: _name.text,
            licensePlate: _plate.text,
            vehicleType: _type,
            transmissionType: _type == 'car' ? '' : _transmission,
            manufactureYear: _year.text,
            currentOdometer: _odometer.text,
          );
      if (!mounted) return;
      widget.onSaved();
    } on ApiException catch (error) {
      if (!mounted) return;
      setState(() {
        _busy = false;
        _error = error.message;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: _name,
          textCapitalization: TextCapitalization.words,
          decoration: const InputDecoration(labelText: 'Nama kendaraan'),
        ),
        const SizedBox(height: MotoSpacing.md),
        TextField(
          controller: _plate,
          textCapitalization: TextCapitalization.characters,
          decoration: const InputDecoration(labelText: 'Plat nomor'),
        ),
        const SizedBox(height: MotoSpacing.md),
        Row(
          children: [
            Expanded(
              child: DropdownButtonFormField<String>(
                initialValue: _type,
                decoration: const InputDecoration(labelText: 'Jenis'),
                items: const [
                  DropdownMenuItem(value: 'motorcycle', child: Text('Motor')),
                  DropdownMenuItem(value: 'car', child: Text('Mobil')),
                ],
                onChanged: (value) =>
                    setState(() => _type = value ?? 'motorcycle'),
              ),
            ),
            const SizedBox(width: MotoSpacing.md),
            if (_type == 'motorcycle')
              Expanded(
                child: DropdownButtonFormField<String>(
                  initialValue: _transmission,
                  decoration: const InputDecoration(labelText: 'Transmisi'),
                  items: const [
                    DropdownMenuItem(value: 'matic', child: Text('Matic')),
                    DropdownMenuItem(value: 'manual', child: Text('Manual')),
                  ],
                  onChanged: (value) =>
                      setState(() => _transmission = value ?? 'matic'),
                ),
              ),
          ],
        ),
        const SizedBox(height: MotoSpacing.md),
        Row(
          children: [
            SizedBox(
              width: 110,
              child: TextField(
                controller: _year,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Tahun'),
              ),
            ),
            const SizedBox(width: MotoSpacing.md),
            Expanded(
              child: TextField(
                controller: _odometer,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Odometer (km)'),
              ),
            ),
          ],
        ),
        if (_error != null) ...[
          const SizedBox(height: MotoSpacing.md),
          ErrorBox(message: _error!),
        ],
        const SizedBox(height: MotoSpacing.lg),
        FilledButton(
          onPressed: _busy ? null : _save,
          child: _busy
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Text('Simpan kendaraan'),
        ),
      ],
    );
  }
}
