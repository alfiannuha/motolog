import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../app/app_providers.dart';
import '../features/garage/application/vehicles_provider.dart';
import '../components.dart';
import '../features/components/application/component_providers.dart';
import '../features/components/domain/component_due.dart';
import '../features/components/domain/component_models.dart';
import '../features/components/presentation/component_ui.dart';
import '../features/documents/domain/month_calendar.dart';
import '../models.dart';
import '../ui.dart';

class ComponentDetailScreen extends ConsumerWidget {
  const ComponentDetailScreen({
    super.key,
    required this.vehicleId,
    required this.componentId,
  });

  final String vehicleId;
  final String componentId;

  Future<void> _logReplacement(
    BuildContext context,
    WidgetRef ref,
    VehicleComponent component,
    int? currentOdometer,
  ) async {
    await showFormDialog(
      context: context,
      title: 'Catat Penggantian',
      builder: (_) => _ReplacementSheet(
        component: component,
        currentOdometer: currentOdometer,
      ),
    );
  }

  Future<void> _delete(
    BuildContext context,
    WidgetRef ref,
    VehicleComponent component,
  ) async {
    final ok = await confirmAction(
      context,
      title: 'Hapus komponen?',
      message:
          '${component.name} dan riwayat penggantiannya akan dihapus dari kendaraan ini.',
      confirmLabel: 'Hapus',
    );
    if (!ok) return;
    await ref.read(componentRepositoryProvider).deleteComponent(component.id);
    if (context.mounted) context.pop();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tokens = context.tokens;
    final componentAsync = ref.watch(vehicleComponentProvider(componentId));
    final historyAsync = ref.watch(replacementHistoryProvider(componentId));
    final vehicles = ref.watch(vehiclesProvider).vehicles ?? const <Vehicle>[];
    final vehicle = vehicles.where((item) => item.id == vehicleId).firstOrNull;
    final component = componentAsync.value;
    if (componentAsync.isLoading && component == null) {
      return const Scaffold(body: ListSkeleton(count: 4));
    }
    if (component == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Komponen')),
        body: const Center(child: Text('Komponen tidak ditemukan.')),
      );
    }
    final odometerValue = vehicle?.displayOdometer.round() ?? 0;
    final currentOdometer = odometerValue > 0 ? odometerValue : null;
    final due = computeComponentDue(
      component,
      currentOdometer: currentOdometer,
      now: DateTime.now(),
    );
    final dueColor = componentDueColor(context, due.status);
    final conditionColor = componentConditionColor(context, component.condition);
    final history =
        historyAsync.value ?? const <ComponentReplacementHistoryEntry>[];

