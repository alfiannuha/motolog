import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../api.dart';
import '../app/app_providers.dart';
import '../components.dart';
import '../core/database/app_database.dart';
import '../core/sync/sync_conflicts_provider.dart';
import '../features/overview/application/overview_provider.dart';
import '../logic/format.dart';
import '../logic/fuel.dart';
import '../main.dart';
import '../models.dart';
import '../ui.dart';

class FuelTab extends ConsumerStatefulWidget {
  const FuelTab({
    super.key,
    required this.vehicleId,
    required this.odometer,
    required this.onChanged,
  });

  final String vehicleId;
  final int odometer;
  final Future<void> Function() onChanged;

  @override
  ConsumerState<FuelTab> createState() => _FuelTabState();
}

class _FuelTabState extends ConsumerState<FuelTab> {
  final _hidden = <String>{};

  Future<void> _load() async {
    await ref.read(overviewProvider(widget.vehicleId).notifier).load();
  }

  Future<void> _openAdd() async {
    await showFormDialog(
      context: context,
      title: 'Catat BBM',
      builder: (sheetContext) => FuelForm(
        vehicleId: widget.vehicleId,
        odometer: widget.odometer,
        onSaved: () {
          Navigator.pop(sheetContext);
          widget.onChanged();
        },
      ),
    );
  }

  Future<void> _openEdit(FuelLog log) async {
    await showFormDialog(
      context: context,
      title: 'Ubah catatan BBM',
      builder: (sheetContext) => FuelForm(
        vehicleId: widget.vehicleId,
        odometer: widget.odometer,
        initial: log,
        onSaved: () {
          Navigator.pop(sheetContext);
          widget.onChanged();
        },
      ),
    );
  }

  Future<bool> _confirmDelete(FuelLog log) async {
    return confirmAction(
      context,
      title: 'Hapus catatan BBM',
      message: 'Hapus pengisian ${Format.date(log.logDate)}?',
      confirmLabel: 'Hapus',
    );
  }

  Future<void> _delete(FuelLog log) async {
    final ok = await _confirmDelete(log);
    if (!ok || !mounted) return;
    setState(() => _hidden.add(log.id));
    await _deleteSilently(log);
  }

