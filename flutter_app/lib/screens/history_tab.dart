import 'package:flutter/material.dart';

import '../api.dart';
import '../components.dart';
import '../logic/format.dart';
import '../models.dart';
import '../ui.dart';

class HistoryTab extends StatefulWidget {
  const HistoryTab({
    super.key,
    required this.vehicleId,
    required this.onChanged,
  });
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
      final data = await api.call('maintenance.history', {
        'vehicleId': widget.vehicleId,
      });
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

  Future<bool> _confirmDelete(MaintenanceLog log) async {
    final ok = await confirmAction(
      context,
      title: 'Hapus catatan servis',
      message:
          'Hapus servis ${Format.date(log.serviceDate)}? Status komponen akan dihitung ulang.',
      confirmLabel: 'Hapus',
    );
    return ok;
  }

  Future<void> _delete(MaintenanceLog log) async {
    final ok = await _confirmDelete(log);
    if (!ok || !mounted) return;
    await _deleteSilently(log);
  }

  Future<void> _deleteSilently(MaintenanceLog log) async {
    try {
      await api.call('maintenance.delete', {
        'logId': log.id,
        'vehicleId': widget.vehicleId,
      });
      await _load();
      await widget.onChanged();
      if (mounted) showSnack(context, 'Catatan servis dihapus');
    } on ApiException catch (error) {
      if (mounted) {
        showSnack(context, error.message);
        await _load();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    if (_error != null) {
      return ListView(
        padding: const EdgeInsets.all(MotoSpacing.screen),
        children: [ErrorBox(message: _error!, onRetry: _load)],
      );
    }
    final logs = _logs;
    if (logs == null) return const ListSkeleton(count: 3);
    if (logs.isEmpty) {
      return RefreshIndicator(
        onRefresh: _load,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: MotoSpacing.screen),
          children: const [
            EmptyState(
              icon: Icons.history_rounded,
              title: 'Belum ada riwayat servis',
              message:
                  'Catat penggantian komponen atau servis dari tab Komponen untuk melihat riwayat dan biaya di sini.',
            ),
          ],
        ),
      );
    }
    return RefreshIndicator(
      onRefresh: _load,
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(
          MotoSpacing.screen,
          MotoSpacing.md,
          MotoSpacing.screen,
          MotoSpacing.xxxl,
        ),
        itemCount: logs.length,
        separatorBuilder: (_, _) => const SizedBox(height: MotoSpacing.md),
        itemBuilder: (context, index) {
          final log = logs[index];
          return Dismissible(
            key: ValueKey('history-${log.id}'),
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
            confirmDismiss: (_) => _confirmDelete(log),
            onDismissed: (_) {
              setState(() => _logs = [...logs]..removeAt(index));
              _deleteSilently(log);
            },
            child: _HistoryCard(log: log, onDelete: () => _delete(log)),
          );
        },
      ),
    );
  }
}

class _HistoryCard extends StatelessWidget {
  const _HistoryCard({required this.log, required this.onDelete});

  final MaintenanceLog log;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final workshop = log.workshopName;
    return MotoCard(
      child: Padding(
        padding: const EdgeInsets.all(MotoSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: tokens.accent.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(MotoDims.controlRadius),
                  ),
                  child: Icon(
                    Icons.build_rounded,
                    size: 19,
                    color: tokens.accent,
                  ),
                ),
                const SizedBox(width: MotoSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        Format.date(log.serviceDate),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: MotoType.cardTitle.copyWith(
                          color: tokens.textPrimary,
                          fontSize: MotoType.title,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${Format.km(log.odometer)}'
                        '${workshop == null || workshop.isEmpty ? '' : ' · $workshop'}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: MotoType.captionStyle.copyWith(
                          color: tokens.textSecondary,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: MotoSpacing.sm),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      Format.rupiah(log.totalCost),
                      style: MotoType.cardTitle.copyWith(
                        color: tokens.textPrimary,
                        fontSize: MotoType.title,
                      ),
                    ),
                    IconButton(
                      tooltip: 'Hapus catatan',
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
              ],
            ),
            if (log.items.isNotEmpty) ...[
              const SizedBox(height: MotoSpacing.sm),
              Divider(height: 1, color: tokens.outline),
              const SizedBox(height: MotoSpacing.sm),
            ],
            for (final item in log.items)
              Padding(
                padding: const EdgeInsets.only(bottom: MotoSpacing.xs),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        '${item.itemType == 'part' ? 'Part' : 'Jasa'} · ${item.itemName}',
                        style: MotoType.captionStyle.copyWith(
                          color: tokens.textSecondary,
                        ),
                      ),
                    ),
                    const SizedBox(width: MotoSpacing.sm),
                    Text(
                      Format.rupiah(item.cost),
                      style: MotoType.captionStyle.copyWith(
                        color: tokens.textPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            if (log.notes != null && log.notes!.isNotEmpty) ...[
              const SizedBox(height: MotoSpacing.xs),
              Text(
                log.notes!,
                style: MotoType.captionStyle.copyWith(color: tokens.textMuted),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
