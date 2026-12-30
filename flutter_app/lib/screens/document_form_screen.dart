import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../app/app_providers.dart';
import '../features/garage/application/vehicles_provider.dart';
import '../components.dart';
import '../features/documents/application/document_providers.dart';
import '../features/documents/domain/document_models.dart';
import '../features/documents/domain/month_calendar.dart';
import '../features/documents/presentation/document_ui.dart';
import '../models.dart';
import '../ui.dart';

class DocumentFormScreen extends ConsumerStatefulWidget {
  const DocumentFormScreen({
    super.key,
    this.documentId,
    this.initialVehicleId,
  });

  final String? documentId;
  final String? initialVehicleId;

  @override
  ConsumerState<DocumentFormScreen> createState() => _DocumentFormScreenState();
}

class _DocumentFormScreenState extends ConsumerState<DocumentFormScreen> {
  final _name = TextEditingController();
  final _number = TextEditingController();
  final _notes = TextEditingController();
  final _additionalDays = TextEditingController(text: '7, 1');
  final _leadMonths = TextEditingController(text: '3');
  final _repeatMonths = TextEditingController(text: '1');

  String? _vehicleId;
  String? _typeId;
  String? _issueDate;
  String? _validFrom;
  String? _expirationDate;
  String? _nextOverride;
  bool _reminderEnabled = true;
  bool _afterExpiration = false;
  String _reminderTime = '09:00';
  bool _isActive = true;
  final Map<String, TextEditingController> _customControllers = {};
  DocumentRecord? _existing;
  bool _loading = true;
  bool _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _vehicleId = widget.initialVehicleId;
    _load();
  }

  Future<void> _load() async {
    try {
      final repo = ref.read(documentRepositoryProvider);
      await repo.ensureSeeded();
      DocumentRecord? existing;
      if (widget.documentId != null) {
        existing = await repo.documentById(widget.documentId!);
      }
      if (!mounted) return;
      if (existing != null) {
        _existing = existing;
        _name.text = existing.name;
        _number.text = existing.documentNumber ?? '';
        _notes.text = existing.notes ?? '';
        _vehicleId = existing.vehicleId;
        _typeId = existing.typeId;
        _issueDate = existing.issueDate;
        _validFrom = existing.validFrom;
        _expirationDate = existing.expirationDate;
        _nextOverride = existing.nextReminderOverride;
        _reminderEnabled = existing.reminderEnabled;
        _afterExpiration = existing.afterExpirationDays.isNotEmpty;
        _reminderTime = existing.reminderTime;
        _isActive = existing.isActive;
        _leadMonths.text = '${existing.reminderLeadMonths}';
        _repeatMonths.text = '${existing.reminderRepeatMonths}';
        _additionalDays.text = existing.additionalReminderDays.join(', ');
        for (final entry in existing.customFields.entries) {
          _customControllers[entry.key] = TextEditingController(
            text: entry.value,
          );
        }
      }
      setState(() => _loading = false);
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = 'Gagal memuat dokumen.';
      });
    }
  }

  @override
  void dispose() {
    _name.dispose();
    _number.dispose();
    _notes.dispose();
    _additionalDays.dispose();
    _leadMonths.dispose();
    _repeatMonths.dispose();
    for (final controller in _customControllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  List<int> _parseDays(String raw) {
    final values = <int>{};
    for (final piece in raw.split(RegExp(r'[^0-9]+'))) {
      final parsed = int.tryParse(piece);
      if (parsed != null && parsed > 0) values.add(parsed);
    }
    return values.toList()..sort();
  }

  int? _parsePositive(String raw) {
    final value = int.tryParse(raw.trim());
    return value == null || value < 0 ? null : value;
  }

  Future<void> _save(DocumentType? type) async {
    final vehicles = ref.read(vehiclesProvider).vehicles ?? const <Vehicle>[];
    if (_vehicleId == null ||
        !vehicles.any((vehicle) => vehicle.id == _vehicleId)) {
      setState(() => _error = 'Pilih kendaraan terlebih dahulu.');
      return;
    }
    if (_name.text.trim().isEmpty) {
      setState(() => _error = 'Nama dokumen wajib diisi.');
      return;
    }
    if (type != null) {
      for (final field in type.fields) {
        if (field.required &&
            (_customControllers[field.key]?.text.trim().isEmpty ?? true)) {
          setState(() => _error = '${field.label} wajib diisi.');
          return;
        }
      }
    }
    final lead = _parsePositive(_leadMonths.text) ?? 0;
    final repeat = _parsePositive(_repeatMonths.text) ?? 0;
    final customFields = <String, String>{};
    if (type != null) {
      for (final field in type.fields) {
        final value = _customControllers[field.key]?.text.trim() ?? '';
        if (value.isNotEmpty) customFields[field.key] = value;
      }
    }
    final base = _existing ?? const DocumentRecord(id: '', vehicleId: '', name: '');
    final record = base.copyWith(
      vehicleId: _vehicleId!,
      typeId: _typeId,
      clearTypeId: _typeId == null,
      name: _name.text.trim(),
      documentNumber: _number.text.trim(),
      clearDocumentNumber: _number.text.trim().isEmpty,
      issueDate: _issueDate,
      clearIssueDate: _issueDate == null,
      validFrom: _validFrom,
      clearValidFrom: _validFrom == null,
      expirationDate: _expirationDate,
      clearExpirationDate: _expirationDate == null,
      reminderEnabled: _reminderEnabled,
      reminderLeadMonths: lead,
      reminderRepeatMonths: repeat,
      additionalReminderDays: _parseDays(_additionalDays.text),
      afterExpirationDays: _afterExpiration ? const [1, 7, 30] : const [],
      reminderTime: _reminderTime,
      nextReminderOverride: _nextOverride,
      clearNextReminderOverride: _nextOverride == null,
      notes: _notes.text.trim(),
      clearNotes: _notes.text.trim().isEmpty,
      customFields: customFields,
      isActive: _isActive,
    );
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      final repo = ref.read(documentRepositoryProvider);
      if (widget.documentId == null) {
        await repo.createDocument(record);
      } else {
        await repo.updateDocument(record);
      }
      if (!mounted) return;
      showSnack(
        context,
        widget.documentId == null
            ? 'Dokumen ditambahkan'
            : 'Dokumen diperbarui',
      );
      if (context.canPop()) {
        context.pop();
      } else {
        context.go('/documents');
      }
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _saving = false;
        _error = error is ArgumentError ? '${error.message}' : 'Gagal menyimpan dokumen.';
      });
    }
  }

  Future<void> _pickDate(
    String? initial,
    ValueChanged<String?> onPicked,
  ) async {
    final picked = await pickDateString(context, initial: initial);
    if (picked != null) onPicked(picked);
  }

  Future<void> _pickTime() async {
    final parsed = parseReminderTime(_reminderTime);
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: parsed.hour, minute: parsed.minute),
    );
    if (picked != null) {
      setState(() {
        final hour = picked.hour.toString().padLeft(2, '0');
        final minute = picked.minute.toString().padLeft(2, '0');
        _reminderTime = '$hour:$minute';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final vehicles = ref.watch(vehiclesProvider).vehicles ?? const <Vehicle>[];
    final typesAsync = ref.watch(documentTypesProvider);
    final types = typesAsync.value ?? const <DocumentType>[];
    final selectedType = types.where((type) => type.id == _typeId).firstOrNull;
    final tokens = context.tokens;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.documentId == null ? 'Tambah Dokumen' : 'Ubah Dokumen'),
        actions: [
          if (!_loading)
            TextButton(
              onPressed: _saving ? null : () => _save(selectedType),
              child: const Text('Simpan'),
            ),
        ],
      ),
      body: _loading
          ? const ListSkeleton(count: 3)
          : ListView(
              padding: const EdgeInsets.fromLTRB(
                MotoSpacing.screen,
                MotoSpacing.md,
                MotoSpacing.screen,
                96,
              ),
              children: [
                if (types.isEmpty)
                  const ErrorBox(message: 'Tipe dokumen belum tersedia.')
                else ...[
                  DropdownButtonFormField<String>(
                    initialValue: _typeId,
                    decoration: const InputDecoration(labelText: 'Tipe dokumen'),
                    items: [
                      for (final type in types)
                        DropdownMenuItem(
                          value: type.id,
                          child: Row(
                            children: [
                              Icon(
                                documentIconFor(type.iconKey),
                                size: 18,
                                color: tokens.textSecondary,
                              ),
                              const SizedBox(width: MotoSpacing.sm),
                              Text(type.name),
                            ],
                          ),
                        ),
                    ],
                    onChanged: (value) {
                      final type = types.where((t) => t.id == value).firstOrNull;
                      setState(() {
                        _typeId = value;
                        if (type != null && widget.documentId == null) {
                          _leadMonths.text = '${type.defaultLeadMonths}';
                          _repeatMonths.text = '${type.defaultRepeatMonths}';
                          if (!type.allowsExpiration && _expirationDate != null) {
                            _expirationDate = null;
                          }
                          if (_name.text.trim().isEmpty) {
                            _name.text = type.name;
                          }
                        }
                      });
                    },
                  ),
                  const SizedBox(height: MotoSpacing.md),
                  DropdownButtonFormField<String>(
                    initialValue: vehicles.any((v) => v.id == _vehicleId)
                        ? _vehicleId
                        : null,
                    decoration: const InputDecoration(labelText: 'Kendaraan'),
                    items: [
                      for (final vehicle in vehicles)
                        DropdownMenuItem(
                          value: vehicle.id,
                          child: Text(vehicle.name),
                        ),
                    ],
                    onChanged: (value) => setState(() => _vehicleId = value),
                  ),
                  const SizedBox(height: MotoSpacing.md),
                  TextField(
                    controller: _name,
                    decoration: const InputDecoration(labelText: 'Nama dokumen'),
                    textCapitalization: TextCapitalization.sentences,
                  ),
                  const SizedBox(height: MotoSpacing.md),
                  TextField(
                    controller: _number,
                    decoration: const InputDecoration(
                      labelText: 'Nomor dokumen (opsional)',
                    ),
                  ),
                  const SizedBox(height: MotoSpacing.md),
                  if (selectedType != null)
                    for (final field in selectedType.fields) ...[
                      _buildCustomField(field),
                      const SizedBox(height: MotoSpacing.md),
                    ],
                  _DateField(
                    label: 'Tanggal terbit',
                    value: _issueDate,
                    onTap: () => _pickDate(
                      _issueDate,
                      (value) => setState(() => _issueDate = value),
                    ),
                    onClear: _issueDate == null
                        ? null
                        : () => setState(() => _issueDate = null),
                  ),
                  const SizedBox(height: MotoSpacing.md),
                  _DateField(
                    label: 'Berlaku mulai',
                    value: _validFrom,
                    onTap: () => _pickDate(
                      _validFrom,
                      (value) => setState(() => _validFrom = value),
                    ),
                    onClear: _validFrom == null
                        ? null
                        : () => setState(() => _validFrom = null),
                  ),
                  const SizedBox(height: MotoSpacing.md),
                  _DateField(
                    label: 'Berlaku sampai (kedaluwarsa)',
                    value: _expirationDate,
                    onTap: () => _pickDate(
                      _expirationDate,
                      (value) => setState(() => _expirationDate = value),
                    ),
                    onClear: _expirationDate == null
                        ? null
                        : () => setState(() => _expirationDate = null),
                  ),
                  const SizedBox(height: MotoSpacing.lg),
                  Text(
                    'Pengingat',
                    style: MotoType.sectionHeading.copyWith(
                      color: tokens.textPrimary,
                    ),
                  ),
                  const SizedBox(height: MotoSpacing.sm),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Aktifkan pengingat'),
                    value: _reminderEnabled,
                    onChanged: (value) =>
                        setState(() => _reminderEnabled = value),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _leadMonths,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Mulai ingatkan (bulan sebelum)',
                          ),
                        ),
                      ),
                      const SizedBox(width: MotoSpacing.md),
                      Expanded(
                        child: TextField(
                          controller: _repeatMonths,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Ulangi tiap (bulan)',
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: MotoSpacing.md),
                  TextField(
                    controller: _additionalDays,
                    decoration: const InputDecoration(
                      labelText: 'Pengingat tambahan (hari sebelum)',
                      helperText: 'Pisahkan dengan koma, contoh: 7, 1',
                    ),
                  ),
                  const SizedBox(height: MotoSpacing.md),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Pengingat setelah kedaluwarsa'),
                    subtitle: const Text('H+1, H+7, dan H+30'),
                    value: _afterExpiration,
                    onChanged: (value) =>
                        setState(() => _afterExpiration = value),
                  ),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.access_time_rounded),
                    title: const Text('Waktu notifikasi'),
                    subtitle: Text(reminderTimeLabel(_reminderTime)),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: _pickTime,
                  ),
                  _DateField(
                    label: 'Pengingat berikutnya (override manual)',
                    value: _nextOverride,
                    onTap: () => _pickDate(
                      _nextOverride,
                      (value) => setState(() => _nextOverride = value),
                    ),
                    onClear: _nextOverride == null
                        ? null
                        : () => setState(() => _nextOverride = null),
                  ),
                  const SizedBox(height: MotoSpacing.md),
                  TextField(
                    controller: _notes,
                    maxLines: 3,
                    decoration: const InputDecoration(labelText: 'Catatan'),
                  ),
                  const SizedBox(height: MotoSpacing.sm),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Dokumen aktif'),
                    value: _isActive,
                    onChanged: (value) => setState(() => _isActive = value),
                  ),
                  if (_error != null) ...[
                    const SizedBox(height: MotoSpacing.sm),
                    ErrorBox(message: _error!),
                  ],
                  const SizedBox(height: MotoSpacing.lg),
                  PillButton(
                    label: 'Simpan Dokumen',
                    loading: _saving,
                    onPressed: () => _save(selectedType),
                  ),
                ],
              ],
            ),
    );
  }

  Widget _buildCustomField(DocumentFieldDef field) {
    final controller = _customControllers.putIfAbsent(
      field.key,
      TextEditingController.new,
    );
    if (field.type == DocumentFieldType.select &&
        field.options.isNotEmpty) {
      final current = field.options.contains(controller.text)
          ? controller.text
          : null;
      return DropdownButtonFormField<String>(
        initialValue: current,
        decoration: InputDecoration(labelText: field.label),
        items: [
          for (final option in field.options)
            DropdownMenuItem(value: option, child: Text(option)),
        ],
        onChanged: (value) => controller.text = value ?? '',
      );
    }
    final label = field.required ? '${field.label} *' : field.label;
    if (field.type == DocumentFieldType.date) {
      return _DateField(
        label: label,
        value: controller.text.trim().isEmpty ? null : controller.text.trim(),
        onTap: () async {
          final picked = await pickDateString(
            context,
            initial: controller.text.trim().isEmpty
                ? null
                : controller.text.trim(),
          );
          if (picked != null) {
            setState(() => controller.text = picked);
          }
        },
        onClear: controller.text.isEmpty
            ? null
            : () => setState(() => controller.text = ''),
      );
    }
    return TextField(
      controller: controller,
      keyboardType: field.type == DocumentFieldType.number
          ? TextInputType.number
          : TextInputType.text,
      maxLines: field.type == DocumentFieldType.multiline ? 3 : 1,
      decoration: InputDecoration(labelText: label, hintText: field.hint),
    );
  }
}

class _DateField extends StatelessWidget {
  const _DateField({
    required this.label,
    required this.value,
    required this.onTap,
    this.onClear,
  });

  final String label;
  final String? value;
  final VoidCallback onTap;
  final VoidCallback? onClear;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(MotoDims.controlRadius),
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          suffixIcon: onClear == null
              ? const Icon(Icons.calendar_today_outlined, size: 18)
              : IconButton(
                  tooltip: 'Hapus tanggal',
                  onPressed: onClear,
                  icon: const Icon(Icons.close_rounded, size: 18),
                ),
        ),
        child: Text(
          value ?? 'Pilih tanggal',
          style: MotoType.bodyStyle.copyWith(
            color: value == null ? tokens.textMuted : tokens.textPrimary,
          ),
        ),
      ),
    );
  }
}