  Future<void> _deleteSilently(FuelLog log) async {
    try {
      await ref.read(fuelRepositoryProvider).delete(log);
      await widget.onChanged();
      if (mounted) setState(() => _hidden.remove(log.id));
      if (mounted) showSnack(context, 'Catatan BBM dihapus');
    } on ApiException catch (error) {
      if (mounted) {
        setState(() => _hidden.remove(log.id));
        showSnack(context, error.message);
        await _load();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final overviewState = ref.watch(overviewProvider(widget.vehicleId));
    ref.listen(overviewProvider(widget.vehicleId).select((s) => s.locked), (
      _,
      locked,
    ) {
      if (locked) pushLocked(context);
    });
    final queue = ref.watch(syncQueueProvider).value ?? const <SyncQueueRow>[];
    final queueStatus = {for (final row in queue) row.entityId: row.status};
    final logs = overviewState.overview?.fuel
        .where((log) => !_hidden.contains(log.id))
        .toList();
    final error = logs == null ? overviewState.error : null;
    if (error != null) {
      return ListView(
        padding: const EdgeInsets.all(MotoSpacing.screen),
        children: [ErrorBox(message: error, onRetry: _load)],
      );
    }
    if (logs == null) return const ListSkeleton(count: 3);
    final stats = buildFuelStats(
      logs
          .map(
            (log) => FuelLogInput(
              odometer: log.odometer,
              liters: log.liters,
              totalCost: log.totalCost,
              isFullTank: log.isFullTank,
              logDate: log.logDate,
            ),
          )
          .toList(),
    );
    return RefreshIndicator(
      onRefresh: _load,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          MotoSpacing.screen,
          MotoSpacing.md,
          MotoSpacing.screen,
          MotoSpacing.xxxl,
        ),
        children: [
          MotoCard(
            child: Padding(
              padding: const EdgeInsets.all(MotoSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Konsumsi BBM',
                          style: MotoType.sectionHeading.copyWith(
                            color: tokens.textPrimary,
                          ),
                        ),
                      ),
                      FilledButton.icon(
                        onPressed: _openAdd,
                        icon: const Icon(Icons.add_rounded, size: 18),
                        label: const Text('Catat'),
                        style: FilledButton.styleFrom(
                          minimumSize: const Size(0, 40),
                          padding: const EdgeInsets.symmetric(
                            horizontal: MotoSpacing.md,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: MotoSpacing.lg),
                  Wrap(
                    spacing: MotoSpacing.xl,
                    runSpacing: MotoSpacing.md,
                    children: [
                      StatTile(
                        label: 'Rata-rata',
                        value: stats.averageKmPerLiter == null
                            ? '-'
                            : Format.number(
                                stats.averageKmPerLiter!,
                                decimals: 1,
                              ),
                        unit: stats.averageKmPerLiter == null ? null : 'km/L',
                        emphasized: true,
                      ),
                      StatTile(
                        label: 'Terakhir',
                        value: stats.lastKmPerLiter == null
                            ? '-'
                            : '${Format.number(stats.lastKmPerLiter!, decimals: 1)} km/L',
                      ),
                      StatTile(
                        label: 'Biaya/km',
                        value: stats.costPerKm == null
                            ? '-'
                            : Format.rupiah(stats.costPerKm!),
                      ),
                      StatTile(
                        label: 'Total',
                        value: Format.rupiah(stats.totalCost),
                      ),
                      StatTile(
                        label: 'Jarak tercatat',
                        value: Format.km(stats.trackedKm),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: MotoSpacing.md),
          if (logs.isEmpty)
            EmptyState(
              icon: Icons.local_gas_station_rounded,
              title: 'Belum ada catatan BBM',
              message:
                  'Catat pengisian bahan bakar untuk menghitung konsumsi dan biaya per km.',
              actionLabel: 'Catat BBM',
              onAction: _openAdd,
            )
          else
            for (var i = 0; i < logs.length; i++) ...[
              Dismissible(
                key: ValueKey('fuel-${logs[i].id}'),
                direction: DismissDirection.endToStart,
                background: Container(
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: MotoSpacing.lg),
                  decoration: BoxDecoration(
                    color: tokens.statusOverdue.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(MotoDims.cardRadius),
                  ),
                  child: Icon(
                    Icons.delete_outline_rounded,
                    color: tokens.statusOverdue,
                  ),
                ),
                confirmDismiss: (_) => _confirmDelete(logs[i]),
                onDismissed: (_) {
                  final log = logs[i];
                  setState(() => _hidden.add(log.id));
                  _deleteSilently(log);
                },
                child: _FuelLogCard(
                  log: logs[i],
                  queueStatus: queueStatus[logs[i].id],
                  onEdit: () => _openEdit(logs[i]),
                  onDelete: () => _delete(logs[i]),
                ),
              ),
              if (i < logs.length - 1) const SizedBox(height: MotoSpacing.sm),
            ],
        ],
      ),
    );
  }
}

class _FuelLogCard extends StatelessWidget {
  const _FuelLogCard({
    required this.log,
    required this.queueStatus,
    required this.onEdit,
    required this.onDelete,
  });

  final FuelLog log;
  final String? queueStatus;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final fuelType = log.fuelType;
    return MotoCard(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          MotoSpacing.lg,
          MotoSpacing.md,
          MotoSpacing.sm,
          MotoSpacing.md,
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: tokens.surfaceAlt,
                borderRadius: BorderRadius.circular(MotoDims.controlRadius),
              ),
              child: Icon(
                Icons.local_gas_station_rounded,
                size: 20,
                color: tokens.accent,
              ),
            ),
            const SizedBox(width: MotoSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${Format.km(log.odometer)} · ${Format.number(log.liters, decimals: 2)} L',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: MotoType.cardTitle.copyWith(
                      color: tokens.textPrimary,
                      fontSize: MotoType.title,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${Format.date(log.logDate)}'
                    '${fuelType == null || fuelType.isEmpty ? '' : ' · $fuelType'}'
                    '${log.isFullTank ? ' · Full tank' : ''}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: MotoType.captionStyle.copyWith(
                      color: tokens.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                  if (queueStatus != null || log.syncStatus != 'synced') ...[
                    const SizedBox(height: 4),
                    SyncStatusBadge(conflict: queueStatus == 'conflict'),
                  ],
                ],
              ),
            ),
            const SizedBox(width: MotoSpacing.sm),
            Text(
              Format.rupiah(log.totalCost),
              style: MotoType.cardTitle.copyWith(
                color: tokens.textPrimary,
                fontSize: MotoType.title,
              ),
            ),
            IconButton(
              tooltip: 'Ubah catatan BBM',
              onPressed: onEdit,
              icon: const Icon(Icons.edit_outlined, size: 20),
              color: tokens.textMuted,
              constraints: const BoxConstraints(
                minWidth: MotoDims.minTouch,
                minHeight: MotoDims.minTouch,
              ),
              padding: EdgeInsets.zero,
              visualDensity: VisualDensity.compact,
            ),
            IconButton(
              tooltip: 'Hapus catatan BBM',
              onPressed: onDelete,
              icon: const Icon(Icons.delete_outline_rounded, size: 20),
              color: tokens.textMuted,
              constraints: const BoxConstraints(
                minWidth: MotoDims.minTouch,
                minHeight: MotoDims.minTouch,
              ),
              padding: EdgeInsets.zero,
              visualDensity: VisualDensity.compact,
            ),
          ],
        ),
      ),
    );
  }
}

