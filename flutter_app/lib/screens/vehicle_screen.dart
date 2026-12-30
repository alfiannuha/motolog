import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../api.dart';
import '../app/app_providers.dart';
import '../components.dart';
import '../core/sync/sync_conflict_button.dart';
import '../features/garage/application/vehicles_provider.dart';
import '../features/overview/application/overview_provider.dart';
import '../logic/health.dart';
import '../main.dart';
import '../models.dart';
import '../ui.dart';
import 'components_tab.dart';
import 'fuel_tab.dart';
import 'complaints_sheet.dart';
import 'history_tab.dart';
import 'workshops_sheet.dart';

class VehicleScreen extends ConsumerStatefulWidget {
  const VehicleScreen({
    super.key,
    required this.vehicleId,
    this.vehicles,
    this.onVehicleSelected,
    this.onVehicleChanged,
    this.onBack,
    this.onDeleted,
  });
  final String vehicleId;

  /// When provided, the app bar shows a vehicle switcher.
  final List<Vehicle>? vehicles;
  final ValueChanged<String>? onVehicleSelected;
  final Future<void> Function()? onVehicleChanged;
  final VoidCallback? onBack;
  final VoidCallback? onDeleted;

  @override
  ConsumerState<VehicleScreen> createState() => _VehicleScreenState();
}

class _VehicleScreenState extends ConsumerState<VehicleScreen> {
  Future<void> _reload() async {
    await ref.read(overviewProvider(widget.vehicleId).notifier).load();
    await widget.onVehicleChanged?.call();
  }

  Vehicle? _findVehicle() {
    final list =
        ref.read(vehiclesProvider).vehicles ??
        widget.vehicles ??
        const <Vehicle>[];
    for (final vehicle in list) {
      if (vehicle.id == widget.vehicleId) return vehicle;
    }
    return null;
  }

