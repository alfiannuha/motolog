import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app/app_providers.dart';
import '../components.dart';
import '../features/documents/application/document_providers.dart';
import '../features/documents/domain/document_models.dart';
import '../features/documents/domain/document_types.dart';
import '../features/documents/presentation/document_ui.dart';
import '../ui.dart';

class DocumentTypesScreen extends ConsumerWidget {
  const DocumentTypesScreen({super.key});

  Future<void> _edit(
    BuildContext context,
    WidgetRef ref,
    DocumentType? existing,
  ) async {
    await showFormDialog(
      context: context,
      title: existing == null ? 'Tambah tipe dokumen' : 'Ubah tipe dokumen',
      builder: (_) => _TypeEditor(existing: existing),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final types = ref.watch(documentTypesProvider).value ?? const <DocumentType>[];
    final tokens = context.tokens;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tipe Dokumen'),
        actions: [
          IconButton(
            tooltip: 'Tambah tipe',
            onPressed: () => _edit(context, ref, null),
            icon: const Icon(Icons.add_rounded),
          ),
        ],
      ),
      body: types.isEmpty
          ? const ListSkeleton(count: 3)
          : ListView(
              padding: const EdgeInsets.fromLTRB(
                MotoSpacing.screen,
                MotoSpacing.md,
                MotoSpacing.screen,
                MotoSpacing.xxxl,
              ),
              children: [
                for (final type in types) ...[
                  MotoCard(
                    onTap: () => _edit(context, ref, type),
                    child: Padding(
                      padding: const EdgeInsets.all(MotoSpacing.lg),
                      child: Row(
                        children: [
                          Icon(
                            documentIconFor(type.iconKey),
                            color: tokens.textSecondary,
                          ),
                          const SizedBox(width: MotoSpacing.md),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  type.name,
                                  style: MotoType.cardTitle.copyWith(
                                    color: tokens.textPrimary,
                                  ),
                                ),
                                Text(
                                  '${type.isBuiltIn ? 'Bawaan' : 'Custom'} · '
                                  '${type.fields.length} kolom · '
                                  '${type.allowsExpiration ? 'punya masa berlaku' : 'tanpa masa berlaku'}',
                                  style: MotoType.captionStyle.copyWith(
                                    color: tokens.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (!type.isBuiltIn)
                            IconButton(
                              tooltip: 'Hapus tipe',
                              onPressed: () async {
                                final ok = await confirmAction(
                                  context,
                                  title: 'Hapus tipe dokumen?',
                                  message:
                                      'Tipe "${type.name}" tidak akan muncul untuk dokumen baru.',
                                  confirmLabel: 'Hapus',
                                );
                                if (!ok) return;
                                try {
                                  await ref
                                      .read(documentRepositoryProvider)
                                      .deleteDocumentType(type.id);
                                } catch (_) {
                                  if (context.mounted) {
                                    showSnack(context, 'Gagal menghapus tipe');
                                  }
                                }
                              },
                              icon: const Icon(Icons.delete_outline_rounded),
                            ),
                          const Icon(Icons.chevron_right_rounded),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: MotoSpacing.md),
                ],
              ],
            ),
    );
  }
}

class _FieldDraft {
  _FieldDraft({
    this.key = '',
    required this.label,
    required this.type,
    required this.required,
    required this.options,
  });

  final String key;
  final TextEditingController label;
  DocumentFieldType type;
  bool required;
  final TextEditingController options;
}

class _TypeEditor extends ConsumerStatefulWidget {
  const _TypeEditor({this.existing});

  final DocumentType? existing;

  @override
  ConsumerState<_TypeEditor> createState() => _TypeEditorState();
}

class _TypeEditorState extends ConsumerState<_TypeEditor> {
  late final TextEditingController _name = TextEditingController(
    text: widget.existing?.name ?? '',
  );
  late final TextEditingController _lead = TextEditingController(
    text: '${widget.existing?.defaultLeadMonths ?? 3}',
  );
  late final TextEditingController _repeat = TextEditingController(
    text: '${widget.existing?.defaultRepeatMonths ?? 1}',
  );
  late String _iconKey = widget.existing?.iconKey ?? 'document';
  late bool _allowsExpiration = widget.existing?.allowsExpiration ?? true;
  late final List<_FieldDraft> _fields = [
    for (final field in widget.existing?.fields ?? const <DocumentFieldDef>[])
      _FieldDraft(
        key: field.key,
        label: TextEditingController(text: field.label),
        type: field.type,
        required: field.required,
        options: TextEditingController(text: field.options.join(', ')),
      ),
  ];
  bool _saving = false;
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    _lead.dispose();
    _repeat.dispose();
    for (final field in _fields) {
      field.label.dispose();
      field.options.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    if (_name.text.trim().isEmpty) {
      setState(() => _error = 'Nama tipe wajib diisi.');
      return;
    }
    final fields = <DocumentFieldDef>[];
    for (var i = 0; i < _fields.length; i++) {
      final draft = _fields[i];
      final label = draft.label.text.trim();
      if (label.isEmpty) continue;
      final slug = draft.key.isNotEmpty
          ? draft.key
          : label
              .toLowerCase()
              .replaceAll(RegExp(r'[^a-z0-9]+'), '_')
              .replaceAll(RegExp(r'^_+|_+$'), '');
      fields.add(
        DocumentFieldDef(
          key: slug.isEmpty ? 'field_$i' : slug,
          label: label,
          type: draft.type,
          required: draft.required,
          options: draft.type == DocumentFieldType.select
              ? draft.options.text
                    .split(',')
                    .map((item) => item.trim())
                    .where((item) => item.isNotEmpty)
                    .toList()
              : const [],
        ),
      );
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await ref
          .read(documentRepositoryProvider)
          .saveDocumentType(
            DocumentType(
              id: widget.existing?.id ?? '',
              name: _name.text.trim(),
              iconKey: _iconKey,
              isBuiltIn: widget.existing?.isBuiltIn ?? false,
              allowsExpiration: _allowsExpiration,
              fields: fields,
              defaultLeadMonths: int.tryParse(_lead.text.trim()) ?? 3,
              defaultRepeatMonths: int.tryParse(_repeat.text.trim()) ?? 1,
            ),
          );
      if (!mounted) return;
      Navigator.of(context).pop();
      showSnack(context, 'Tipe dokumen disimpan');
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _saving = false;
        _error = 'Gagal menyimpan tipe dokumen.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final isBuiltIn = widget.existing?.isBuiltIn ?? false;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (isBuiltIn)
          Padding(
            padding: const EdgeInsets.only(bottom: MotoSpacing.sm),
            child: Text(
              'Tipe bawaan — kolom dan pengaturan dapat disesuaikan.',
              style: MotoType.captionStyle.copyWith(
                color: tokens.textSecondary,
              ),
            ),
          ),
        TextField(
          controller: _name,
          decoration: const InputDecoration(labelText: 'Nama tipe'),
        ),
        const SizedBox(height: MotoSpacing.md),
        Wrap(
          spacing: MotoSpacing.sm,
          runSpacing: MotoSpacing.sm,
          children: [
            for (final key in documentIconKeys)
              ChoiceChip(
                label: Icon(documentIconFor(key), size: 18),
                selected: _iconKey == key,
                onSelected: (_) => setState(() => _iconKey = key),
              ),
          ],
        ),
        const SizedBox(height: MotoSpacing.sm),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text('Memiliki masa berlaku'),
          value: _allowsExpiration,
          onChanged: (value) => setState(() => _allowsExpiration = value),
        ),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _lead,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Default ingatkan (bulan)',
                ),
              ),
            ),
            const SizedBox(width: MotoSpacing.md),
            Expanded(
              child: TextField(
                controller: _repeat,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Default ulangi (bulan)',
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: MotoSpacing.lg),
        Row(
          children: [
            Expanded(
              child: Text(
                'Kolom khusus',
                style: MotoType.cardTitle.copyWith(color: tokens.textPrimary),
              ),
            ),
            TextButton.icon(
              onPressed: () => setState(
                () => _fields.add(
                  _FieldDraft(
                    label: TextEditingController(),
                    type: DocumentFieldType.text,
                    required: false,
                    options: TextEditingController(),
                  ),
                ),
              ),
              icon: const Icon(Icons.add_rounded, size: 18),
              label: const Text('Kolom'),
            ),
          ],
        ),
        for (var i = 0; i < _fields.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: MotoSpacing.md),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _fields[i].label,
                        decoration: const InputDecoration(labelText: 'Label'),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Hapus kolom',
                      onPressed: () {
                        final removed = _fields.removeAt(i);
                        removed.label.dispose();
                        removed.options.dispose();
                        setState(() {});
                      },
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),
                const SizedBox(height: MotoSpacing.sm),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<DocumentFieldType>(
                        initialValue: _fields[i].type,
                        decoration: const InputDecoration(labelText: 'Tipe'),
                        items: [
                          for (final type in DocumentFieldType.values)
                            DropdownMenuItem(
                              value: type,
                              child: Text(
                                switch (type) {
                                  DocumentFieldType.text => 'Teks',
                                  DocumentFieldType.multiline => 'Teks panjang',
                                  DocumentFieldType.number => 'Angka',
                                  DocumentFieldType.date => 'Tanggal',
                                  DocumentFieldType.select => 'Pilihan',
                                },
                              ),
                            ),
                        ],
                        onChanged: (value) {
                          if (value != null) {
                            setState(() => _fields[i].type = value);
                          }
                        },
                      ),
                    ),
                    const SizedBox(width: MotoSpacing.sm),
                    FilterChip(
                      label: const Text('Wajib'),
                      selected: _fields[i].required,
                      onSelected: (value) =>
                          setState(() => _fields[i].required = value),
                    ),
                  ],
                ),
                if (_fields[i].type == DocumentFieldType.select) ...[
                  const SizedBox(height: MotoSpacing.sm),
                  TextField(
                    controller: _fields[i].options,
                    decoration: const InputDecoration(
                      labelText: 'Pilihan (pisahkan koma)',
                    ),
                  ),
                ],
              ],
            ),
          ),
        if (_error != null) ...[
          const SizedBox(height: MotoSpacing.sm),
          ErrorBox(message: _error!),
        ],
        const SizedBox(height: MotoSpacing.lg),
        PillButton(
          label: 'Simpan Tipe',
          loading: _saving,
          onPressed: _save,
        ),
      ],
    );
  }
}
