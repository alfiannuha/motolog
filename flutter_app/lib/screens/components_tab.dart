import 'package:flutter/material.dart';

import '../api.dart';
import '../components.dart';
import '../logic/health.dart';
import '../logic/format.dart';
import '../ui.dart';

const symptomCategories = {
  'engine': 'Mesin',
  'cvt_transmission': 'CVT / Transmisi',
  'braking': 'Pengereman',
  'electrical': 'Kelistrikan',
  'handling': 'Kaki-kaki / Handling',
  'other': 'Lainnya',
};

class PartCard extends StatelessWidget {
  const PartCard({super.key, required this.part, required this.onLog});

  final PartStatus part;
  final VoidCallback onLog;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final color = statusColor(context, part.status);
    String? remainingText;
    if (part.status != 'unconfigured') {
      final pieces = <String>[];
      if (part.remainingKm != null) {
        pieces.add(
          part.remainingKm! <= 0
              ? 'lewat ${Format.km(part.remainingKm!.abs())}'
              : 'sisa ${Format.km(part.remainingKm!)}',
        );
      }
      if (part.remainingDays != null) {
        pieces.add(
          part.remainingDays! <= 0
              ? 'lewat ${part.remainingDays!.abs()} hari'
              : 'sisa ${part.remainingDays} hari',
        );
      }
      remainingText = pieces.join(' · ');
    }
    final interval = <String>[
      if (part.rule.intervalKm != null) Format.km(part.rule.intervalKm!),
      if (part.rule.intervalMonths != null) '${part.rule.intervalMonths} bulan',
    ].join(' / ');

