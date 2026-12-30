import 'dart:io';

import 'package:file_selector/file_selector.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';

import '../app/app_providers.dart';
import '../components.dart';
import '../features/documents/application/document_providers.dart';
import '../features/documents/domain/document_models.dart';
import '../features/documents/domain/document_status.dart';
import '../features/documents/domain/month_calendar.dart';
import '../features/documents/presentation/document_ui.dart';
import '../ui.dart';

class DocumentDetailScreen extends ConsumerWidget {
  const DocumentDetailScreen({super.key, required this.documentId});

  final String documentId;

  Future<void> _changeExpiration(
    BuildContext context,
    WidgetRef ref,
    DocumentRecord document,
  ) async {
    final picked = await pickDateString(
      context,
      initial: document.expirationDate,
    );
    if (picked == null) return;
    await ref
        .read(documentRepositoryProvider)
        .setExpirationDate(document.id, picked);
    if (!context.mounted) return;
    showSnack(context, 'Tanggal berlaku diperbarui');
  }

  Future<void> _renew(
    BuildContext context,
    WidgetRef ref,
    DocumentRecord document,
  ) async {
    await showFormDialog(
      context: context,
      title: 'Perpanjang dokumen',
      builder: (_) => _RenewSheet(document: document),
    );
  }

  Future<void> _addAttachment(
    BuildContext context,
    WidgetRef ref,
    DocumentRecord document,
  ) async {
    try {
      const imageGroup = XTypeGroup(
        label: 'Gambar',
        extensions: ['jpg', 'jpeg', 'png', 'heic', 'webp'],
        uniformTypeIdentifiers: ['public.image'],
      );
      const pdfGroup = XTypeGroup(
        label: 'PDF',
        extensions: ['pdf'],
        uniformTypeIdentifiers: ['com.adobe.pdf'],
        mimeTypes: ['application/pdf'],
      );
      final file = await openFile(
        acceptedTypeGroups: const [imageGroup, pdfGroup],
      );
      if (file == null) return;
      final lower = file.name.toLowerCase();
      final mime = lower.endsWith('.pdf')
          ? 'application/pdf'
          : lower.endsWith('.png')
          ? 'image/png'
          : lower.endsWith('.heic')
          ? 'image/heic'
          : lower.endsWith('.webp')
          ? 'image/webp'
          : 'image/jpeg';
      await ref
          .read(documentRepositoryProvider)
          .addAttachment(
            documentId: document.id,
            sourcePath: file.path,
            fileName: file.name,
            mime: mime,
          );
      if (!context.mounted) return;
      showSnack(context, 'Lampiran ditambahkan');
    } catch (_) {
      if (context.mounted) showSnack(context, 'Gagal menambahkan lampiran');
    }
  }

