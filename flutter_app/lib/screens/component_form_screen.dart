import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../app/app_providers.dart';
import '../features/garage/application/vehicles_provider.dart';
import '../components.dart';
import '../features/components/domain/component_models.dart';
import '../features/components/presentation/component_ui.dart';
import '../models.dart';
import '../ui.dart';

class ComponentFormScreen extends ConsumerStatefulWidget {
  const ComponentFormScreen({
    super.key,
    required this.vehicleId,
    this.componentId,
  });

  final String vehicleId;
  final String? componentId;

  @override
  ConsumerState<ComponentFormScreen> createState() =>
      _ComponentFormScreenState();
}

class _ComponentFormScreenState extends ConsumerState<ComponentFormScreen> {
  final _name = TextEditingController();
  final _category = TextEditingController();
  final _brand = TextEditingController();
  final _model = TextEditingController();
  final _partNumber = TextEditingController();
  final _installationOdometer = TextEditingController();
  final _intervalKm = TextEditingController();
  final _intervalMonths = TextEditingController();
  final _purchasePrice = TextEditingController();
  final _supplier = TextEditingController();
  final _notes = TextEditingController();

  String _iconKey = 'part';
  String _condition = 'good';
  String? _installationDate;
  VehicleComponent? _existing;
  bool _loading = true;
  bool _saving = false;
  String? _error;

  bool get _isEdit => widget.componentId != null;

  @override
  void initState() {
    super.initState();
    if (_isEdit) {
      _load();
    } else {
      _loading = false;
    }
  }