  Future<void> _updateOdometer() async {
    final vehicle = _findVehicle();
    if (vehicle == null) return;
    final controller = TextEditingController(
      text: vehicle.currentOdometer.toString(),
    );
    String? error;
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setDialogState) => AlertDialog(
          title: const Text('Update KM'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: controller,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Angka speedometer (km)',
                ),
              ),
              if (error != null) ...[
                const SizedBox(height: 8),
                ErrorBox(message: error!),
              ],
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Batal'),
            ),
            FilledButton(
              onPressed: () async {
                setDialogState(() => error = null);
                try {
                  await _saveOdometer(controller.text.trim(), false);
                  if (dialogContext.mounted) Navigator.pop(dialogContext);
                  await _reload();
                } on ApiException catch (errorCaught) {
                  if (errorCaught.requiresConfirmation &&
                      dialogContext.mounted) {
                    final confirmed = await confirmAction(
                      dialogContext,
                      title: 'Konfirmasi odometer',
                      message: errorCaught.message,
                      confirmLabel: 'Tetap simpan',
                    );
                    if (!confirmed) return;
                    try {
                      await _saveOdometer(controller.text.trim(), true);
                      if (dialogContext.mounted) Navigator.pop(dialogContext);
                      await _reload();
                    } on ApiException catch (retryError) {
                      setDialogState(() => error = retryError.message);
                    }
                    return;
                  }
                  setDialogState(() => error = errorCaught.message);
                }
              },
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
    controller.dispose();
  }

  Future<void> _saveOdometer(String odometer, bool confirmSpike) async {
    await ref
        .read(vehicleRepositoryProvider)
        .updateOdometer(
          vehicleId: widget.vehicleId,
          odometer: odometer,
          confirmSpike: confirmSpike,
        );
  }

  Future<void> _openComplaints() async {
    await showFormDialog(
      context: context,
      title: 'Keluhan kendaraan',
      builder: (_) => ComplaintsSheet(vehicleId: widget.vehicleId),
    );
  }

  Future<void> _openWorkshops() async {
    await showFormDialog(
      context: context,
      title: 'Bengkel terpercaya',
      builder: (_) => WorkshopsSheet(vehicleId: widget.vehicleId),
    );
  }

  Future<void> _correctOdometer() async {
    final vehicle = _findVehicle();
    if (vehicle == null) return;
    final odometer = TextEditingController(
      text: vehicle.currentOdometer.toString(),
    );
    final reason = TextEditingController();
    String? error;
    var busy = false;
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setDialogState) => AlertDialog(
          title: const Text('Koreksi odometer'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: odometer,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Odometer benar (km)',
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: reason,
                decoration: const InputDecoration(labelText: 'Alasan koreksi'),
              ),
              if (error != null) ...[
                const SizedBox(height: 8),
                ErrorBox(message: error!),
              ],
            ],
          ),
          actions: [
            TextButton(
              onPressed: busy ? null : () => Navigator.pop(dialogContext),
              child: const Text('Batal'),
            ),
            FilledButton(
              onPressed: busy
                  ? null
                  : () async {
                      setDialogState(() {
                        busy = true;
                        error = null;
                      });
                      try {
                        await ref
                            .read(vehicleRepositoryProvider)
                            .correctOdometer(
                              vehicleId: widget.vehicleId,
                              correctedOdometer: odometer.text.trim(),
                              reason: reason.text,
                            );
                        if (dialogContext.mounted) {
                          Navigator.pop(dialogContext);
                        }
                        if (mounted) {
                          showSnack(context, 'Odometer dikoreksi');
                          await _reload();
                        }
                      } on ApiException catch (errorCaught) {
                        setDialogState(() {
                          error = errorCaught.message;
                          busy = false;
                        });
                      }
                    },
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
    odometer.dispose();
    reason.dispose();
  }

  Future<void> _editDocuments() async {
    final repo = ref.read(vehicleRepositoryProvider);
    VehicleDocuments docs;
    try {
      docs = await repo.cachedDocuments(widget.vehicleId);
    } on ApiException catch (error) {
      if (mounted) showSnack(context, error.message);
      return;
    }
    try {
      docs = await repo.refreshDocuments(widget.vehicleId);
    } on ApiException catch (error) {
      if (error.unauthorized && mounted) {
        pushLocked(context);
        return;
      }
      // Offline or server failure: keep editing the cached documents.
    }
    if (!mounted) return;
    final tax = TextEditingController(text: docs.taxDueDate ?? '');
    final plate = TextEditingController(text: docs.plateDueDate ?? '');
    final insurance = TextEditingController(text: docs.insuranceDueDate ?? '');
    final emission = TextEditingController(text: docs.emissionDueDate ?? '');
    final sim = TextEditingController(text: docs.simDueDate ?? '');
    String? error;
    var busy = false;
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setDialogState) => AlertDialog(
          title: const Text('Dokumen kendaraan'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _DocumentField(controller: tax, label: 'Pajak tahunan (STNK)'),
                _DocumentField(
                  controller: plate,
                  label: 'Ganti plat (5 tahunan)',
                ),
                _DocumentField(controller: insurance, label: 'Asuransi'),
                _DocumentField(controller: emission, label: 'Uji emisi'),
                _DocumentField(controller: sim, label: 'SIM'),
                if (error != null) ...[
                  const SizedBox(height: 8),
                  ErrorBox(message: error!),
                ],
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: busy ? null : () => Navigator.pop(dialogContext),
              child: const Text('Batal'),
            ),
            FilledButton(
              onPressed: busy
                  ? null
                  : () async {
                      setDialogState(() {
                        busy = true;
                        error = null;
                      });
                      try {
                        await repo.updateDocuments(
                          vehicleId: widget.vehicleId,
                          documents: VehicleDocuments(
                            taxDueDate: tax.text,
                            plateDueDate: plate.text,
                            insuranceDueDate: insurance.text,
                            emissionDueDate: emission.text,
                            simDueDate: sim.text,
                          ),
                        );
                        await ref
                            .read(documentRepositoryProvider)
                            .syncLegacyExpirations(widget.vehicleId, {
                              'doctype_stnk': docs.taxDueDate,
                              'doctype_plate': docs.plateDueDate,
                              'doctype_insurance': docs.insuranceDueDate,
                              'doctype_emission': docs.emissionDueDate,
                              'doctype_sim': docs.simDueDate,
                            });
                        if (dialogContext.mounted) {
                          Navigator.pop(dialogContext);
                        }
                        if (mounted) showSnack(context, 'Dokumen disimpan');
                      } on ApiException catch (errorCaught) {
                        setDialogState(() {
                          error = errorCaught.message;
                          busy = false;
                        });
                      }
                    },
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
    tax.dispose();
    plate.dispose();
    insurance.dispose();
    emission.dispose();
    sim.dispose();
  }

  Future<void> _deleteVehicle() async {
    final vehicle = _findVehicle();
    final ok = await confirmAction(
      context,
      title: 'Hapus kendaraan?',
      message:
          '${vehicle?.name ?? 'Kendaraan'} beserta riwayat servis, BBM, dan perjalanannya akan dihapus.',
      confirmLabel: 'Hapus',
    );
    if (!ok || !mounted) return;
    try {
      await ref.read(vehicleRepositoryProvider).delete(widget.vehicleId);
      await ref.read(vehiclesProvider.notifier).load();
      if (!mounted) return;
      showSnack(context, 'Kendaraan dihapus');
      widget.onDeleted?.call();
    } on ApiException catch (error) {
      if (mounted) showSnack(context, error.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    final overviewState = ref.watch(overviewProvider(widget.vehicleId));
    ref.listen(overviewProvider(widget.vehicleId).select((s) => s.locked), (
      _,
      locked,
    ) {
      if (locked) pushLocked(context);
    });
    final list =
        ref.watch(vehiclesProvider).vehicles ??
        widget.vehicles ??
        const <Vehicle>[];
    Vehicle? vehicle;
    for (final item in list) {
      if (item.id == widget.vehicleId) {
        vehicle = item;
        break;
      }
    }
    final parts = overviewState.overview?.parts ?? const <PartStatus>[];
    final error = overviewState.error;
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          leading: widget.onBack == null
              ? null
              : IconButton(
                  tooltip: 'Kembali',
                  onPressed: widget.onBack,
                  icon: const Icon(Icons.arrow_back_rounded),
                ),
          title: widget.vehicles == null || widget.onVehicleSelected == null
              ? Text(
                  vehicle == null ? 'Kendaraan' : vehicle.name,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                )
              : _VehicleSwitcher(
                  vehicles: widget.vehicles!,
                  selectedId: widget.vehicleId,
                  onSelected: widget.onVehicleSelected!,
                ),
          actions: [
            const SyncConflictButton(),
            if (vehicle != null)
              IconButton(
                tooltip: 'Update KM',
                onPressed: _updateOdometer,
                icon: const Icon(Icons.speed_rounded),
              ),
            if (vehicle != null)
              PopupMenuButton<String>(
                tooltip: 'Menu kendaraan',
                icon: const Icon(Icons.more_vert_rounded),
                onSelected: (value) {
                  if (value == 'documentReminders') {
                    context.push('/documents?vehicleId=${widget.vehicleId}');
                  }
                  if (value == 'vehicleComponents') {
                    context.push(
                      '/vehicle/${widget.vehicleId}/components',
                    );
                  }
                  if (value == 'documents') _editDocuments();
                  if (value == 'correctOdometer') _correctOdometer();
                  if (value == 'workshops') _openWorkshops();
                  if (value == 'complaints') _openComplaints();
                  if (value == 'delete') _deleteVehicle();
                },
                itemBuilder: (_) => const [
                  PopupMenuItem(
                    value: 'documentReminders',
                    child: Text('Pengingat dokumen'),
                  ),
                  PopupMenuItem(
                    value: 'vehicleComponents',
                    child: Text('Komponen & sparepart'),
                  ),
                  PopupMenuItem(
                    value: 'documents',
                    child: Text('Dokumen kendaraan'),
                  ),
                  PopupMenuItem(
                    value: 'correctOdometer',
                    child: Text('Koreksi odometer'),
                  ),
                  PopupMenuItem(
                    value: 'workshops',
                    child: Text('Bengkel terpercaya'),
                  ),
                  PopupMenuItem(
                    value: 'complaints',
                    child: Text('Keluhan kendaraan'),
                  ),
                  PopupMenuItem(
                    value: 'delete',
                    child: Text('Hapus kendaraan'),
                  ),
                ],
              ),
          ],
          bottom: vehicle == null
              ? null
              : const TabBar(
                  tabs: [
                    Tab(text: 'Komponen'),
                    Tab(text: 'Riwayat'),
                    Tab(text: 'BBM'),
                  ],
                ),
        ),
        body: vehicle == null
            ? (error == null
                  ? const ListSkeleton(count: 3)
                  : ListView(
                      padding: const EdgeInsets.all(MotoSpacing.screen),
                      children: [ErrorBox(message: error, onRetry: _reload)],
                    ))
            : TabBarView(
                children: [
                  ComponentsTab(
                    vehicleId: widget.vehicleId,
                    vehicleName: vehicle.name,
                    odometer: vehicle.currentOdometer,
                    estimatedOdometer: vehicle.estimatedOdometer,
                    parts: parts,
                    onRefresh: _reload,
                  ),
                  HistoryTab(
                    vehicleId: widget.vehicleId,
                    parts: parts,
                    onChanged: _reload,
                  ),
                  FuelTab(
                    vehicleId: widget.vehicleId,
                    odometer: vehicle.displayOdometer.round(),
                    onChanged: _reload,
                  ),
                ],
              ),
      ),
    );
  }
}