  Future<void> _viewAttachment(
    BuildContext context,
    WidgetRef ref,
    DocumentAttachment attachment,
  ) async {
    final state = await ref
        .read(documentRepositoryProvider)
        .resolveAttachmentPath(attachment);
    if (!context.mounted) return;
    if (attachment.isImage) {
      await showDialog<void>(
        context: context,
        builder: (context) => Dialog(
          insetPadding: const EdgeInsets.all(MotoSpacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: InteractiveViewer(
                  child: Image.file(
                    File(state),
                    errorBuilder: (_, _, _) => const Padding(
                      padding: EdgeInsets.all(MotoSpacing.xxl),
                      child: Text('Gambar tidak dapat dibuka'),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(MotoSpacing.md),
                child: Text(
                  attachment.name,
                  style: MotoType.captionStyle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      );
      return;
    }
    await showFormDialog(
      context: context,
      title: 'Lampiran PDF',
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              const Icon(Icons.picture_as_pdf_outlined),
              const SizedBox(width: MotoSpacing.sm),
              Expanded(
                child: Text(
                  attachment.name,
                  style: MotoType.cardTitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: MotoSpacing.md),
          Text(
            'Pratinjau PDF dibuka melalui lembar bagikan sistem.',
            style: MotoType.captionStyle.copyWith(
              color: context.tokens.textSecondary,
            ),
          ),
          const SizedBox(height: MotoSpacing.lg),
          PillButton(
            label: 'Buka / Bagikan PDF',
            icon: Icons.open_in_new_rounded,
            onPressed: () => SharePlus.instance.share(
              ShareParams(files: [XFile(state, mimeType: 'application/pdf')]),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final documentAsync = ref.watch(documentProvider(documentId));
    final historyAsync = ref.watch(documentHistoryProvider(documentId));
    final types = ref.watch(documentTypesProvider).value ?? const <DocumentType>[];
    final tokens = context.tokens;
    final document = documentAsync.value;
    if (documentAsync.isLoading && document == null) {
      return const Scaffold(body: ListSkeleton(count: 4));
    }
    if (document == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Dokumen')),
        body: const Center(child: Text('Dokumen tidak ditemukan.')),
      );
    }
    final type = types.where((item) => item.id == document.typeId).firstOrNull;
    final summary = summarizeDocument(document, now: DateTime.now());
    final status = summary.status;
    final statusColorValue = documentStatusColor(context, status);
    final history = historyAsync.value ?? const <DocumentRenewalHistoryEntry>[];

    return Scaffold(
      appBar: AppBar(
        title: Text(document.name),
        actions: [
          IconButton(
            tooltip: 'Ubah dokumen',
            onPressed: () => context.push('/documents/${document.id}/edit'),
            icon: const Icon(Icons.edit_outlined),
          ),
          PopupMenuButton<String>(
            tooltip: 'Menu dokumen',
            icon: const Icon(Icons.more_vert_rounded),
            onSelected: (value) async {
              if (value == 'toggleActive') {
                await ref
                    .read(documentRepositoryProvider)
                    .setDocumentActive(document.id, !document.isActive);
              } else if (value == 'delete') {
                final ok = await confirmAction(
                  context,
                  title: 'Hapus dokumen?',
                  message:
                      '${document.name} beserta riwayat perpanjangannya akan dihapus.',
                  confirmLabel: 'Hapus',
                );
                if (!ok) return;
                await ref
                    .read(documentRepositoryProvider)
                    .deleteDocument(document.id);
                if (context.mounted) context.go('/documents');
              }
            },
            itemBuilder: (_) => [
              PopupMenuItem(
                value: 'toggleActive',
                child: Text(
                  document.isActive ? 'Nonaktifkan dokumen' : 'Aktifkan dokumen',
                ),
              ),
              const PopupMenuItem(
                value: 'delete',
                child: Text('Hapus dokumen'),
              ),
            ],
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          MotoSpacing.screen,
          MotoSpacing.md,
          MotoSpacing.screen,
          MotoSpacing.xxxl,
        ),
        children: [
          MotoCard(
            child: Padding(
              padding: const EdgeInsets.all(MotoSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: statusColorValue.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(
                            MotoDims.controlRadius,
                          ),
                        ),
                        child: Icon(
                          documentIconFor(type?.iconKey),
                          color: statusColorValue,
                        ),
                      ),
                      const SizedBox(width: MotoSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              document.name,
                              style: MotoType.sectionHeading.copyWith(
                                color: tokens.textPrimary,
                              ),
                            ),
                            if (type != null)
                              Text(
                                type.name,
                                style: MotoType.captionStyle.copyWith(
                                  color: tokens.textSecondary,
                                ),
                              ),
                          ],
                        ),
                      ),
                      if (!document.isActive)
                        Text(
                          'Nonaktif',
                          style: MotoType.captionStyle.copyWith(
                            color: tokens.textMuted,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: MotoSpacing.lg),
                  Row(
                    children: [
                      Icon(
                        documentStatusIcon(status),
                        size: 18,
                        color: statusColorValue,
                      ),
                      const SizedBox(width: MotoSpacing.sm),
                      Text(
                        status.label,
                        style: MotoType.cardTitle.copyWith(
                          color: statusColorValue,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        documentDaysLabel(summary),
                        style: MotoType.captionStyle.copyWith(
                          color: statusColorValue,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: MotoSpacing.md),
                  _DetailRow(
                    label: 'Berlaku sampai',
                    value: document.expirationDate ?? 'Belum diisi',
                    trailing: TextButton(
                      onPressed: () => _changeExpiration(context, ref, document),
                      child: const Text('Ubah'),
                    ),
                  ),
                  _DetailRow(
                    label: 'Pengingat berikutnya',
                    value: summary.nextReminder == null
                        ? '-'
                        : '${nextReminderLabel(summary.nextReminder)} '
                              '(${reminderKindLabel(summary.nextReminder!.kind)})',
                  ),
                  if (summary.actionLabel.isNotEmpty) ...[
                    const SizedBox(height: MotoSpacing.sm),
                    Text(
                      summary.actionLabel,
                      style: MotoType.captionStyle.copyWith(
                        color: tokens.accent,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                  const SizedBox(height: MotoSpacing.lg),
                  Row(
                    children: [
                      Expanded(
                        child: PillButton(
                          label: 'Perpanjang',
                          icon: Icons.autorenew_rounded,
                          onPressed: () => _renew(context, ref, document),
                        ),
                      ),
                      const SizedBox(width: MotoSpacing.sm),
                      Expanded(
                        child: PillButton(
                          label: 'Ubah',
                          outlined: true,
                          icon: Icons.edit_outlined,
                          onPressed: () =>
                              context.push('/documents/${document.id}/edit'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: MotoSpacing.md),
          MotoCard(
            child: Padding(
              padding: const EdgeInsets.all(MotoSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Informasi',
                    style: MotoType.sectionHeading.copyWith(
                      color: tokens.textPrimary,
                    ),
                  ),
                  const SizedBox(height: MotoSpacing.md),
                  _DetailRow(
                    label: 'Nomor dokumen',
                    value: document.documentNumber ?? '-',
                  ),
                  _DetailRow(
                    label: 'Tanggal terbit',
                    value: document.issueDate ?? '-',
                  ),
                  _DetailRow(
                    label: 'Berlaku mulai',
                    value: document.validFrom ?? '-',
                  ),
                  _DetailRow(
                    label: 'Perpanjangan terakhir',
                    value: document.lastRenewalDate ?? '-',
                  ),
                  for (final field in type?.fields ?? const <DocumentFieldDef>[])
                    if ((document.customFields[field.key] ?? '').isNotEmpty)
                      _DetailRow(
                        label: field.label,
                        value: document.customFields[field.key]!,
                      ),
                  if (document.notes != null && document.notes!.isNotEmpty)
                    _DetailRow(label: 'Catatan', value: document.notes!),
                ],
              ),
            ),
          ),
          const SizedBox(height: MotoSpacing.md),
          MotoCard(
            child: Padding(
              padding: const EdgeInsets.all(MotoSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Pengingat',
                    style: MotoType.sectionHeading.copyWith(
                      color: tokens.textPrimary,
                    ),
                  ),
                  const SizedBox(height: MotoSpacing.md),
                  _DetailRow(
                    label: 'Status pengingat',
                    value: document.reminderEnabled ? 'Aktif' : 'Nonaktif',
                  ),
                  _DetailRow(
                    label: 'Mulai diingatkan',
                    value: '${document.reminderLeadMonths} bulan sebelum',
                  ),
                  _DetailRow(
                    label: 'Interval ulangan',
                    value: document.reminderRepeatMonths > 0
                        ? '${document.reminderRepeatMonths} bulan'
                        : '-',
                  ),
                  _DetailRow(
                    label: 'Pengingat tambahan',
                    value: document.additionalReminderDays.isEmpty
                        ? '-'
                        : '${document.additionalReminderDays.join(', ')} hari sebelum',
                  ),
                  _DetailRow(
                    label: 'Setelah kedaluwarsa',
                    value: document.afterExpirationDays.isEmpty
                        ? 'Nonaktif'
                        : '${document.afterExpirationDays.join(', ')} hari sesudah',
                  ),
                  _DetailRow(
                    label: 'Waktu notifikasi',
                    value: reminderTimeLabel(document.reminderTime),
                  ),
                  if (document.nextReminderOverride != null)
                    _DetailRow(
                      label: 'Override manual',
                      value: document.nextReminderOverride!,
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: MotoSpacing.md),
          MotoCard(
            child: Padding(
              padding: const EdgeInsets.all(MotoSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Lampiran',
                          style: MotoType.sectionHeading.copyWith(
                            color: tokens.textPrimary,
                          ),
                        ),
                      ),
                      TextButton.icon(
                        onPressed: () =>
                            _addAttachment(context, ref, document),
                        icon: const Icon(Icons.attach_file_rounded, size: 18),
                        label: const Text('Tambah'),
                      ),
                    ],
                  ),
                  if (document.attachments.isEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: MotoSpacing.xs),
                      child: Text(
                        'Belum ada lampiran gambar atau PDF.',
                        style: MotoType.captionStyle.copyWith(
                          color: tokens.textSecondary,
                        ),
                      ),
                    )
                  else
                    for (final attachment in document.attachments)
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Icon(
                          attachment.isImage
                              ? Icons.image_outlined
                              : Icons.picture_as_pdf_outlined,
                        ),
                        title: Text(
                          attachment.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        subtitle: Text(attachment.isImage ? 'Gambar' : 'PDF'),
                        trailing: IconButton(
                          tooltip: 'Hapus lampiran',
                          onPressed: () async {
                            final ok = await confirmAction(
                              context,
                              title: 'Hapus lampiran?',
                              message: attachment.name,
                              confirmLabel: 'Hapus',
                            );
                            if (!ok) return;
                            await ref
                                .read(documentRepositoryProvider)
                                .removeAttachment(
                                  documentId: document.id,
                                  attachmentId: attachment.id,
                                );
                          },
                          icon: const Icon(Icons.delete_outline_rounded),
                        ),
                        onTap: () =>
                            _viewAttachment(context, ref, attachment),
                      ),
                ],
              ),
            ),
          ),
          const SizedBox(height: MotoSpacing.md),
          MotoCard(
            child: Padding(
              padding: const EdgeInsets.all(MotoSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Riwayat perpanjangan',
                    style: MotoType.sectionHeading.copyWith(
                      color: tokens.textPrimary,
                    ),
                  ),
                  const SizedBox(height: MotoSpacing.md),
                  if (history.isEmpty)
                    Text(
                      'Belum ada riwayat perpanjangan. Perubahan tanggal berlaku '
                      'tidak otomatis mencatat riwayat — gunakan tombol Perpanjang.',
                      style: MotoType.captionStyle.copyWith(
                        color: tokens.textSecondary,
                      ),
                    )
                  else
                    for (final entry in history) ...[
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 3),
                            child: Icon(
                              Icons.history_rounded,
                              size: 16,
                              color: tokens.textSecondary,
                            ),
                          ),
                          const SizedBox(width: MotoSpacing.sm),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${entry.previousExpirationDate ?? '-'} → ${entry.newExpirationDate}',
                                  style: MotoType.cardTitle.copyWith(
                                    color: tokens.textPrimary,
                                  ),
                                ),
                                Text(
                                  'Diperpanjang ${entry.renewalDate}'
                                  '${entry.note == null || entry.note!.isEmpty ? '' : ' · ${entry.note}'}',
                                  style: MotoType.captionStyle.copyWith(
                                    color: tokens.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: MotoSpacing.md),
                    ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.label, required this.value, this.trailing});

  final String label;
  final String value;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 132,
            child: Text(
              label,
              style: MotoType.captionStyle.copyWith(
                color: tokens.textSecondary,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: MotoType.bodyStyle.copyWith(color: tokens.textPrimary),
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}

class _RenewSheet extends ConsumerStatefulWidget {
  const _RenewSheet({required this.document});

  final DocumentRecord document;

  @override
  ConsumerState<_RenewSheet> createState() => _RenewSheetState();
}

class _RenewSheetState extends ConsumerState<_RenewSheet> {
  late String _renewalDate = formatDateOnly(
    dateOnly(DateTime.now()),
  );
  String? _newExpiration;
  final _note = TextEditingController();
  bool _saving = false;
  String? _error;

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_newExpiration == null) {
      setState(() => _error = 'Pilih tanggal berlaku yang baru.');
      return;
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await ref
          .read(documentRepositoryProvider)
          .renewDocument(
            documentId: widget.document.id,
            newExpirationDate: _newExpiration!,
            renewalDate: _renewalDate,
            note: _note.text.trim(),
          );
      if (!mounted) return;
      Navigator.of(context).pop();
      showSnack(context, 'Dokumen diperpanjang');
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _saving = false;
        _error = 'Gagal memperpanjang dokumen.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Masa berlaku saat ini: ${widget.document.expirationDate ?? '-'}',
          style: MotoType.captionStyle.copyWith(color: tokens.textSecondary),
        ),
        const SizedBox(height: MotoSpacing.md),
        OutlinedButton.icon(
          onPressed: () async {
            final picked = await pickDateString(
              context,
              initial: _newExpiration,
            );
            if (picked != null) setState(() => _newExpiration = picked);
          },
          icon: const Icon(Icons.event_rounded, size: 18),
          label: Text(
            _newExpiration == null
                ? 'Pilih masa berlaku baru'
                : 'Berlaku sampai $_newExpiration',
          ),
        ),
        const SizedBox(height: MotoSpacing.md),
        OutlinedButton.icon(
          onPressed: () async {
            final picked = await pickDateString(context, initial: _renewalDate);
            if (picked != null) setState(() => _renewalDate = picked);
          },
          icon: const Icon(Icons.today_rounded, size: 18),
          label: Text('Tanggal perpanjangan: $_renewalDate'),
        ),
        const SizedBox(height: MotoSpacing.md),
        TextField(
          controller: _note,
          decoration: const InputDecoration(labelText: 'Catatan (opsional)'),
        ),
        if (_error != null) ...[
          const SizedBox(height: MotoSpacing.sm),
          ErrorBox(message: _error!),
        ],
        const SizedBox(height: MotoSpacing.lg),
        PillButton(
          label: 'Simpan Perpanjangan',
          loading: _saving,
          onPressed: _save,
        ),
      ],
    );
  }
}
