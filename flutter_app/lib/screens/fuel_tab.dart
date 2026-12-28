import 'package:flutter/material.dart';

import '../api.dart';
import '../logic/format.dart';
import '../logic/fuel.dart';
import '../models.dart';
import '../ui.dart';

class FuelTab extends StatefulWidget {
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
  State<FuelTab> createState() => _FuelTabState();
}

class _FuelTabState extends State<FuelTab> {
  List<FuelLog>? _logs;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _error = null);
    try {
      final data = await api.call('fuel.list', {'vehicleId': widget.vehicleId});
      if (!mounted) return;
      setState(() {
        _logs = ((data as List?) ?? const [])
            .whereType<Map<String, dynamic>>()
            .map(FuelLog.fromJson)
            .toList();
      });
    } on ApiException catch (error) {
      if (mounted) setState(() => _error = error.message);
    }
  }

  Future<void> _openAdd() async {
    await showFormDialog(
      context: context,
      title: 'Catat BBM',
      builder: (sheetContext) => _FuelForm(
        vehicleId: widget.vehicleId,
        odometer: widget.odometer,
        onSaved: () {
          Navigator.pop(sheetContext);
          _load();
          widget.onChanged();
        },
      ),
    );
  }

  Future<void> _delete(FuelLog log) async {
    final ok = await confirmAction(
      context,
      title: 'Hapus catatan BBM',
      message: 'Hapus pengisian ${Format.date(log.logDate)}?',
      confirmLabel: 'Hapus',
    );
    if (!ok || !mounted) return;
    try {
      await api.call('fuel.delete', {
        'logId': log.id,
        'vehicleId': widget.vehicleId,
      });
      await _load();
      await widget.onChanged();
    } on ApiException catch (error) {
      if (mounted) showSnack(context, error.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    if (_error != null) {
      return ListView(
        padding: const EdgeInsets.all(16),
        children: [ErrorBox(message: _error!, onRetry: _load)],
      );
    }
    final logs = _logs;
    if (logs == null) return const Center(child: CircularProgressIndicator());
    final stats = buildFuelStats(logs
        .map((log) => FuelLogInput(
              odometer: log.odometer,
              liters: log.liters,
              totalCost: log.totalCost,
              isFullTank: log.isFullTank,
              logDate: log.logDate,
            ))
        .toList());
    return RefreshIndicator(
      onRefresh: _load,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Expanded(
                        child: Text(
                          'Konsumsi BBM',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                      FilledButton.icon(
                        onPressed: _openAdd,
                        icon: const Icon(Icons.add, size: 16),
                        label: const Text('Catat'),
                        style: FilledButton.styleFrom(
                          minimumSize: const Size(0, 36),
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 18,
                    runSpacing: 10,
                    children: [
                      _Stat(
                        label: 'Rata-rata',
                        value: stats.averageKmPerLiter == null
                            ? '-'
                            : '${Format.number(stats.averageKmPerLiter!, decimals: 1)} km/L',
                      ),
                      _Stat(
                        label: 'Terakhir',
                        value: stats.lastKmPerLiter == null
                            ? '-'
                            : '${Format.number(stats.lastKmPerLiter!, decimals: 1)} km/L',
                      ),
                      _Stat(
                        label: 'Biaya/km',
                        value: stats.costPerKm == null
                            ? '-'
                            : Format.rupiah(stats.costPerKm!),
                      ),
                      _Stat(
                        label: 'Total',
                        value: Format.rupiah(stats.totalCost),
                      ),
                      _Stat(
                        label: 'Jarak tercatat',
                        value: Format.km(stats.trackedKm),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          if (logs.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 32),
              child: Center(
                child: Text(
                  'Belum ada catatan BBM.',
                  style: TextStyle(color: scheme.onSurfaceVariant),
                ),
              ),
            )
          else
            for (final log in logs) ...[
              Card(
                child: ListTile(
                  title: Text(
                    '${Format.km(log.odometer)} · ${Format.number(log.liters, decimals: 2)} L',
                  ),
                  subtitle: Text(
                    '${Format.date(log.logDate)}'
                    '${log.fuelType == null || log.fuelType!.isEmpty ? '' : ' · ${log.fuelType}'}'
                    '${log.isFullTank ? ' · Full tank' : ''}',
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        Format.rupiah(log.totalCost),
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      IconButton(
                        onPressed: () => _delete(log),
                        icon: const Icon(Icons.delete_outline),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8),
            ],
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w700)),
      ],
    );
  }
}

class _FuelForm extends StatefulWidget {
  const _FuelForm({
    required this.vehicleId,
    required this.odometer,
    required this.onSaved,
  });
  final String vehicleId;
  final int odometer;
  final VoidCallback onSaved;

  @override
  State<_FuelForm> createState() => _FuelFormState();
}

class _FuelFormState extends State<_FuelForm> {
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
    _odometer.text = widget.odometer.toString();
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
      await api.call('fuel.create', {
        'vehicleId': widget.vehicleId,
        'logDate': _date,
        'odometer': _odometer.text.trim(),
        'pricePerLiter': _price.text.trim(),
        'totalCost': _cost.text.trim(),
        'isFullTank': _fullTank,
        'fuelType': _fuelType.text.trim(),
        'notes': _notes.text.trim(),
      });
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
        Row(
          children: [
            Expanded(
              child: InkWell(
                onTap: () async {
                  final picked = await pickDateString(context, initial: _date);
                  if (picked != null) setState(() => _date = picked);
                },
                child: InputDecorator(
                  decoration: const InputDecoration(labelText: 'Tanggal'),
                  child: Text(_date),
                ),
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
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _price,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Harga / liter'),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: TextField(
                controller: _cost,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Total bayar'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        TextField(
          controller: _fuelType,
          decoration: const InputDecoration(labelText: 'Jenis BBM'),
        ),
        const SizedBox(height: 6),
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
          const SizedBox(height: 10),
          ErrorBox(message: _error!),
        ],
        const SizedBox(height: 12),
        FilledButton(
          onPressed: _busy ? null : _save,
          child: _busy
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Text('Simpan BBM'),
        ),
      ],
    );
  }
}