class FuelForm extends ConsumerStatefulWidget {
  const FuelForm({
    super.key,
    required this.vehicleId,
    required this.odometer,
    required this.onSaved,
    this.initial,
  });
  final String vehicleId;
  final int odometer;
  final VoidCallback onSaved;
  final FuelLog? initial;

  @override
  ConsumerState<FuelForm> createState() => _FuelFormState();
}

class _FuelFormState extends ConsumerState<FuelForm> {
  final _odometer = TextEditingController();
  final _price = TextEditingController();
  final _cost = TextEditingController();
  final _fuelType = TextEditingController(text: 'Pertalite');
  final _notes = TextEditingController();
  String _date = Format.today();
  bool _fullTank = true;
  bool _busy = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    final initial = widget.initial;
    if (initial != null) {
      _odometer.text = initial.odometer.toString();
      _price.text = initial.pricePerLiter.toStringAsFixed(0);
      _cost.text = initial.totalCost.toStringAsFixed(0);
      _fuelType.text = initial.fuelType ?? '';
      _notes.text = initial.notes ?? '';
      _date = initial.logDate;
      _fullTank = initial.isFullTank;
    } else {
      _odometer.text = widget.odometer.toString();
    }
  }

  @override
  void dispose() {
    _odometer.dispose();
    _price.dispose();
    _cost.dispose();
    _fuelType.dispose();
    _notes.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final repository = ref.read(fuelRepositoryProvider);
      final initial = widget.initial;
      if (initial == null) {
        await repository.create(
          vehicleId: widget.vehicleId,
          logDate: _date,
          odometer: _odometer.text,
          pricePerLiter: _price.text,
          totalCost: _cost.text,
          isFullTank: _fullTank,
          fuelType: _fuelType.text,
          notes: _notes.text,
        );
      } else {
        await repository.update(
          log: initial,
          logDate: _date,
          odometer: _odometer.text,
          pricePerLiter: _price.text,
          totalCost: _cost.text,
          isFullTank: _fullTank,
          fuelType: _fuelType.text,
          notes: _notes.text,
        );
      }
      if (mounted) widget.onSaved();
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
        InkWell(
          borderRadius: BorderRadius.circular(MotoDims.controlRadius),
          onTap: () async {
            final picked = await pickDateString(context, initial: _date);
            if (picked != null) setState(() => _date = picked);
          },
          child: InputDecorator(
            decoration: const InputDecoration(labelText: 'Tanggal'),
            child: Text(_date),
          ),
        ),
        const SizedBox(height: MotoSpacing.md),
        TextField(
          controller: _odometer,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: 'Odometer (km)'),
        ),
        const SizedBox(height: MotoSpacing.md),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _price,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Harga / liter'),
              ),
            ),
            const SizedBox(width: MotoSpacing.md),
            Expanded(
              child: TextField(
                controller: _cost,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Total bayar'),
              ),
            ),
          ],
        ),
        const SizedBox(height: MotoSpacing.md),
        TextField(
          controller: _fuelType,
          decoration: const InputDecoration(labelText: 'Jenis BBM'),
        ),
        const SizedBox(height: MotoSpacing.xs),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text('Full tank'),
          value: _fullTank,
          onChanged: (value) => setState(() => _fullTank = value),
        ),
        TextField(
          controller: _notes,
          decoration: const InputDecoration(labelText: 'Catatan (opsional)'),
        ),
        if (_error != null) ...[
          const SizedBox(height: MotoSpacing.md),
          ErrorBox(message: _error!),
        ],
        const SizedBox(height: MotoSpacing.lg),
        PillButton(label: 'Simpan BBM', loading: _busy, onPressed: _save),
      ],
    );
  }
}