  Future<void> _load() async {
    try {
      final component = await ref
          .read(componentRepositoryProvider)
          .componentById(widget.componentId!);
      if (!mounted) return;
      if (component != null) {
        _existing = component;
        _name.text = component.name;
        _category.text = component.category;
        _brand.text = component.brand ?? '';
        _model.text = component.model ?? '';
        _partNumber.text = component.partNumber ?? '';
        _installationDate = component.installationDate;
        _installationOdometer.text = component.installationOdometer?.toString() ?? '';
        _intervalKm.text = component.replacementIntervalKm?.toString() ?? '';
        _intervalMonths.text = component.replacementIntervalMonths?.toString() ?? '';
        _purchasePrice.text = component.purchasePrice?.toString() ?? '';
        _supplier.text = component.supplier ?? '';
        _notes.text = component.notes ?? '';
        _iconKey = component.iconKey;
        _condition = component.condition;
      }
      setState(() => _loading = false);
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = 'Gagal memuat komponen.';
      });
    }
  }

  @override
  void dispose() {
    for (final controller in [
      _name,
      _category,
      _brand,
      _model,
      _partNumber,
      _installationOdometer,
      _intervalKm,
      _intervalMonths,
      _purchasePrice,
      _supplier,
      _notes,
    ]) {
      controller.dispose();
    }
    super.dispose();
  }

  int? _parseInt(String raw, String label, {bool allowZero = false}) {
    final text = raw.trim();
    if (text.isEmpty) return null;
    final value = int.tryParse(text);
    if (value == null || value < 0 || (!allowZero && value == 0)) {
      throw ArgumentError('$label harus berupa angka yang valid');
    }
    return value;
  }

  double? _parseMoney(String raw, String label) {
    final text = raw.trim();
    if (text.isEmpty) return null;
    final normalized = text.replaceAll('.', '').replaceAll(',', '.');
    final value = double.tryParse(normalized);
    if (value == null || value < 0) {
      throw ArgumentError('$label tidak valid');
    }
    return value;
  }

  Future<void> _save() async {
    if (_name.text.trim().isEmpty) {
      setState(() => _error = 'Nama komponen wajib diisi.');
      return;
    }
    try {
      final odometer = _parseInt(
        _installationOdometer.text,
        'Odometer pemasangan',
        allowZero: true,
      );
      final intervalKm = _parseInt(_intervalKm.text, 'Interval kilometer');
      final intervalMonths = _parseInt(_intervalMonths.text, 'Interval bulan');
      final price = _parseMoney(_purchasePrice.text, 'Harga pembelian');
      setState(() {
        _saving = true;
        _error = null;
      });
      final repo = ref.read(componentRepositoryProvider);
      if (_isEdit && _existing != null) {
        await repo.updateComponent(
          _existing!.copyWith(
            name: _name.text.trim(),
            category: _category.text.trim(),
            iconKey: _iconKey,
            brand: _brand.text.trim(),
            clearBrand: _brand.text.trim().isEmpty,
            model: _model.text.trim(),
            clearModel: _model.text.trim().isEmpty,
            partNumber: _partNumber.text.trim(),
            clearPartNumber: _partNumber.text.trim().isEmpty,
            installationDate: _installationDate,
            clearInstallationDate: _installationDate == null,
            installationOdometer: odometer,
            clearInstallationOdometer: odometer == null,
            condition: _condition,
            replacementIntervalKm: intervalKm,
            clearReplacementIntervalKm: intervalKm == null,
            replacementIntervalMonths: intervalMonths,
            clearReplacementIntervalMonths: intervalMonths == null,
            purchasePrice: price,
            clearPurchasePrice: price == null,
            supplier: _supplier.text.trim(),
            clearSupplier: _supplier.text.trim().isEmpty,
            notes: _notes.text.trim(),
            clearNotes: _notes.text.trim().isEmpty,
          ),
        );
      } else {
        final vehicles =
            ref.read(vehiclesProvider).vehicles ?? const <Vehicle>[];
        final vehicle = vehicles
            .where((item) => item.id == widget.vehicleId)
            .firstOrNull;
        if (vehicle == null) throw ArgumentError('Kendaraan tidak ditemukan');
        final created = await repo.createCustomComponent(
          vehicleId: widget.vehicleId,
          name: _name.text.trim(),
          category: _category.text.trim().isEmpty
              ? 'Lainnya'
              : _category.text.trim(),
          iconKey: _iconKey,
          vehicleType: vehicle.vehicleType,
          transmissionType: vehicle.vehicleType == 'car'
              ? null
              : (vehicle.transmissionType ?? 'matic'),
          brand: _brand.text.trim(),
          model: _model.text.trim(),
          partNumber: _partNumber.text.trim(),
          replacementIntervalKm: intervalKm,
          replacementIntervalMonths: intervalMonths,
          purchasePrice: price,
          supplier: _supplier.text.trim(),
          notes: _notes.text.trim(),
        );
        if (_installationDate != null || odometer != null) {
          await repo.updateComponent(
            created.copyWith(
              installationDate: _installationDate,
              installationOdometer: odometer,
              condition: _condition,
            ),
          );
        }
      }
      if (!mounted) return;
      showSnack(
        context,
        _isEdit ? 'Komponen diperbarui' : 'Komponen custom ditambahkan',
      );
      if (context.canPop()) {
        context.pop();
      } else {
        context.go('/vehicle/${widget.vehicleId}/components');
      }
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _saving = false;
        _error = error is ArgumentError
            ? '${error.message}'
            : 'Gagal menyimpan komponen.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEdit ? 'Ubah Komponen' : 'Komponen Custom'),
        actions: [
          if (!_loading)
            TextButton(
              onPressed: _saving ? null : _save,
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
                TextField(
                  controller: _name,
                  decoration: const InputDecoration(
                    labelText: 'Nama komponen',
                  ),
                  textCapitalization: TextCapitalization.sentences,
                ),
                const SizedBox(height: MotoSpacing.md),
                TextField(
                  controller: _category,
                  decoration: const InputDecoration(
                    labelText: 'Kategori',
                    hintText: 'Contoh: Pelumas, Filter, Transmisi',
                  ),
                ),
                const SizedBox(height: MotoSpacing.md),
                Text(
                  'Ikon',
                  style: MotoType.captionStyle.copyWith(
                    color: tokens.textSecondary,
                  ),
                ),
                const SizedBox(height: MotoSpacing.sm),
                Wrap(
                  spacing: MotoSpacing.sm,
                  runSpacing: MotoSpacing.sm,
                  children: [
                    for (final key in componentIconKeys)
                      ChoiceChip(
                        label: Icon(componentIconFor(key), size: 18),
                        selected: _iconKey == key,
                        onSelected: (_) => setState(() => _iconKey = key),
                      ),
                  ],
                ),
                const SizedBox(height: MotoSpacing.md),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _brand,
                        decoration: const InputDecoration(labelText: 'Merek'),
                      ),
                    ),
                    const SizedBox(width: MotoSpacing.md),
                    Expanded(
                      child: TextField(
                        controller: _model,
                        decoration: const InputDecoration(labelText: 'Model'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: MotoSpacing.md),
                TextField(
                  controller: _partNumber,
                  decoration: const InputDecoration(labelText: 'Part number'),
                ),
                const SizedBox(height: MotoSpacing.md),
                InkWell(
                  onTap: () async {
                    final picked = await pickDateString(
                      context,
                      initial: _installationDate,
                    );
                    if (picked != null) {
                      setState(() => _installationDate = picked);
                    }
                  },
                  borderRadius: BorderRadius.circular(MotoDims.controlRadius),
                  child: InputDecorator(
                    decoration: InputDecoration(
                      labelText: 'Tanggal pemasangan',
                      suffixIcon: _installationDate == null
                          ? const Icon(
                              Icons.calendar_today_outlined,
                              size: 18,
                            )
                          : IconButton(
                              tooltip: 'Hapus tanggal',
                              onPressed: () =>
                                  setState(() => _installationDate = null),
                              icon: const Icon(Icons.close_rounded, size: 18),
                            ),
                    ),
                    child: Text(
                      _installationDate ?? 'Pilih tanggal',
                      style: MotoType.bodyStyle.copyWith(
                        color: _installationDate == null
                            ? tokens.textMuted
                            : tokens.textPrimary,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: MotoSpacing.md),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _installationOdometer,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Odometer pemasangan (km)',
                        ),
                      ),
                    ),
                    const SizedBox(width: MotoSpacing.md),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        initialValue: _condition,
                        decoration: const InputDecoration(labelText: 'Kondisi'),
                        items: const [
                          DropdownMenuItem(value: 'good', child: Text('Baik')),
                          DropdownMenuItem(value: 'fair', child: Text('Cukup')),
                          DropdownMenuItem(
                            value: 'poor',
                            child: Text('Perlu diganti'),
                          ),
                        ],
                        onChanged: (value) =>
                            setState(() => _condition = value ?? 'good'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: MotoSpacing.lg),
                Text(
                  'Jadwal penggantian',
                  style: MotoType.sectionHeading.copyWith(
                    color: tokens.textPrimary,
                  ),
                ),
                const SizedBox(height: MotoSpacing.sm),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _intervalKm,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Interval (km)',
                        ),
                      ),
                    ),
                    const SizedBox(width: MotoSpacing.md),
                    Expanded(
                      child: TextField(
                        controller: _intervalMonths,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Interval (bulan)',
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: MotoSpacing.sm),
                Text(
                  'Jika keduanya diisi, pengingat aktif saat salah satu ambang tercapai lebih dulu.',
                  style: MotoType.captionStyle.copyWith(
                    color: tokens.textSecondary,
                  ),
                ),
                const SizedBox(height: MotoSpacing.md),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _purchasePrice,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Harga pembelian (Rp)',
                        ),
                      ),
                    ),
                    const SizedBox(width: MotoSpacing.md),
                    Expanded(
                      child: TextField(
                        controller: _supplier,
                        decoration: const InputDecoration(
                          labelText: 'Supplier / bengkel',
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: MotoSpacing.md),
                TextField(
                  controller: _notes,
                  maxLines: 3,
                  decoration: const InputDecoration(labelText: 'Catatan'),
                ),
                if (_error != null) ...[
                  const SizedBox(height: MotoSpacing.md),
                  ErrorBox(message: _error!),
                ],
                const SizedBox(height: MotoSpacing.lg),
                PillButton(
                  label: _isEdit ? 'Simpan Perubahan' : 'Simpan Komponen',
                  loading: _saving,
                  onPressed: _save,
                ),
              ],
            ),
    );
  }
}
