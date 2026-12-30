import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../api.dart';
import '../app/app_providers.dart';
import '../components.dart';
import '../core/database/app_database.dart';
import '../core/sync/sync_conflicts_provider.dart';
import '../main.dart';
import '../models.dart';
import '../ui.dart';

class WorkshopsSheet extends ConsumerStatefulWidget {
  const WorkshopsSheet({super.key, required this.vehicleId});

  final String vehicleId;

  @override
  ConsumerState<WorkshopsSheet> createState() => _WorkshopsSheetState();
}

class _WorkshopsSheetState extends ConsumerState<WorkshopsSheet> {
  List<TrustedWorkshop> _workshops = const [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final repo = ref.read(vehicleRepositoryProvider);
    try {
      final cached = await repo.cachedWorkshops(widget.vehicleId);
      if (mounted) {
        setState(() {
          _workshops = cached;
          _loading = false;
          _error = null;
        });
      }
      final fresh = await repo.refreshWorkshops(widget.vehicleId);
      if (mounted) {
        setState(() {
          _workshops = fresh;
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
          _error = _workshops.isEmpty ? error.message : null;
        });
      }
    }
  }

  Future<void> _edit([TrustedWorkshop? workshop]) async {
    final name = TextEditingController(text: workshop?.name ?? '');
    final specialty = TextEditingController(text: workshop?.specialty ?? '');
    final address = TextEditingController(
      text: workshop?.addressOrMapsUrl ?? '',
    );
    final phone = TextEditingController(text: workshop?.phoneNumber ?? '');
    final notes = TextEditingController(text: workshop?.notes ?? '');
    var rating = workshop?.rating ?? 5;
    String? error;
    var busy = false;
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setDialogState) => AlertDialog(
          title: Text(workshop == null ? 'Tambah bengkel' : 'Ubah bengkel'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: name,
                  decoration: const InputDecoration(labelText: 'Nama bengkel'),
                ),
                TextField(
                  controller: specialty,
                  decoration: const InputDecoration(labelText: 'Spesialisasi'),
                ),
                TextField(
                  controller: phone,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(labelText: 'Nomor telepon'),
                ),
                TextField(
                  controller: address,
                  decoration: const InputDecoration(
                    labelText: 'Alamat / link maps',
                  ),
                ),
                DropdownButtonFormField<int>(
                  initialValue: rating,
                  decoration: const InputDecoration(labelText: 'Rating'),
                  items: [
                    for (var i = 1; i <= 5; i++)
                      DropdownMenuItem(value: i, child: Text('$i bintang')),
                  ],
                  onChanged: (value) {
                    if (value != null) setDialogState(() => rating = value);
                  },
                ),
                TextField(
                  controller: notes,
                  maxLines: 3,
                  decoration: const InputDecoration(labelText: 'Catatan'),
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
                      final repo = ref.read(vehicleRepositoryProvider);
                      try {
                        if (workshop == null) {
                          await repo.createWorkshop(
                            vehicleId: widget.vehicleId,
                            name: name.text,
                            specialty: specialty.text,
                            addressOrMapsUrl: address.text,
                            phoneNumber: phone.text,
                            rating: rating,
                            notes: notes.text,
                          );
                        } else {
                          await repo.updateWorkshop(
                            workshopId: workshop.id,
                            vehicleId: widget.vehicleId,
                            name: name.text,
                            specialty: specialty.text,
                            addressOrMapsUrl: address.text,
                            phoneNumber: phone.text,
                            rating: rating,
                            notes: notes.text,
                          );
                        }
                        if (dialogContext.mounted) {
                          Navigator.pop(dialogContext);
                        }
                        if (mounted) {
                          await _load();
                          if (mounted) showSnack(context, 'Bengkel disimpan');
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
    name.dispose();
    specialty.dispose();
    address.dispose();
    phone.dispose();
    notes.dispose();
  }

  Future<void> _delete(TrustedWorkshop workshop) async {
    final ok = await confirmAction(
      context,
      title: 'Hapus bengkel?',
      message: '${workshop.name} akan dihapus dari daftar bengkel terpercaya.',
      confirmLabel: 'Hapus',
    );
    if (!ok || !mounted) return;
    try {
      await ref
          .read(vehicleRepositoryProvider)
          .deleteWorkshop(workshopId: workshop.id, vehicleId: widget.vehicleId);
      await _load();
      if (mounted) showSnack(context, 'Bengkel dihapus');
    } on ApiException catch (error) {
      if (mounted) showSnack(context, error.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final queue = ref.watch(syncQueueProvider).value ?? const <SyncQueueRow>[];
    final queueStatus = {for (final row in queue) row.entityId: row.status};
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FilledButton.icon(
          onPressed: () => _edit(),
          icon: const Icon(Icons.add_rounded, size: 18),
          label: const Text('Tambah bengkel'),
        ),
        const SizedBox(height: MotoSpacing.md),
        if (_loading)
          const ListSkeleton(count: 2)
        else if (_error != null)
          ErrorBox(message: _error!, onRetry: _load)
        else if (_workshops.isEmpty)
          Text(
            'Belum ada bengkel terpercaya. Tambahkan bengkel langgananmu.',
            style: MotoType.captionStyle.copyWith(color: tokens.textSecondary),
          )
        else
          for (final workshop in _workshops) ...[
            MotoCard(
              child: Padding(
                padding: const EdgeInsets.all(MotoSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            workshop.name,
                            style: MotoType.cardTitle.copyWith(
                              color: tokens.textPrimary,
                              fontSize: MotoType.title,
                            ),
                          ),
                        ),
                        Icon(
                          Icons.star_rounded,
                          size: 16,
                          color: tokens.accent,
                        ),
                        const SizedBox(width: 2),
                        Text(
                          '${workshop.rating}',
                          style: MotoType.captionStyle.copyWith(
                            color: tokens.textPrimary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    if (workshop.specialty != null)
                      Text(
                        workshop.specialty!,
                        style: MotoType.captionStyle.copyWith(
                          color: tokens.textSecondary,
                        ),
                      ),
                    if (workshop.phoneNumber != null)
                      Text(
                        workshop.phoneNumber!,
                        style: MotoType.captionStyle.copyWith(
                          color: tokens.textSecondary,
                        ),
                      ),
                    if (workshop.addressOrMapsUrl != null)
                      Text(
                        workshop.addressOrMapsUrl!,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: MotoType.captionStyle.copyWith(
                          color: tokens.textSecondary,
                        ),
                      ),
                    if (workshop.notes != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          workshop.notes!,
                          style: MotoType.bodyStyle.copyWith(
                            color: tokens.textPrimary,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    if (queueStatus[workshop.id] != null) ...[
                      const SizedBox(height: 4),
                      SyncStatusBadge(
                        conflict: queueStatus[workshop.id] == 'conflict',
                      ),
                    ],
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () => _edit(workshop),
                          child: const Text('Ubah'),
                        ),
                        TextButton(
                          onPressed: () => _delete(workshop),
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
