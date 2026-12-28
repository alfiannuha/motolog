import 'package:flutter/material.dart';

import '../api.dart';
import '../components.dart';
import '../logic/health.dart';
import '../main.dart';
import '../models.dart';
import '../ui.dart';
import 'components_tab.dart';
import 'fuel_tab.dart';
import 'history_tab.dart';

class VehicleScreen extends StatefulWidget {
  const VehicleScreen({
    super.key,
    required this.vehicleId,
    this.vehicles,
    this.onVehicleSelected,
  });
  final String vehicleId;

  /// When provided, the app bar shows a vehicle switcher.
  final List<Vehicle>? vehicles;
  final ValueChanged<String>? onVehicleSelected;

  @override
  State<VehicleScreen> createState() => _VehicleScreenState();
}

class _VehicleScreenState extends State<VehicleScreen> {
  Vehicle? _vehicle;
  List<PartStatus> _parts = const [];
  String? _error;
  int _version = 0;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _error = null);
    try {
      final data = await api.call('vehicles.detail', {
        'vehicleId': widget.vehicleId,
      });
      if (!mounted) return;
      final map = data as Map<String, dynamic>?;
      final vehicleJson = map?['vehicle'] as Map<String, dynamic>?;
      if (vehicleJson == null) {
        setState(() => _error = 'Kendaraan tidak ditemukan.');
        return;
      }
      final parts = ((map!['parts'] as List?) ?? const [])
          .whereType<Map<String, dynamic>>()
          .map(PartStatus.fromJson)
          .toList();
      setState(() {
        _vehicle = Vehicle.fromJson(vehicleJson);
        _parts = sortByUrgency(parts);
        _version += 1;
      });
    } on ApiException catch (error) {
      if (!mounted) return;
      if (error.unauthorized) {
        pushLocked(context);
        return;
      }
      setState(() => _error = error.message);
    }
  }

  Future<void> _updateOdometer() async {
    final vehicle = _vehicle;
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
                  await _load();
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
                      await _load();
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
    await api.call('vehicles.updateOdometer', {
      'vehicleId': widget.vehicleId,
      'odometer': odometer,
      'confirmSpike': confirmSpike,
    });
  }

  @override
  Widget build(BuildContext context) {
    final vehicle = _vehicle;
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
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
            if (vehicle != null)
              IconButton(
                tooltip: 'Update KM',
                onPressed: _updateOdometer,
                icon: const Icon(Icons.speed_rounded),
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
            ? (_error == null
                  ? const ListSkeleton(count: 3)
                  : ListView(
                      padding: const EdgeInsets.all(MotoSpacing.screen),
                      children: [ErrorBox(message: _error!, onRetry: _load)],
                    ))
            : KeyedSubtree(
                key: ValueKey(_version),
                child: TabBarView(
                  children: [
                    ComponentsTab(
                      key: ValueKey('components-$_version'),
                      vehicleId: widget.vehicleId,
                      vehicleName: vehicle.name,
                      odometer: vehicle.currentOdometer,
                      estimatedOdometer: vehicle.estimatedOdometer,
                      parts: _parts,
                      onRefresh: _load,
                    ),
                    HistoryTab(
                      key: ValueKey('history-$_version'),
                      vehicleId: widget.vehicleId,
                      onChanged: _load,
                    ),
                    FuelTab(
                      key: ValueKey('fuel-$_version'),
                      vehicleId: widget.vehicleId,
                      odometer: vehicle.displayOdometer.round(),
                      onChanged: _load,
                    ),
                  ],
                ),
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
