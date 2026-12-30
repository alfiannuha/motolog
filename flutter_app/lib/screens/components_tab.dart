import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../api.dart';
import '../app/app_providers.dart';
import '../components.dart';
import '../core/database/app_database.dart';
import '../core/sync/sync_conflicts_provider.dart';
import '../logic/health.dart';
import '../logic/format.dart';
import '../main.dart';
import '../models.dart';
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
  const PartCard({
    super.key,
    required this.part,
    required this.onLog,
    this.syncConflict = false,
    this.syncPending = false,
  });

  final PartStatus part;
  final VoidCallback onLog;
  final bool syncConflict;
  final bool syncPending;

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
                      if (syncPending || syncConflict) ...[
                        const SizedBox(height: 4),
                        SyncStatusBadge(conflict: syncConflict),
                      ],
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

class ComponentsTab extends ConsumerStatefulWidget {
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
  ConsumerState<ComponentsTab> createState() => _ComponentsTabState();
}

class _ComponentsTabState extends ConsumerState<ComponentsTab> {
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
    final queue = ref.watch(syncQueueProvider).value ?? const <SyncQueueRow>[];
    final queueStatus = {for (final row in queue) row.entityId: row.status};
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
          SpecsCard(vehicleId: widget.vehicleId),
          const SizedBox(height: MotoSpacing.md),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () =>
                  context.push('/vehicle/${widget.vehicleId}/components'),
              icon: const Icon(Icons.build_circle_outlined, size: 18),
              label: const Text('Komponen & sparepart'),
            ),
          ),
          const SizedBox(height: MotoSpacing.sm),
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
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: widget.parts.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: MotoSpacing.md,
                crossAxisSpacing: MotoSpacing.md,
                childAspectRatio: 0.88,
              ),
              itemBuilder: (context, index) {
                final part = widget.parts[index];
                final queued = queueStatus[part.ruleId];
                final conflict = queued == 'conflict';
                return EntranceItem(
                  index: index,
                  child: _ComponentGridTile(
                    part: part,
                    syncConflict: conflict,
                    syncPending:
                        conflict || queued != null || part.rule.syncStatus != 'synced',
                    onLog: () => _openLog(ruleId: part.ruleId),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}

class LogServiceForm extends ConsumerStatefulWidget {
  const LogServiceForm({
    super.key,
    required this.vehicleId,
    required this.odometer,
    required this.parts,
    required this.initialRuleId,
    required this.onSaved,
    this.initial,
  });

  final String vehicleId;
  final int odometer;
  final List<PartStatus> parts;
  final String? initialRuleId;
  final VoidCallback onSaved;
  final MaintenanceLog? initial;

  @override
  ConsumerState<LogServiceForm> createState() => _LogServiceFormState();
}

class _ExtraItem {
  _ExtraItem({String name = '', String cost = '', this.ruleId})
    : name = TextEditingController(text: name),
      cost = TextEditingController(text: cost);
  final TextEditingController name;
  final TextEditingController cost;
  String type = 'service_fee';
  final String? ruleId;
}

class _ComponentGridTile extends StatelessWidget {
  const _ComponentGridTile({
    required this.part,
    required this.syncConflict,
    required this.syncPending,
    required this.onLog,
  });

  final PartStatus part;
  final bool syncConflict;
  final bool syncPending;
  final VoidCallback onLog;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final configured = part.status != 'unconfigured';
    final color = statusColor(context, part.status);
    final progress = (part.percentageRemaining / 100).clamp(0.0, 1.0);
    return OverduePulse(
      active: part.status == 'critical',
      child: MotoCard(
        onTap: onLog,
        child: Padding(
          padding: const EdgeInsets.all(MotoSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  if (syncPending || syncConflict)
                    SyncStatusBadge(conflict: syncConflict)
                  else
                    Icon(_iconForPart(part.partName), size: 18, color: tokens.textSecondary),
                  const Spacer(),
                  Icon(Icons.info_outline_rounded, size: 18, color: tokens.textMuted),
                ],
              ),
              const SizedBox(height: MotoSpacing.sm),
              Text(
                part.partName,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: MotoType.cardTitle.copyWith(color: tokens.textPrimary),
              ),
              const Spacer(),
              Center(
                child: Icon(_iconForPart(part.partName), size: 44, color: configured ? tokens.textSecondary : tokens.textMuted),
              ),
              const Spacer(),
              if (configured) ...[
                _AnimatedBar(value: progress, color: color),
                const SizedBox(height: MotoSpacing.sm),
                Text(
                  _remaining(part),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: MotoType.captionStyle.copyWith(color: color, fontWeight: FontWeight.w700),
                ),
              ] else
                Text('Ketuk untuk atur', style: MotoType.captionStyle.copyWith(color: tokens.textMuted)),
            ],
          ),
        ),
      ),
    );
  }

  static String _remaining(PartStatus part) {
    if (part.remainingKm != null) {
      final km = part.remainingKm!;
      if (km <= 0) return 'Overdue · lewat ${Format.km(km.abs())}';
      return 'Sisa ${Format.km(km)}';
    }
    if (part.remainingDays != null) {
      final d = part.remainingDays!;
      if (d <= 0) return 'Overdue · lewat ${d.abs()} hari';
      return 'Sisa $d hari';
    }
    return statusLabel(part.status);
  }

  static IconData _iconForPart(String name) {
    final n = name.toLowerCase();
    if (n.contains('oli mesin')) return Icons.oil_barrel_outlined;
    if (n.contains('oli') || n.contains('gardam')) return Icons.opacity_rounded;
    if (n.contains('rem')) return Icons.disc_full_outlined;
    if (n.contains('ban')) return Icons.tire_repair_outlined;
    if (n.contains('filter')) return Icons.air_rounded;
    if (n.contains('busi')) return Icons.bolt_rounded;
    if (n.contains('aki') || n.contains('bater')) return Icons.battery_charging_full_rounded;
    if (n.contains('rantai') || n.contains('gear')) return Icons.link_rounded;
    if (n.contains('v-belt') || n.contains('belt') || n.contains('vanbelt')) return Icons.sync_alt_rounded;
    if (n.contains('coolant') || n.contains('radiator')) return Icons.ac_unit_rounded;
    if (n.contains('kampas')) return Icons.radio_button_checked_rounded;
    return Icons.build_circle_outlined;
  }
}

