import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../api.dart';
import '../app/app_providers.dart';
import '../components.dart';
import '../core/database/app_database.dart';
import '../core/sync/sync_conflicts_provider.dart';
import '../main.dart';
import '../logic/format.dart';
import '../models.dart';
import 'components_tab.dart';
import '../ui.dart';

const complaintSeverities = {
  'low': 'Rendah',
  'medium': 'Sedang',
  'high': 'Tinggi',
};

class ComplaintsSheet extends ConsumerStatefulWidget {
  const ComplaintsSheet({super.key, required this.vehicleId});

  final String vehicleId;

  @override
  ConsumerState<ComplaintsSheet> createState() => _ComplaintsSheetState();
}

class _ComplaintsSheetState extends ConsumerState<ComplaintsSheet> {
  List<VehicleComplaint> _complaints = const [];
  Map<String, MaintenanceLog> _logs = const {};
  bool _loading = true;
  bool _showResolved = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final repo = ref.read(vehicleRepositoryProvider);
    try {
      final cached = await repo.cachedComplaints(
        widget.vehicleId,
        includeResolved: true,
      );
      final logs = await ref
          .read(maintenanceRepositoryProvider)
          .cached(widget.vehicleId);
      if (mounted) {
        setState(() {
          _complaints = cached;
          _logs = {for (final log in logs) log.id: log};
          _loading = false;
          _error = null;
        });
      }
      final fresh = await repo.refreshComplaints(
        widget.vehicleId,
        includeResolved: true,
      );
      if (mounted) {
        setState(() {
          _complaints = fresh;
          _loading = false;
          _error = null;
        });
      }
    } on ApiException catch (error) {
      if (error.unauthorized && mounted) {
        pushLocked(context);
        return;
      }
      if (mounted) {
        setState(() {
          _loading = false;
          _error = _complaints.isEmpty ? error.message : null;
        });
      }
    }
  }

  Future<void> _add() async {
    final title = TextEditingController();
    var category = 'other';
    var severity = 'medium';
    String? error;
    var busy = false;
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setDialogState) => AlertDialog(
          title: const Text('Tambah keluhan'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: title,
                  maxLength: 150,
                  decoration: const InputDecoration(
                    labelText: 'Judul keluhan',
                    hintText: 'Mis. CVT getar saat rpm rendah',
                  ),
                ),
                DropdownButtonFormField<String>(
                  initialValue: category,
                  decoration: const InputDecoration(labelText: 'Kategori'),
                  items: [
                    for (final entry in symptomCategories.entries)
                      DropdownMenuItem(
                        value: entry.key,
                        child: Text(entry.value),
                      ),
                  ],
                  onChanged: (value) {
                    if (value != null) setDialogState(() => category = value);
                  },
                ),
                DropdownButtonFormField<String>(
                  initialValue: severity,
                  decoration: const InputDecoration(labelText: 'Tingkat'),
                  items: [
                    for (final entry in complaintSeverities.entries)
                      DropdownMenuItem(
                        value: entry.key,
                        child: Text(entry.value),
                      ),
                  ],
                  onChanged: (value) {
                    if (value != null) setDialogState(() => severity = value);
                  },
                ),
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
                        await ref
                            .read(vehicleRepositoryProvider)
                            .createComplaint(
                              vehicleId: widget.vehicleId,
                              title: title.text,
                              symptomCategory: category,
                              severity: severity,
                            );
                        if (dialogContext.mounted) {
                          Navigator.pop(dialogContext);
                        }
                        if (mounted) {
                          await _load();
                          if (mounted) showSnack(context, 'Keluhan disimpan');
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
    title.dispose();
  }

  Future<void> _toggle(VehicleComplaint complaint) async {
    String? logId;
    if (!complaint.isResolved) {
      final logs = await ref
          .read(maintenanceRepositoryProvider)
          .cached(widget.vehicleId);
      if (!mounted) return;
      if (logs.isNotEmpty) {
        final picked = await showDialog<String>(
          context: context,
          builder: (dialogContext) => AlertDialog(
            title: const Text('Selesaikan keluhan'),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Tanpa log servis'),
                    onTap: () => Navigator.pop(dialogContext, ''),
                  ),
                  for (final log in logs)
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(Format.date(log.serviceDate)),
                      subtitle: Text(
                        log.workshopName == null || log.workshopName!.isEmpty
                            ? Format.rupiah(log.totalCost)
                            : '${log.workshopName} · ${Format.rupiah(log.totalCost)}',
                      ),
                      onTap: () => Navigator.pop(dialogContext, log.id),
                    ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: const Text('Batal'),
              ),
            ],
          ),
        );
        if (picked == null || !mounted) return;
        logId = picked.isEmpty ? null : picked;
      }
    }
    try {
      await ref
          .read(vehicleRepositoryProvider)
          .resolveComplaint(
            complaintId: complaint.id,
            vehicleId: widget.vehicleId,
            resolved: !complaint.isResolved,
            resolvedLogId: logId,
          );
      await _load();
    } on ApiException catch (error) {
      if (mounted) showSnack(context, error.message);
    }
  }

  Future<void> _delete(VehicleComplaint complaint) async {
    final ok = await confirmAction(
      context,
      title: 'Hapus keluhan?',
      message: '${complaint.title} akan dihapus.',
      confirmLabel: 'Hapus',
    );
    if (!ok || !mounted) return;
    try {
      await ref
          .read(vehicleRepositoryProvider)
          .deleteComplaint(
            complaintId: complaint.id,
            vehicleId: widget.vehicleId,
          );
      await _load();
      if (mounted) showSnack(context, 'Keluhan dihapus');
    } on ApiException catch (error) {
      if (mounted) showSnack(context, error.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final queue = ref.watch(syncQueueProvider).value ?? const <SyncQueueRow>[];
    final queueStatus = {for (final row in queue) row.entityId: row.status};
    final visible = _complaints
        .where((c) => _showResolved || !c.isResolved)
        .toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FilledButton.icon(
          onPressed: _add,
          icon: const Icon(Icons.add_rounded, size: 18),
          label: const Text('Tambah keluhan'),
        ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text('Tampilkan yang selesai'),
          value: _showResolved,
          onChanged: (value) => setState(() => _showResolved = value),
        ),
        if (_loading)
          const ListSkeleton(count: 2)
        else if (_error != null)
          ErrorBox(message: _error!, onRetry: _load)
        else if (visible.isEmpty)
          Text(
            'Belum ada keluhan. Catat gejala agar tidak terlupa saat servis.',
            style: MotoType.captionStyle.copyWith(color: tokens.textSecondary),
          )
        else
          for (final complaint in visible) ...[
            MotoCard(
              child: Padding(
                padding: const EdgeInsets.all(MotoSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            complaint.title,
                            style: MotoType.cardTitle.copyWith(
                              color: tokens.textPrimary,
                              fontSize: MotoType.title,
                              decoration: complaint.isResolved
                                  ? TextDecoration.lineThrough
                                  : null,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: MotoSpacing.sm,
                            vertical: MotoSpacing.xs,
                          ),
                          decoration: BoxDecoration(
                            color:
                                (complaint.severity == 'high'
                                        ? tokens.statusOverdue
                                        : complaint.severity == 'medium'
                                        ? tokens.statusWarning
                                        : tokens.accent)
                                    .withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(
                              MotoDims.pillRadius,
                            ),
                          ),
                          child: Text(
                            complaintSeverities[complaint.severity] ?? '',
                            style: MotoType.captionStyle.copyWith(
                              color: complaint.severity == 'high'
                                  ? tokens.statusOverdue
                                  : complaint.severity == 'medium'
                                  ? tokens.statusWarning
                                  : tokens.accent,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${symptomCategories[complaint.symptomCategory] ?? complaint.symptomCategory}'
                      ' · ${complaintSeverities[complaint.severity] ?? complaint.severity}'
                      '${complaint.isResolved ? ' · Selesai${_logs[complaint.resolvedLogId] != null ? ' (Servis ${Format.date(_logs[complaint.resolvedLogId]!.serviceDate)})' : ''}' : ''}',
                      style: MotoType.captionStyle.copyWith(
                        color: tokens.textSecondary,
                      ),
                    ),
                    if (queueStatus[complaint.id] != null) ...[
                      const SizedBox(height: 4),
                      SyncStatusBadge(
                        conflict: queueStatus[complaint.id] == 'conflict',
                      ),
                    ],
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () => _toggle(complaint),
                          child: Text(
                            complaint.isResolved
                                ? 'Buka lagi'
                                : 'Tandai selesai',
                          ),
                        ),
                        TextButton(
                          onPressed: () => _delete(complaint),
                          child: const Text('Hapus'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: MotoSpacing.sm),
          ],
      ],
    );
  }
}