    return Scaffold(
      appBar: AppBar(
        title: Text(component.name),
        actions: [
          IconButton(
            tooltip: 'Ubah komponen',
            onPressed: () => context.push(
              '/vehicle/$vehicleId/components/$componentId/edit',
            ),
            icon: const Icon(Icons.edit_outlined),
          ),
          IconButton(
            tooltip: 'Hapus komponen',
            onPressed: () => _delete(context, ref, component),
            icon: const Icon(Icons.delete_outline_rounded),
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
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: tokens.surfaceAlt,
                          borderRadius: BorderRadius.circular(
                            MotoDims.controlRadius,
                          ),
                        ),
                        child: Icon(
                          componentIconFor(component.iconKey),
                          color: tokens.textPrimary,
                        ),
                      ),
                      const SizedBox(width: MotoSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              component.name,
                              style: MotoType.sectionHeading.copyWith(
                                color: tokens.textPrimary,
                              ),
                            ),
                            Text(
                              [
                                component.category,
                                if (vehicle != null) vehicle.name,
                              ].join(' · '),
                              style: MotoType.captionStyle.copyWith(
                                color: tokens.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: MotoSpacing.lg),
                  Row(
                    children: [
                      Icon(
                        componentDueIcon(due.status),
                        size: 18,
                        color: dueColor,
                      ),
                      const SizedBox(width: MotoSpacing.sm),
                      Text(
                        componentDueLabel(due.status),
                        style: MotoType.cardTitle.copyWith(
                          color: dueColor,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const Spacer(),
                      Row(
                        children: [
                          Icon(
                            componentConditionIcon(component.condition),
                            size: 15,
                            color: conditionColor,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'Kondisi: ${componentConditionLabel(component.condition)}',
                            style: MotoType.captionStyle.copyWith(
                              color: conditionColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: MotoSpacing.sm),
                  Text(
                    componentDueSummary(due),
                    style: MotoType.bodyStyle.copyWith(color: tokens.textPrimary),
                  ),
                  if (due.status == 'missingOdometer') ...[
                    const SizedBox(height: MotoSpacing.sm),
                    Text(
                      'Odometer kendaraan belum tersedia, jadi pengingat berbasis '
                      'kilometer tidak dihitung. Perbarui odometer kendaraan atau '
                      'isi odometer pemasangan.',
                      style: MotoType.captionStyle.copyWith(
                        color: tokens.statusInfo,
                      ),
                    ),
                  ],
                  if (due.nextDate != null || due.nextOdometer != null) ...[
                    const SizedBox(height: MotoSpacing.md),
                    Wrap(
                      spacing: MotoSpacing.lg,
                      runSpacing: MotoSpacing.xs,
                      children: [
                        if (due.nextDate != null)
                          Text(
                            'Ganti berikutnya: ${due.nextDate}',
                            style: MotoType.captionStyle.copyWith(
                              color: tokens.textSecondary,
                            ),
                          ),
                        if (due.nextOdometer != null)
                          Text(
                            'Atau di ${due.nextOdometer} km',
                            style: MotoType.captionStyle.copyWith(
                              color: tokens.textSecondary,
                            ),
                          ),
                        if (due.nextDate == null &&
                            component.replacementIntervalMonths != null &&
                            component.installationDate == null)
                          Text(
                            'Tanggal pemasangan belum diisi',
                            style: MotoType.captionStyle.copyWith(
                              color: tokens.textSecondary,
                            ),
                          ),
                        if (due.nextOdometer == null &&
                            component.replacementIntervalKm != null &&
                            component.installationOdometer == null &&
                            currentOdometer != null)
                          Text(
                            'Odometer pemasangan belum diisi',
                            style: MotoType.captionStyle.copyWith(
                              color: tokens.textSecondary,
                            ),
                          ),
                      ],
                    ),
                  ],
                  const SizedBox(height: MotoSpacing.lg),
                  Row(
                    children: [
                      Expanded(
                        child: PillButton(
                          label: 'Catat Penggantian',
                          icon: Icons.build_circle_outlined,
                          onPressed: () => _logReplacement(
                            context,
                            ref,
                            component,
                            currentOdometer,
                          ),
                        ),
                      ),
                      const SizedBox(width: MotoSpacing.sm),
                      Expanded(
                        child: PillButton(
                          label: 'Ubah',
                          outlined: true,
                          icon: Icons.edit_outlined,
                          onPressed: () => context.push(
                            '/vehicle/$vehicleId/components/$componentId/edit',
                          ),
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
                    'Detail komponen',
                    style: MotoType.sectionHeading.copyWith(
                      color: tokens.textPrimary,
                    ),
                  ),
                  const SizedBox(height: MotoSpacing.md),
                  _Row(label: 'Merek', value: component.brand ?? '-'),
                  _Row(label: 'Model', value: component.model ?? '-'),
                  _Row(label: 'Part number', value: component.partNumber ?? '-'),
                  _Row(
                    label: 'Tanggal pemasangan',
                    value: component.installationDate ?? '-',
                  ),
                  _Row(
                    label: 'Odometer pemasangan',
                    value: component.installationOdometer == null
                        ? '-'
                        : '${component.installationOdometer} km',
                  ),
                  _Row(
                    label: 'Kondisi',
                    value: componentConditionLabel(component.condition),
                  ),
                  _Row(
                    label: 'Interval penggantian',
                    value: componentIntervalLabel(component),
                  ),
                  _Row(
                    label: 'Ganti berikutnya (km)',
                    value: due.nextOdometer == null
                        ? '-'
                        : '${due.nextOdometer} km',
                  ),
                  _Row(
                    label: 'Ganti berikutnya (tanggal)',
                    value: due.nextDate ?? '-',
                  ),
                  _Row(
                    label: 'Harga pembelian',
                    value: formatRupiah(component.purchasePrice),
                  ),
                  _Row(label: 'Supplier / bengkel', value: component.supplier ?? '-'),
                  if ((component.notes ?? '').isNotEmpty)
                    _Row(label: 'Catatan', value: component.notes!),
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
                    'Riwayat penggantian',
                    style: MotoType.sectionHeading.copyWith(
                      color: tokens.textPrimary,
                    ),
                  ),
                  const SizedBox(height: MotoSpacing.md),
                  if (history.isEmpty)
                    Text(
                      'Belum ada riwayat penggantian.',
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
                                  entry.previousComponent,
                                  style: MotoType.cardTitle.copyWith(
                                    color: tokens.textPrimary,
                                  ),
                                ),
                                Text(
                                  [
                                    entry.replacementDate,
                                    if (entry.odometerAtReplacement != null)
                                      '${entry.odometerAtReplacement} km',
                                    if (entry.cost != null)
                                      formatRupiah(entry.cost),
                                  ].join(' · '),
                                  style: MotoType.captionStyle.copyWith(
                                    color: tokens.textSecondary,
                                  ),
                                ),
                                if ((entry.brand ?? '').isNotEmpty ||
                                    (entry.model ?? '').isNotEmpty ||
                                    (entry.partNumber ?? '').isNotEmpty)
                                  Text(
                                    [
                                      entry.brand ?? '',
                                      entry.model ?? '',
                                      if ((entry.partNumber ?? '').isNotEmpty)
                                        '(${entry.partNumber})',
                                    ].where((v) => v.isNotEmpty).join(' '),
                                    style: MotoType.captionStyle.copyWith(
                                      color: tokens.textSecondary,
                                    ),
                                  ),
                                if ((entry.supplier ?? '').isNotEmpty)
                                  Text(
                                    'Supplier: ${entry.supplier}',
                                    style: MotoType.captionStyle.copyWith(
                                      color: tokens.textSecondary,
                                    ),
                                  ),
                                if ((entry.notes ?? '').isNotEmpty)
                                  Text(
                                    entry.notes!,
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

class _Row extends StatelessWidget {
  const _Row({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 148,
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
        ],
      ),
    );
  }
}

class _ReplacementSheet extends ConsumerStatefulWidget {
  const _ReplacementSheet({
    required this.component,
    required this.currentOdometer,
  });

  final VehicleComponent component;
  final int? currentOdometer;

  @override
  ConsumerState<_ReplacementSheet> createState() => _ReplacementSheetState();
}

class _ReplacementSheetState extends ConsumerState<_ReplacementSheet> {
  String _date = formatDateOnly(dateOnly(DateTime.now()));
  late final TextEditingController _odometer = TextEditingController(
    text: widget.currentOdometer?.toString() ?? '',
  );
  final _cost = TextEditingController();
  final _brand = TextEditingController();
  final _model = TextEditingController();
  final _partNumber = TextEditingController();
  final _supplier = TextEditingController();
  final _notes = TextEditingController();
  bool _saving = false;
  String? _error;

  @override
  void dispose() {
    _odometer.dispose();
    _cost.dispose();
    _brand.dispose();
    _model.dispose();
    _partNumber.dispose();
    _supplier.dispose();
    _notes.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    int? odometer;
    double? cost;
    try {
      if (_odometer.text.trim().isNotEmpty) {
        odometer = int.tryParse(_odometer.text.trim());
        if (odometer == null || odometer < 0) {
          throw ArgumentError('Odometer tidak valid');
        }
      }
      if (_cost.text.trim().isNotEmpty) {
        final normalized = _cost.text
            .trim()
            .replaceAll('.', '')
            .replaceAll(',', '.');
        cost = double.tryParse(normalized);
        if (cost == null || cost < 0) {
          throw ArgumentError('Biaya tidak valid');
        }
      }
    } catch (error) {
      setState(() {
        _error = error is ArgumentError ? '${error.message}' : 'Input tidak valid';
      });
      return;
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await ref
          .read(componentRepositoryProvider)
          .logReplacement(
            componentId: widget.component.id,
            replacementDate: _date,
            odometer: odometer,
            cost: cost,
            brand: _brand.text.trim(),
            model: _model.text.trim(),
            partNumber: _partNumber.text.trim(),
            supplier: _supplier.text.trim(),
            notes: _notes.text.trim(),
          );
      if (!mounted) return;
      Navigator.of(context).pop();
      showSnack(context, 'Penggantian dicatat');
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _saving = false;
        _error = 'Gagal mencatat penggantian.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        OutlinedButton.icon(
          onPressed: () async {
            final picked = await pickDateString(context, initial: _date);
            if (picked != null) setState(() => _date = picked);
          },
          icon: const Icon(Icons.event_rounded, size: 18),
          label: Text('Tanggal penggantian: $_date'),
        ),
        const SizedBox(height: MotoSpacing.md),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _odometer,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Odometer (km)'),
              ),
            ),
            const SizedBox(width: MotoSpacing.md),
            Expanded(
              child: TextField(
                controller: _cost,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Biaya (Rp)'),
              ),
            ),
          ],
        ),
        const SizedBox(height: MotoSpacing.md),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _brand,
                decoration: const InputDecoration(
                  labelText: 'Merek baru (opsional)',
                ),
              ),
            ),
            const SizedBox(width: MotoSpacing.md),
            Expanded(
              child: TextField(
                controller: _model,
                decoration: const InputDecoration(
                  labelText: 'Model baru (opsional)',
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: MotoSpacing.md),
        TextField(
          controller: _partNumber,
          decoration: const InputDecoration(labelText: 'Part number baru'),
        ),
        const SizedBox(height: MotoSpacing.md),
        TextField(
          controller: _supplier,
          decoration: const InputDecoration(labelText: 'Supplier / bengkel'),
        ),
        const SizedBox(height: MotoSpacing.md),
        TextField(
          controller: _notes,
          decoration: const InputDecoration(labelText: 'Catatan'),
        ),
        if (_error != null) ...[
          const SizedBox(height: MotoSpacing.sm),
          ErrorBox(message: _error!),
        ],
        const SizedBox(height: MotoSpacing.lg),
        PillButton(
          label: 'Simpan Penggantian',
          loading: _saving,
          onPressed: _save,
        ),
      ],
    );
  }
}