class _AnimatedBar extends StatelessWidget {
  const _AnimatedBar({required this.value, required this.color});
  final double value;
  final Color color;
  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final duration = context.motionDuration(const Duration(milliseconds: 500));
    return SizedBox(
      height: 6,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(MotoDims.pillRadius),
        child: Stack(
          children: [
            Container(color: tokens.surfaceAlt),
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: value),
              duration: duration,
              curve: Curves.easeOutCubic,
              builder: (context, v, _) => FractionallySizedBox(
                widthFactor: v,
                child: Container(color: color),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LogServiceFormState extends ConsumerState<LogServiceForm> {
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
    final initial = widget.initial;
    _odometer = TextEditingController(
      text: (initial?.odometer ?? widget.odometer).toString(),
    );
    if (widget.initialRuleId != null) {
      _selectedRules.add(widget.initialRuleId!);
      _partCosts[widget.initialRuleId!] = TextEditingController();
    }
    for (final part in widget.parts) {
      _partCosts.putIfAbsent(part.ruleId, TextEditingController.new);
    }
    if (initial != null) {
      final partIds = {for (final part in widget.parts) part.ruleId};
      _workshop.text = initial.workshopName ?? '';
      _notes.text = initial.notes ?? '';
      _date = initial.serviceDate;
      for (final item in initial.items) {
        final cost = item.cost % 1 == 0
            ? item.cost.toInt().toString()
            : item.cost.toString();
        final ruleId = item.ruleId;
        if (ruleId != null && partIds.contains(ruleId)) {
          _selectedRules.add(ruleId);
          _partCosts[ruleId]!.text = cost;
        } else {
          final extra = _ExtraItem(
            name: item.itemName,
            cost: cost,
            ruleId: ruleId,
          )..type = item.itemType;
          _extras.add(extra);
        }
      }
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
        'ruleId': item.ruleId ?? '',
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
      final repository = ref.read(maintenanceRepositoryProvider);
      final initial = widget.initial;
      if (initial == null) {
        await repository.create(
          vehicleId: widget.vehicleId,
          serviceDate: _date,
          odometer: _odometer.text,
          workshopName: _workshop.text,
          notes: _notes.text,
          items: items,
          confirmSpike: confirmSpike,
        );
      } else {
        await repository.update(
          log: initial,
          serviceDate: _date,
          odometer: _odometer.text,
          workshopName: _workshop.text,
          notes: _notes.text,
          items: items,
          confirmSpike: confirmSpike,
        );
      }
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

class ManageRulesSheet extends ConsumerStatefulWidget {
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
  ConsumerState<ManageRulesSheet> createState() => _ManageRulesSheetState();
}

class _ManageRulesSheetState extends ConsumerState<ManageRulesSheet> {
  late List<PartStatus> _parts = widget.parts;

  Future<void> _reload() async {
    final vehicles = ref.read(vehicleRepositoryProvider);
    var parts = await vehicles.cachedParts(widget.vehicleId);
    try {
      parts = await vehicles.refreshDetail(widget.vehicleId);
    } on ApiException catch (error) {
      final cached = await vehicles.cachedParts(widget.vehicleId);
      parts = cached;
      if (mounted && cached.isEmpty) showSnack(context, error.message);
    }
    if (!mounted) return;
    setState(() => _parts = sortByUrgency(parts));
    await widget.onChanged();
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
                    await ref
                        .read(maintenanceRepositoryProvider)
                        .createRule(
                          vehicleId: widget.vehicleId,
                          partName: name.text,
                          intervalKm: km.text,
                          intervalMonths: months.text,
                        );
                  } else {
                    await ref
                        .read(maintenanceRepositoryProvider)
                        .updateRule(
                          ruleId: part.ruleId,
                          vehicleId: widget.vehicleId,
                          partName: name.text,
                          intervalKm: km.text,
                          intervalMonths: months.text,
                        );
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
    final queue = ref.watch(syncQueueProvider).value ?? const <SyncQueueRow>[];
    final queueStatus = {for (final row in queue) row.entityId: row.status};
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
                subtitle: Builder(
                  builder: (context) {
                    final queued = queueStatus[part.ruleId];
                    final conflict = queued == 'conflict';
                    final pending =
                        conflict ||
                        queued != null ||
                        part.rule.syncStatus != 'synced';
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${part.rule.intervalKm == null ? '-' : Format.km(part.rule.intervalKm!)}'
                          ' / ${part.rule.intervalMonths ?? '-'} bulan',
                        ),
                        if (pending) ...[
                          const SizedBox(height: 2),
                          SyncStatusBadge(conflict: conflict),
                        ],
                      ],
                    );
                  },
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
                          await ref
                              .read(maintenanceRepositoryProvider)
                              .deleteRule(
                                ruleId: part.ruleId,
                                vehicleId: widget.vehicleId,
                              );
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

class SpecsCard extends ConsumerStatefulWidget {
  const SpecsCard({super.key, required this.vehicleId});

  final String vehicleId;

  @override
  ConsumerState<SpecsCard> createState() => _SpecsCardState();
}

class _SpecsCardState extends ConsumerState<SpecsCard> {
  VehicleSpec? _spec;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final repo = ref.read(vehicleRepositoryProvider);
    try {
      final cached = await repo.cachedSpec(widget.vehicleId);
      if (mounted) {
        setState(() {
          _spec = cached;
          _loading = false;
        });
      }
      final fresh = await repo.refreshSpec(widget.vehicleId);
      if (mounted) {
        setState(() {
          _spec = fresh;
          _loading = false;
        });
      }
    } on ApiException catch (error) {
      if (error.unauthorized && mounted) {
        pushLocked(context);
      } else if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  Future<void> _edit() async {
    final spec = _spec ?? const VehicleSpec();
    final controllers = <String, TextEditingController>{
      'engineOilSpec': TextEditingController(text: spec.engineOilSpec ?? ''),
      'transmissionOilSpec': TextEditingController(
        text: spec.transmissionOilSpec ?? '',
      ),
      'sparkPlugCode': TextEditingController(text: spec.sparkPlugCode ?? ''),
      'frontTireSize': TextEditingController(text: spec.frontTireSize ?? ''),
      'rearTireSize': TextEditingController(text: spec.rearTireSize ?? ''),
      'batteryType': TextEditingController(text: spec.batteryType ?? ''),
      'coolantCapacity': TextEditingController(
        text: spec.coolantCapacity ?? '',
      ),
      'notes': TextEditingController(text: spec.notes ?? ''),
    };
    String? error;
    var busy = false;
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setDialogState) => AlertDialog(
          title: const Text('Spesifikasi kendaraan'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final entry in const [
                  ('engineOilSpec', 'Oli mesin'),
                  ('transmissionOilSpec', 'Oli transmisi (ml)'),
                  ('sparkPlugCode', 'Kode busi'),
                  ('frontTireSize', 'Ban depan'),
                  ('rearTireSize', 'Ban belakang'),
                  ('batteryType', 'Tipe aki'),
                  ('coolantCapacity', 'Coolant'),
                  ('notes', 'Catatan'),
                ]) ...[
                  const SizedBox(height: 4),
                  TextField(
                    controller: controllers[entry.$1],
                    maxLines: entry.$1 == 'notes' ? 3 : 1,
                    decoration: InputDecoration(labelText: entry.$2),
                  ),
                ],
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
                        final saved = await ref
                            .read(vehicleRepositoryProvider)
                            .updateSpec(
                              vehicleId: widget.vehicleId,
                              spec: VehicleSpec(
                                engineOilSpec:
                                    controllers['engineOilSpec']!.text,
                                transmissionOilSpec:
                                    controllers['transmissionOilSpec']!.text,
                                sparkPlugCode:
                                    controllers['sparkPlugCode']!.text,
                                frontTireSize:
                                    controllers['frontTireSize']!.text,
                                rearTireSize: controllers['rearTireSize']!.text,
                                batteryType: controllers['batteryType']!.text,
                                coolantCapacity:
                                    controllers['coolantCapacity']!.text,
                                notes: controllers['notes']!.text,
                              ),
                            );
                        if (mounted) setState(() => _spec = saved);
                        if (dialogContext.mounted) {
                          Navigator.pop(dialogContext);
                        }
                        if (mounted) showSnack(context, 'Spesifikasi disimpan');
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
    for (final controller in controllers.values) {
      controller.dispose();
    }
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final queue = ref.watch(syncQueueProvider).value ?? const <SyncQueueRow>[];
    String? queueStatus;
    for (final row in queue) {
      if (row.entityId == widget.vehicleId) queueStatus = row.status;
    }
    final spec = _spec;
    final rows = spec == null
        ? const <(String, String)>[]
        : [
            if (spec.engineOilSpec != null) ('Oli mesin', spec.engineOilSpec!),
            if (spec.transmissionOilSpec != null)
              ('Oli transmisi', spec.transmissionOilSpec!),
            if (spec.sparkPlugCode != null) ('Busi', spec.sparkPlugCode!),
            if (spec.frontTireSize != null) ('Ban depan', spec.frontTireSize!),
            if (spec.rearTireSize != null) ('Ban belakang', spec.rearTireSize!),
            if (spec.batteryType != null) ('Aki', spec.batteryType!),
            if (spec.coolantCapacity != null)
              ('Coolant', spec.coolantCapacity!),
            if (spec.notes != null) ('Catatan', spec.notes!),
          ];
    return MotoCard(
      child: Padding(
        padding: const EdgeInsets.all(MotoSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Spesifikasi',
                        style: MotoType.cardTitle.copyWith(
                          color: tokens.textPrimary,
                          fontSize: MotoType.title,
                        ),
                      ),
                      if (queueStatus != null) ...[
                        const SizedBox(height: 2),
                        SyncStatusBadge(conflict: queueStatus == 'conflict'),
                      ],
                    ],
                  ),
                ),
                TextButton(
                  onPressed: _loading ? null : _edit,
                  child: const Text('Atur'),
                ),
              ],
            ),
            if (_loading)
              const SkeletonBox(height: 18, radius: 8)
            else if (rows.isEmpty)
              Text(
                'Belum ada spesifikasi. Atur oli, busi, ban, dan aki kendaraan.',
                style: MotoType.captionStyle.copyWith(
                  color: tokens.textSecondary,
                ),
              )
            else
              for (final row in rows)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 96,
                        child: Text(
                          row.$1,
                          style: MotoType.captionStyle.copyWith(
                            color: tokens.textSecondary,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          row.$2,
                          style: MotoType.bodyStyle.copyWith(
                            color: tokens.textPrimary,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
          ],
        ),
      ),
    );
  }
}
