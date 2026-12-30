import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/app_providers.dart';
import '../../components.dart';
import '../../ui.dart';
import '../database/app_database.dart';
import 'sync_conflicts_provider.dart';

String _operationLabel(String operation) => switch (operation) {
  'fuel.create' => 'Simpan catatan BBM',
  'fuel.delete' => 'Hapus catatan BBM',
  'maintenance.create' => 'Simpan catatan servis',
  'maintenance.delete' => 'Hapus catatan servis',
  'vehicles.create' => 'Tambah kendaraan',
  'vehicles.updateOdometer' => 'Update odometer',
  'vehicles.delete' => 'Hapus kendaraan',
  'rules.create' => 'Tambah komponen servis',
  'rules.update' => 'Ubah komponen servis',
  'rules.delete' => 'Hapus komponen servis',
  'trips.save' => 'Simpan perjalanan',
  _ => operation,
};

class SyncConflictButton extends ConsumerWidget {
  const SyncConflictButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final queue = ref.watch(syncQueueProvider).value ?? const <SyncQueueRow>[];
    if (queue.isEmpty) return const SizedBox.shrink();
    final hasConflict = queue.any((row) => row.status == 'conflict');
    return IconButton(
      tooltip: hasConflict
          ? 'Sinkronisasi bermasalah'
          : 'Menunggu sinkronisasi',
      onPressed: () => showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        showDragHandle: true,
        useSafeArea: true,
        builder: (_) => const _SyncConflictsSheet(),
      ),
      icon: Badge.count(
        count: queue.length,
        child: Icon(
          hasConflict
              ? Icons.sync_problem_rounded
              : Icons.cloud_upload_outlined,
        ),
      ),
    );
  }
}

class _SyncConflictsSheet extends ConsumerWidget {
  const _SyncConflictsSheet();

  Future<void> _retry(WidgetRef ref, SyncQueueRow row) async {
    await ref.read(syncQueueServiceProvider).retry(row.id);
  }

  Future<void> _syncNow(BuildContext context, WidgetRef ref) async {
    final ok = await ref.read(syncQueueServiceProvider).process();
    if (!context.mounted) return;
    showSnack(
      context,
      ok ? 'Semua perubahan tersinkron' : 'Sebagian perubahan belum tersinkron',
    );
  }

  Future<void> _discard(
    BuildContext context,
    WidgetRef ref,
    SyncQueueRow row,
  ) async {
    final ok = await confirmAction(
      context,
      title: 'Buang perubahan?',
      message:
          'Perubahan lokal "${_operationLabel(row.operation)}" akan dibuang dan tidak dikirim ke server.',
      confirmLabel: 'Buang',
    );
    if (!ok || !context.mounted) return;
    await ref.read(syncQueueServiceProvider).discard(row);
    if (context.mounted) showSnack(context, 'Perubahan lokal dibuang');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tokens = context.tokens;
    final queue = ref.watch(syncQueueProvider).value ?? const <SyncQueueRow>[];
    final pending = queue.where((row) => row.status != 'conflict').toList();
    final conflicts = queue.where((row) => row.status == 'conflict').toList();
    return Padding(
      padding: EdgeInsets.only(
        left: MotoSpacing.screen,
        right: MotoSpacing.screen,
        bottom: MediaQuery.of(context).viewInsets.bottom + MotoSpacing.xxl,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              conflicts.isEmpty
                  ? 'Menunggu sinkronisasi'
                  : 'Sinkronisasi bermasalah',
              style: MotoType.sectionHeading.copyWith(
                color: tokens.textPrimary,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: MotoSpacing.xs),
            Text(
              conflicts.isEmpty
                  ? 'Perubahan berikut tersimpan di perangkat dan menunggu koneksi untuk dikirim ke server.'
                  : 'Perubahan berikut ditolak server. Coba lagi setelah data diperbaiki, atau buang perubahan lokalnya.',
              style: MotoType.captionStyle.copyWith(
                color: tokens.textSecondary,
              ),
            ),
            if (pending.isNotEmpty) ...[
              const SizedBox(height: MotoSpacing.md),
              for (final row in pending)
                Padding(
                  padding: const EdgeInsets.only(bottom: MotoSpacing.sm),
                  child: MotoCard(
                    child: Padding(
                      padding: const EdgeInsets.all(MotoSpacing.md),
                      child: Row(
                        children: [
                          const Icon(Icons.cloud_upload_outlined, size: 18),
                          const SizedBox(width: MotoSpacing.sm),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _operationLabel(row.operation),
                                  style: MotoType.cardTitle.copyWith(
                                    color: tokens.textPrimary,
                                    fontSize: MotoType.title,
                                  ),
                                ),
                                if (row.lastError != null &&
                                    row.lastError!.isNotEmpty) ...[
                                  const SizedBox(height: 2),
                                  Text(
                                    row.lastError!,
                                    style: MotoType.captionStyle.copyWith(
                                      color: tokens.textMuted,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              Align(
                alignment: Alignment.centerRight,
                child: FilledButton.icon(
                  onPressed: () => _syncNow(context, ref),
                  icon: const Icon(Icons.sync_rounded, size: 18),
                  label: const Text('Sinkronkan sekarang'),
                ),
              ),
              const SizedBox(height: MotoSpacing.md),
            ],
            if (conflicts.isEmpty && pending.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: MotoSpacing.xl),
                child: Text(
                  'Tidak ada perubahan tertunda.',
                  textAlign: TextAlign.center,
                  style: MotoType.bodyStyle.copyWith(
                    color: tokens.textSecondary,
                  ),
                ),
              )
            else
              for (final row in conflicts)
                Padding(
                  padding: const EdgeInsets.only(bottom: MotoSpacing.sm),
                  child: MotoCard(
                    child: Padding(
                      padding: const EdgeInsets.all(MotoSpacing.md),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _operationLabel(row.operation),
                            style: MotoType.cardTitle.copyWith(
                              color: tokens.textPrimary,
                              fontSize: MotoType.title,
                            ),
                          ),
                          if (row.lastError != null &&
                              row.lastError!.isNotEmpty) ...[
                            const SizedBox(height: 4),
                            Text(
                              row.lastError!,
                              style: MotoType.captionStyle.copyWith(
                                color: tokens.statusOverdue,
                              ),
                            ),
                          ],
                          const SizedBox(height: 4),
                          Text(
                            'Percobaan: ${row.attempts}',
                            style: MotoType.captionStyle.copyWith(
                              color: tokens.textMuted,
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              TextButton(
                                onPressed: () => _discard(context, ref, row),
                                child: const Text('Buang'),
                              ),
                              const SizedBox(width: MotoSpacing.xs),
                              FilledButton(
                                onPressed: () => _retry(ref, row),
                                child: const Text('Coba lagi'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
          ],
        ),
      ),
    );
  }
}
