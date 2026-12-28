import 'package:flutter/material.dart';

import '../api.dart';
import '../logic/format.dart';
import '../main.dart';
import '../models.dart';
import '../ui.dart';
import 'trips_screen.dart';
import 'vehicle_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Vehicle>? _vehicles;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _error = null);
    try {
      final data = await api.call('vehicles.list');
      if (!mounted) return;
      setState(() {
        _vehicles = ((data as List?) ?? const [])
            .whereType<Map<String, dynamic>>()
            .map(Vehicle.fromJson)
            .toList();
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

  Future<void> _openAdd() async {
    await showFormDialog(
      context: context,
      title: 'Tambah kendaraan',
      builder: (sheetContext) => _AddVehicleForm(
        onSaved: () {
          Navigator.pop(sheetContext);
          _load();
        },
      ),
    );
  }

  Future<void> _logout() async {
    final ok = await confirmAction(
      context,
      title: 'Keluar',
      message: 'Kunci aplikasi dan minta PIN lagi?',
      confirmLabel: 'Keluar',
    );
    if (!ok || !mounted) return;
    await api.clearToken();
    if (mounted) pushLocked(context);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'MotoLog',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [
          IconButton(
            tooltip: 'Perjalanan',
            icon: const Icon(Icons.route),
            onPressed: () async {
              await Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const TripsScreen()),
              );
              _load();
            },
          ),
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'logout') _logout();
            },
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'logout', child: Text('Keluar')),
            ],
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openAdd,
        icon: const Icon(Icons.add),
        label: const Text('Tambah'),
      ),
      body: RefreshIndicator(
        onRefresh: _load,
        child: _buildBody(scheme),
      ),
    );
  }

  Widget _buildBody(ColorScheme scheme) {
    if (_error != null) {
      return ListView(
        padding: const EdgeInsets.all(16),
        children: [ErrorBox(message: _error!, onRetry: _load)],
      );
    }
    final vehicles = _vehicles;
    if (vehicles == null) {
      return const Center(child: CircularProgressIndicator());
    }
    if (vehicles.isEmpty) {
      return ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const SizedBox(height: 80),
          Icon(Icons.garage_outlined, size: 64, color: scheme.onSurfaceVariant),
          const SizedBox(height: 12),
          const Center(
            child: Text(
              'Belum ada kendaraan',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
          ),
          const SizedBox(height: 6),
          Center(
            child: Text(
              'Tambahkan kendaraan untuk mulai mencatat servis, BBM, dan perjalanan.',
              textAlign: TextAlign.center,
              style: TextStyle(color: scheme.onSurfaceVariant),
            ),
          ),
        ],
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
      itemCount: vehicles.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final vehicle = vehicles[index];
        return Card(
          child: InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: () async {
              await Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => VehicleScreen(vehicleId: vehicle.id),
                ),
              );
              _load();
            },
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: scheme.primaryContainer,
                        child: Icon(
                          vehicle.vehicleType == 'car'
                              ? Icons.directions_car
                              : Icons.two_wheeler,
                          color: scheme.onPrimaryContainer,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              vehicle.name,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              '${vehicle.licensePlate} · ${vehicle.kindLabel}',
                              style: TextStyle(
                                fontSize: 12,
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.chevron_right),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Odometer',
                              style: TextStyle(
                                fontSize: 11,
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                            Text(
                              Format.km(vehicle.displayOdometer),
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                                fontFeatures: [FontFeature.tabularFigures()],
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
                            style: TextStyle(
                              fontSize: 11,
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                          Text(
                            '${vehicle.logCount} catatan · ${Format.rupiah(vehicle.lastTotalCost)}',
                            style: const TextStyle(fontSize: 12),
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
      },
    );
  }
}

class _AddVehicleForm extends StatefulWidget {
  const _AddVehicleForm({required this.onSaved});
  final VoidCallback onSaved;

  @override
  State<_AddVehicleForm> createState() => _AddVehicleFormState();
}

class _AddVehicleFormState extends State<_AddVehicleForm> {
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
      final result = await api.call('vehicles.create', {
        'name': _name.text.trim(),
        'license_plate': _plate.text.trim(),
        'vehicle_type': _type,
        'transmission_type': _type == 'car' ? '' : _transmission,
        'manufacture_year': _year.text.trim(),
        'current_odometer': _odometer.text.trim().isEmpty
            ? '0'
            : _odometer.text.trim(),
      });
      if (!mounted) return;
      final map = result as Map<String, dynamic>;
      if (map['ok'] == false) {
        setState(() {
          _busy = false;
          _error = map['error'] as String? ?? 'Gagal menyimpan.';
        });
        return;
      }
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
        const SizedBox(height: 10),
        TextField(
          controller: _plate,
          textCapitalization: TextCapitalization.characters,
          decoration: const InputDecoration(labelText: 'Plat nomor'),
        ),
        const SizedBox(height: 10),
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
            const SizedBox(width: 10),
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
        const SizedBox(height: 10),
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
            const SizedBox(width: 10),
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
          const SizedBox(height: 10),
          ErrorBox(message: _error!),
        ],
        const SizedBox(height: 14),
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