    return MotoCard(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          MotoSpacing.lg,
          MotoSpacing.lg,
          MotoSpacing.lg,
          MotoSpacing.sm,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        part.partName,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: MotoType.cardTitle.copyWith(
                          color: tokens.textPrimary,
                          fontSize: MotoType.title,
                        ),
                      ),
                      if (vehiclesIntervalLabel(interval).isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Text(
                            'Interval $interval',
                            style: MotoType.captionStyle.copyWith(
                              fontSize: 12,
                              color: tokens.textSecondary,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(width: MotoSpacing.sm),
                StatusBadge(status: part.status),
              ],
            ),
            if (remainingText != null) ...[
              const SizedBox(height: MotoSpacing.sm),
              Text(
                remainingText,
                style: MotoType.captionStyle.copyWith(
                  color: color,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: MotoSpacing.sm),
              ClipRRect(
                borderRadius: BorderRadius.circular(MotoDims.pillRadius),
                child: LinearProgressIndicator(
                  value: part.percentageRemaining / 100,
                  minHeight: 6,
                  backgroundColor: tokens.surfaceAlt,
                  color: color,
                ),
              ),
            ],
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: onLog,
                icon: const Icon(Icons.build_outlined, size: 16),
                label: const Text('Catat penggantian'),
                style: TextButton.styleFrom(
                  foregroundColor: tokens.accent,
                  minimumSize: const Size(MotoDims.minTouch, 44),
                  padding: const EdgeInsets.symmetric(
                    horizontal: MotoSpacing.sm,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static String vehiclesIntervalLabel(String interval) =>
      interval.contains('null') ? '' : interval;
}

class ComponentsTab extends StatefulWidget {
  const ComponentsTab({
    super.key,
    required this.vehicleId,
    required this.vehicleName,
    required this.odometer,
    required this.estimatedOdometer,
    required this.parts,
    required this.onRefresh,
  });

  final String vehicleId;
  final String vehicleName;
  final int odometer;
  final double? estimatedOdometer;
  final List<PartStatus> parts;
  final Future<void> Function() onRefresh;

  @override
  State<ComponentsTab> createState() => _ComponentsTabState();
}

class _ComponentsTabState extends State<ComponentsTab> {
  Future<void> _openLog({String? ruleId}) async {
    await showFormDialog(
      context: context,
      title: 'Catat Servis',
      builder: (_) => LogServiceForm(
        vehicleId: widget.vehicleId,
        odometer: (widget.estimatedOdometer ?? widget.odometer).round(),
        parts: widget.parts,
        initialRuleId: ruleId,
        onSaved: () {
          if (mounted) Navigator.of(context).pop();
          widget.onRefresh();
        },
      ),
    );
  }

  Future<void> _openRules() async {
    await showFormDialog(
      context: context,
      title: 'Kelola komponen',
      builder: (_) => ManageRulesSheet(
        vehicleId: widget.vehicleId,
        parts: widget.parts,
        onChanged: widget.onRefresh,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return RefreshIndicator(
      onRefresh: widget.onRefresh,
      child: ListView(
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
                  Text(
                    'Odometer',
                    style: MotoType.captionStyle.copyWith(
                      color: tokens.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(
                      Format.km(widget.estimatedOdometer ?? widget.odometer),
                      style: MotoType.statStyle.copyWith(
                        color: tokens.textPrimary,
                        fontSize: 40,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ),
                  if (widget.estimatedOdometer != null &&
                      widget.estimatedOdometer!.round() != widget.odometer)
                    Padding(
                      padding: const EdgeInsets.only(top: MotoSpacing.xs),
                      child: Text(
                        'Perkiraan dari trip. Speedometer terakhir ${Format.km(widget.odometer)}.',
                        style: MotoType.captionStyle.copyWith(
                          fontSize: 12,
                          color: tokens.textSecondary,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: MotoSpacing.md),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: () => _openLog(),
                  icon: const Icon(Icons.add_rounded, size: 18),
                  label: const Text('Catat Servis'),
                ),
              ),
              const SizedBox(width: MotoSpacing.sm),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _openRules,
                  icon: const Icon(Icons.tune_rounded, size: 18),
                  label: const Text('Kelola'),
                ),
              ),
            ],
          ),
          const SizedBox(height: MotoSpacing.md),
          if (widget.parts.isEmpty)
            EmptyState(
              icon: Icons.build_circle_outlined,
              title: 'Belum ada komponen',
              message:
                  'Tambahkan komponen seperti oli, ban, atau rantai untuk memantau jadwal servis.',
              actionLabel: 'Kelola komponen',
              onAction: _openRules,
            )
          else
            for (final part in widget.parts) ...[
              PartCard(
                part: part,
                onLog: () => _openLog(ruleId: part.ruleId),
              ),
              const SizedBox(height: MotoSpacing.md),
            ],
        ],
      ),
    );
  }
}

class LogServiceForm extends StatefulWidget {
  const LogServiceForm({
    super.key,
    required this.vehicleId,
    required this.odometer,
    required this.parts,
    required this.initialRuleId,
    required this.onSaved,
  });

  final String vehicleId;
  final int odometer;
  final List<PartStatus> parts;
  final String? initialRuleId;
  final VoidCallback onSaved;

  @override
  State<LogServiceForm> createState() => _LogServiceFormState();
}

class _ExtraItem {
  _ExtraItem() : name = TextEditingController(), cost = TextEditingController();
  final TextEditingController name;
  final TextEditingController cost;
  String type = 'service_fee';
}

class _LogServiceFormState extends State<LogServiceForm> {
  late final TextEditingController _odometer;
  final _workshop = TextEditingController();
  final _notes = TextEditingController();
  final _partCosts = <String, TextEditingController>{};
  final _selectedRules = <String>{};
  final _extras = <_ExtraItem>[];
  String _date = Format.today();
  String? _error;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _odometer = TextEditingController(text: widget.odometer.toString());
    if (widget.initialRuleId != null) {
      _selectedRules.add(widget.initialRuleId!);
      _partCosts[widget.initialRuleId!] = TextEditingController();
    }
    for (final part in widget.parts) {
      _partCosts.putIfAbsent(part.ruleId, TextEditingController.new);
    }
  }

  @override
  void dispose() {
    _odometer.dispose();
    _workshop.dispose();
    _notes.dispose();
    for (final controller in _partCosts.values) {
      controller.dispose();
    }
    for (final item in _extras) {
      item.name.dispose();
      item.cost.dispose();
    }
    super.dispose();
  }

  num _parseCost(TextEditingController controller) {
    final text = controller.text
        .trim()
        .replaceAll('.', '')
        .replaceAll(',', '.');
    return num.tryParse(text) ?? 0;
  }

  num get _total {
    var sum = 0.0;
    for (final ruleId in _selectedRules) {
      sum += _parseCost(_partCosts[ruleId]!).toDouble();
    }
    for (final item in _extras) {
      sum += _parseCost(item.cost).toDouble();
    }
    return sum;
  }

  Future<void> _submit({bool confirmSpike = false}) async {
    if (_busy) return;
    final items = <Map<String, dynamic>>[];
    for (final part in widget.parts) {
      if (!_selectedRules.contains(part.ruleId)) continue;
      items.add({
        'itemName': part.partName,
        'itemType': 'part',
        'cost': _parseCost(_partCosts[part.ruleId]!).toString(),
        'ruleId': part.ruleId,
      });
    }
    for (final item in _extras) {
      if (item.name.text.trim().isEmpty) continue;
      items.add({
        'itemName': item.name.text.trim(),
        'itemType': item.type,
        'cost': _parseCost(item.cost).toString(),
        'ruleId': '',
      });
    }
    if (items.isEmpty) {
      setState(() => _error = 'Tambahkan minimal satu item pekerjaan.');
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await api.call('maintenance.create', {
        'vehicleId': widget.vehicleId,
        'serviceDate': _date,
        'odometer': _odometer.text.trim(),
        'workshopName': _workshop.text.trim(),
        'totalCost': _total.toString(),
        'notes': _notes.text.trim(),
        'items': items,
        'confirmSpike': confirmSpike,
      });
      if (!mounted) return;
      widget.onSaved();
    } on ApiException catch (error) {
      if (!mounted) return;
      if (error.requiresConfirmation && !confirmSpike) {
        setState(() => _busy = false);
        final confirmed = await confirmAction(
          context,
          title: 'Konfirmasi odometer',
          message: error.message,
          confirmLabel: 'Tetap simpan',
        );
        if (confirmed) await _submit(confirmSpike: true);
        return;
      }
      setState(() {
        _busy = false;
        _error = error.message;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text('Komponen', style: TextStyle(fontWeight: FontWeight.w700)),
        const SizedBox(height: 6),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            for (final part in widget.parts)
              FilterChip(
                label: Text(part.partName),
                selected: _selectedRules.contains(part.ruleId),
                onSelected: (selected) => setState(() {
                  if (selected) {
                    _selectedRules.add(part.ruleId);
                    _partCosts[part.ruleId]!.clear();
                  } else {
                    _selectedRules.remove(part.ruleId);
                  }
                }),
              ),
          ],
        ),
        for (final part in widget.parts.where(
          (item) => _selectedRules.contains(item.ruleId),
        )) ...[
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: Text(
                  part.partName,
                  style: const TextStyle(fontSize: 13),
                ),
              ),
              SizedBox(
                width: 120,
                child: TextField(
                  controller: _partCosts[part.ruleId],
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Biaya',
                    prefixText: 'Rp ',
                  ),
                  onChanged: (_) => setState(() {}),
                ),
              ),
            ],
          ),
        ],
        const SizedBox(height: 12),
        Row(
          children: [
            const Expanded(
              child: Text(
                'Jasa / item lain',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
            TextButton.icon(
              onPressed: () => setState(() => _extras.add(_ExtraItem())),
              icon: const Icon(Icons.add, size: 16),
              label: const Text('Tambah'),
              style: TextButton.styleFrom(visualDensity: VisualDensity.compact),
            ),
          ],
        ),
        for (final item in _extras) ...[
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(
                flex: 3,
                child: TextField(
                  controller: item.name,
                  decoration: const InputDecoration(labelText: 'Nama item'),
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                flex: 2,
                child: DropdownButtonFormField<String>(
                  initialValue: item.type,
                  decoration: const InputDecoration(labelText: 'Jenis'),
                  items: const [
                    DropdownMenuItem(value: 'service_fee', child: Text('Jasa')),
                    DropdownMenuItem(value: 'part', child: Text('Part')),
                  ],
                  onChanged: (value) =>
                      setState(() => item.type = value ?? item.type),
                ),
              ),
              const SizedBox(width: 6),
              SizedBox(
                width: 92,
                child: TextField(
                  controller: item.cost,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Biaya'),
                  onChanged: (_) => setState(() {}),
                ),
              ),
              IconButton(
                onPressed: () => setState(() => _extras.remove(item)),
                icon: const Icon(Icons.delete_outline),
              ),
            ],
          ),
        ],
        const SizedBox(height: 12),
        TextField(
          controller: _odometer,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: 'Odometer (km)'),
        ),
        const SizedBox(height: MotoSpacing.md),
        InkWell(
          borderRadius: BorderRadius.circular(MotoDims.controlRadius),
          onTap: () async {
            final picked = await pickDateString(context, initial: _date);
            if (picked != null) setState(() => _date = picked);
          },
          child: InputDecorator(
            decoration: const InputDecoration(labelText: 'Tanggal'),
            child: Text(_date),
          ),
        ),
        const SizedBox(height: MotoSpacing.md),
        TextField(
          controller: _workshop,
          decoration: const InputDecoration(
            labelText: 'Nama bengkel (opsional)',
          ),
        ),
        const SizedBox(height: MotoSpacing.md),
        TextField(
          controller: _notes,
          maxLines: 2,
          decoration: const InputDecoration(labelText: 'Catatan (opsional)'),
        ),
        const SizedBox(height: MotoSpacing.md),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Total'),
            Text(
              Format.rupiah(_total),
              style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
            ),
          ],
        ),
        if (_error != null) ...[
          const SizedBox(height: MotoSpacing.md),
          ErrorBox(message: _error!),
        ],
        const SizedBox(height: MotoSpacing.lg),
        PillButton(
          label: 'Simpan servis',
          loading: _busy,
          onPressed: () => _submit(),
        ),
      ],
    );
  }
}

