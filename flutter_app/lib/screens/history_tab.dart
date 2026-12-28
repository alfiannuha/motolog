import 'package:flutter/material.dart';

import '../api.dart';
import '../logic/format.dart';
import '../models.dart';
import '../ui.dart';

class HistoryTab extends StatefulWidget {
  const HistoryTab({super.key, required this.vehicleId, required this.onChanged});
  final String vehicleId;
  final Future<void> Function() onChanged;

  @override
  State<HistoryTab> createState() => _HistoryTabState();
}

class _HistoryTabState extends State<HistoryTab> {
  List<MaintenanceLog>? _logs;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _error = null);
    try {
      final data = await api.call('maintenance.history', {'vehicleId': widget.vehicleId});
      if (!mounted) return;
      setState(() {
        _logs = ((data as List?) ?? const [])
            .whereType<Map<String, dynamic>>()
            .map(MaintenanceLog.fromJson)
            .toList();
      });
    } on ApiException catch (error) {
      if (mounted) setState(() => _error = error.message);
    }
  }

  Future<void> _delete(MaintenanceLog log) async {
    final ok = await confirmAction(
      context,
      title: 'Hapus catatan servis',
      message: 'Hapus servis ${Format.date(log.serviceDate)}? Status komponen akan dihitung ulang.',
      confirmLabel: 'Hapus',
    );
    if (!ok || !mounted) return;
    try {
      await api.call('maintenance.delete', {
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
    if (logs.isEmpty) {
      return Center(
        child: Text(
          'Belum ada riwayat servis.',
          style: TextStyle(color: scheme.onSurfaceVariant),
        ),
      );
    }
    return RefreshIndicator(
      onRefresh: _load,
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
        itemCount: logs.length,
        separatorBuilder: (_, _) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final log = logs[index];
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              Format.date(log.serviceDate),
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 15,
                              ),
                            ),
                            Text(
                              '${Format.km(log.odometer)}'
                              '${log.workshopName == null || log.workshopName!.isEmpty ? '' : ' · ${log.workshopName}'}',
                              style: TextStyle(
                                fontSize: 12,
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        Format.rupiah(log.totalCost),
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      IconButton(
                        onPressed: () => _delete(log),
                        icon: const Icon(Icons.delete_outline),
                        tooltip: 'Hapus',
                      ),
                    ],
                  ),
                  for (final item in log.items)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              '${item.itemType == 'part' ? 'Part' : 'Jasa'} · ${item.itemName}',
                              style: const TextStyle(fontSize: 13),
                            ),
                          ),
                          Text(
                            Format.rupiah(item.cost),
                            style: const TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  if (log.notes != null && log.notes!.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Text(
                      log.notes!,
                      style: TextStyle(
                        fontSize: 12,
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