class _VehicleSwitcher extends StatelessWidget {
  const _VehicleSwitcher({
    required this.vehicles,
    required this.selectedId,
    required this.onSelected,
  });

  final List<Vehicle> vehicles;
  final String selectedId;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final selected = vehicles.firstWhere(
      (vehicle) => vehicle.id == selectedId,
      orElse: () => vehicles.first,
    );
    return PopupMenuButton<String>(
      tooltip: 'Ganti kendaraan',
      initialValue: selectedId,
      onSelected: onSelected,
      offset: const Offset(0, 48),
      color: tokens.surfaceAlt,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(MotoDims.controlRadius),
      ),
      itemBuilder: (_) => [
        for (final vehicle in vehicles)
          PopupMenuItem(
            value: vehicle.id,
            child: Row(
              children: [
                Icon(
                  vehicle.id == selectedId
                      ? Icons.check_circle_rounded
                      : Icons.two_wheeler_outlined,
                  size: 18,
                  color: vehicle.id == selectedId
                      ? tokens.accent
                      : tokens.textSecondary,
                ),
                const SizedBox(width: MotoSpacing.sm),
                Flexible(
                  child: Text(vehicle.name, overflow: TextOverflow.ellipsis),
                ),
              ],
            ),
          ),
      ],
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: Text(
              selected.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: MotoType.sectionHeading.copyWith(
                color: tokens.textPrimary,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(width: MotoSpacing.xs),
          Icon(
            Icons.expand_more_rounded,
            size: 20,
            color: tokens.textSecondary,
          ),
        ],
      ),
    );
  }
}

class _DocumentField extends StatelessWidget {
  const _DocumentField({required this.controller, required this.label});

  final TextEditingController controller;
  final String label;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.datetime,
      decoration: InputDecoration(labelText: label, hintText: 'YYYY-MM-DD'),
    );
  }
}