class ManageRulesSheet extends StatefulWidget {
  const ManageRulesSheet({
    super.key,
    required this.vehicleId,
    required this.parts,
    required this.onChanged,
  });

  final String vehicleId;
  final List<PartStatus> parts;
  final Future<void> Function() onChanged;

  @override
  State<ManageRulesSheet> createState() => _ManageRulesSheetState();
}

class _ManageRulesSheetState extends State<ManageRulesSheet> {
  late List<PartStatus> _parts = widget.parts;

  Future<void> _reload() async {
    try {
      final data = await api.call('vehicles.detail', {
        'vehicleId': widget.vehicleId,
      });
      final parts =
          ((data as Map<String, dynamic>)['parts'] as List? ?? const [])
              .whereType<Map<String, dynamic>>()
              .map(PartStatus.fromJson)
              .toList();
      if (!mounted) return;
      setState(() => _parts = sortByUrgency(parts));
      await widget.onChanged();
    } on ApiException catch (error) {
      if (mounted) showSnack(context, error.message);
    }
  }

  Future<void> _edit({PartStatus? part}) async {
    final name = TextEditingController(text: part?.partName ?? '');
    final km = TextEditingController(
      text: part?.rule.intervalKm?.toString() ?? '',
    );
    final months = TextEditingController(
      text: part?.rule.intervalMonths?.toString() ?? '',
    );
    String? error;
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setDialogState) => AlertDialog(
          title: Text(part == null ? 'Tambah komponen' : 'Edit komponen'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: name,
                decoration: const InputDecoration(labelText: 'Nama komponen'),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: km,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Interval km',
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: months,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Interval bulan',
                      ),
                    ),
                  ),
                ],
              ),
              if (error != null) ...[
                const SizedBox(height: 8),
                ErrorBox(message: error!),
              ],
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Batal'),
            ),
            FilledButton(
              onPressed: () async {
                setDialogState(() => error = null);
                try {
                  if (part == null) {
                    await api.call('rules.create', {
                      'vehicleId': widget.vehicleId,
                      'partName': name.text.trim(),
                      'intervalKm': km.text.trim(),
                      'intervalMonths': months.text.trim(),
                    });
                  } else {
                    await api.call('rules.update', {
                      'ruleId': part.ruleId,
                      'vehicleId': widget.vehicleId,
                      'partName': name.text.trim(),
                      'intervalKm': km.text.trim(),
                      'intervalMonths': months.text.trim(),
                    });
                  }
                  if (dialogContext.mounted) Navigator.pop(dialogContext);
                  await _reload();
                } on ApiException catch (errorCaught) {
                  setDialogState(() => error = errorCaught.message);
                }
              },
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
    name.dispose();
    km.dispose();
    months.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (_parts.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: MotoSpacing.xl),
            child: Text(
              'Belum ada komponen. Tambahkan komponen pertama untuk memantau jadwal servis.',
              textAlign: TextAlign.center,
              style: MotoType.bodyStyle.copyWith(color: tokens.textSecondary),
            ),
          ),
        for (final part in _parts)
          Padding(
            padding: const EdgeInsets.only(bottom: MotoSpacing.sm),
            child: MotoCard(
              child: ListTile(
                title: Text(part.partName),
                subtitle: Text(
                  '${part.rule.intervalKm == null ? '-' : Format.km(part.rule.intervalKm!)}'
                  ' / ${part.rule.intervalMonths ?? '-'} bulan',
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      tooltip: 'Edit ${part.partName}',
                      onPressed: () => _edit(part: part),
                      icon: const Icon(Icons.edit_outlined),
                    ),
                    IconButton(
                      tooltip: 'Hapus ${part.partName}',
                      onPressed: () async {
                        final ok = await confirmAction(
                          context,
                          title: 'Hapus komponen',
                          message: 'Hapus ${part.partName} dari daftar?',
                          confirmLabel: 'Hapus',
                        );
                        if (!ok || !mounted) return;
                        try {
                          await api.call('rules.delete', {
                            'ruleId': part.ruleId,
                            'vehicleId': widget.vehicleId,
                          });
                          await _reload();
                        } on ApiException catch (error) {
                          if (context.mounted) {
                            showSnack(context, error.message);
                          }
                        }
                      },
                      icon: const Icon(Icons.delete_outline),
                    ),
                  ],
                ),
              ),
            ),
          ),
        const SizedBox(height: MotoSpacing.xs),
        OutlinedButton.icon(
          onPressed: () => _edit(),
          icon: const Icon(Icons.add_rounded, size: 18),
          label: const Text('Tambah komponen'),
        ),
      ],
    );
  }
}
