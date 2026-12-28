import 'package:flutter/material.dart';

import '../api.dart';
import '../logic/health.dart';
import '../main.dart';
import '../models.dart';
import '../ui.dart';
import 'components_tab.dart';
import 'fuel_tab.dart';
import 'history_tab.dart';

class VehicleScreen extends StatefulWidget {
  const VehicleScreen({super.key, required this.vehicleId});
  final String vehicleId;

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
      final data = await api.call('vehicles.detail', {'vehicleId': widget.vehicleId});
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
    final controller =
        TextEditingController(text: vehicle.currentOdometer.toString());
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
                decoration: const InputDecoration(labelText: 'Angka speedometer (km)'),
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
                  if (errorCaught.requiresConfirmation && dialogContext.mounted) {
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
          title: Text(
            vehicle == null ? 'Kendaraan' : vehicle.name,
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          actions: [
            if (vehicle != null)
              IconButton(
                tooltip: 'Update KM',
                onPressed: _updateOdometer,
                icon: const Icon(Icons.speed),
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
            ? Center(
                child: _error == null
                    ? const CircularProgressIndicator()
                    : Padding(
                        padding: const EdgeInsets.all(16),
                        child: ErrorBox(message: _error!, onRetry: _load),
                      ),
              )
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
