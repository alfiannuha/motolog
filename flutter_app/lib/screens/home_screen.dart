import 'package:flutter/material.dart';

import '../api.dart';
import '../components.dart';
import '../logic/format.dart';
import '../logic/health.dart';
import '../main.dart';
import '../models.dart';
import '../ui.dart';
import 'components_tab.dart';
import 'fuel_tab.dart';
import 'sos_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.vehicles,
    required this.vehiclesError,
    required this.activeVehicleId,
    required this.onSelectVehicle,
    required this.onOpenTab,
    required this.onReloadVehicles,
  });

  final List<Vehicle>? vehicles;
  final String? vehiclesError;
  final String? activeVehicleId;
  final ValueChanged<String> onSelectVehicle;
  final ValueChanged<int> onOpenTab;
  final Future<void> Function() onReloadVehicles;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<PartStatus>? _parts;
  List<MaintenanceLog>? _history;
  List<FuelLog>? _fuel;
  ExpenseSummary? _summary;
  String? _error;
  String? _loadedFor;

  Vehicle? get _vehicle {
    final list = widget.vehicles;
    if (list == null || list.isEmpty) return null;
    return list.firstWhere(
      (vehicle) => vehicle.id == widget.activeVehicleId,
      orElse: () => list.first,
    );
  }

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(covariant HomeScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    final vehicle = _vehicle;
    if (vehicle == null) return;
    if (vehicle.id != _loadedFor) _load();
  }

  Future<void> _load() async {
    final vehicle = _vehicle;
    if (vehicle == null) return;
    _loadedFor = vehicle.id;
    if (mounted) setState(() => _error = null);
    try {
      final results = await Future.wait([
        api.call('vehicles.detail', {'vehicleId': vehicle.id}),
        api.call('maintenance.history', {'vehicleId': vehicle.id}),
        api.call('fuel.list', {'vehicleId': vehicle.id}),
        api.call('analytics.summary', {'vehicleId': vehicle.id, 'months': 6}),
      ]);
      if (!mounted || _loadedFor != vehicle.id) return;
      final detail = results[0] as Map<String, dynamic>?;
      final parts = ((detail?['parts'] as List?) ?? const [])
          .whereType<Map<String, dynamic>>()
          .map(PartStatus.fromJson)
          .toList();
      final history = ((results[1] as List?) ?? const [])
          .whereType<Map<String, dynamic>>()
          .map(MaintenanceLog.fromJson)
          .toList();
      final fuel = ((results[2] as List?) ?? const [])
          .whereType<Map<String, dynamic>>()
          .map(FuelLog.fromJson)
          .toList();
      final summaryJson = results[3] as Map<String, dynamic>?;
      setState(() {
        _parts = sortByUrgency(parts);
        _history = history;
        _fuel = fuel;
        _summary = summaryJson == null ? null : ExpenseSummary.fromJson(summaryJson);
      });
    } on ApiException catch (error) {
      if (!mounted) return;
      if (error.unauthorized) {
        pushLocked(context);
        return;
      }
      setState(() => _error = error.message);
    }
  }

  Future<void> _refresh() async {
    await widget.onReloadVehicles();
    await _load();
  }

  Future<void> _pickVehicle() async {
    final list = widget.vehicles;
    if (list == null || list.length < 2) return;
    final current = _vehicle;
    final picked = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      useSafeArea: true,
      builder: (context) {
        final tokens = context.tokens;
        return SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              MotoSpacing.screen,
              0,
              MotoSpacing.screen,
              MotoSpacing.xl,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Pilih kendaraan',
                  style: MotoType.sectionHeading.copyWith(color: tokens.textPrimary),
                ),
                const SizedBox(height: MotoSpacing.md),
                for (final vehicle in list)
                  Padding(
                    padding: const EdgeInsets.only(bottom: MotoSpacing.sm),
                    child: MotoCard(
                      onTap: () => Navigator.pop(context, vehicle.id),
                      child: Padding(
                        padding: const EdgeInsets.all(MotoSpacing.md),
                        child: Row(
                          children: [
                            Icon(
                              vehicle.id == current?.id
                                  ? Icons.check_circle_rounded
                                  : Icons.two_wheeler_outlined,
                              color: vehicle.id == current?.id
                                  ? tokens.accent
                                  : tokens.textSecondary,
                            ),
                            const SizedBox(width: MotoSpacing.md),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    vehicle.name,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: MotoType.cardTitle.copyWith(
                                      color: tokens.textPrimary,
                                    ),
                                  ),
                                  Text(
                                    '${vehicle.licensePlate} · ${Format.km(vehicle.displayOdometer)}',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: MotoType.captionStyle.copyWith(
                                      color: tokens.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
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
      },
    );
    if (picked != null && picked != current?.id) widget.onSelectVehicle(picked);
  }

  Future<void> _openMaintenanceLogger() async {
    final vehicle = _vehicle;
    final parts = _parts;
    if (vehicle == null) return;
    await showFormDialog(
      context: context,
      title: 'Catat Servis',
      builder: (sheetContext) => LogServiceForm(
        vehicleId: vehicle.id,
        odometer: vehicle.displayOdometer.round(),
        parts: parts ?? const [],
        initialRuleId: null,
        onSaved: () {
          Navigator.pop(sheetContext);
          _refresh();
        },
      ),
    );
  }

  Future<void> _openFuelLogger() async {
    final vehicle = _vehicle;
    if (vehicle == null) return;
    await showFormDialog(
      context: context,
      title: 'Catat BBM',
      builder: (sheetContext) => FuelForm(
        vehicleId: vehicle.id,
        odometer: vehicle.displayOdometer.round(),
        onSaved: () {
          Navigator.pop(sheetContext);
          _refresh();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 72,
        actions: [
          SosPillButton(
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) =>
                    SosScreen(transmission: _vehicle?.transmissionType),
              ),
            ),
          ),
        ],
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _greeting(),
              style: MotoType.pageTitle.copyWith(
                color: tokens.textPrimary,
                fontSize: 24,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              Format.fullDate(DateTime.now()),
              style: MotoType.captionStyle.copyWith(color: tokens.textSecondary),
            ),
          ],
        ),
      ),
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: _buildBody(tokens),
      ),
    );
  }

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 11) return 'Selamat pagi';
    if (hour < 15) return 'Selamat siang';
    if (hour < 18) return 'Selamat sore';
    return 'Selamat malam';
  }

  Widget _buildBody(MotoLogTokens tokens) {
    if (widget.vehiclesError != null) {
      return ListView(
        padding: const EdgeInsets.all(MotoSpacing.screen),
        children: [
          ErrorBox(message: widget.vehiclesError!, onRetry: widget.onReloadVehicles),
        ],
      );
    }
    if (widget.vehicles == null) return const ListSkeleton(count: 3);
    if (widget.vehicles!.isEmpty) {
      return ListView(
        padding: const EdgeInsets.symmetric(horizontal: MotoSpacing.screen),
        children: [
          const SizedBox(height: 48),
          EmptyState(
            icon: Icons.two_wheeler_outlined,
            title: 'Mulai dari kendaraanmu',
            message:
                'Tambahkan kendaraan di Garasi untuk mulai memantau servis, BBM, dan perjalanan.',
            actionLabel: 'Buka Garasi',
            onAction: () => widget.onOpenTab(kGarageTab),
          ),
        ],
      );
    }
    final vehicle = _vehicle!;
    final loading = _parts == null && _error == null;
    return ListView(
      padding: const EdgeInsets.fromLTRB(
        MotoSpacing.screen,
        MotoSpacing.xs,
        MotoSpacing.screen,
        96,
      ),
      children: [
        EntranceItem(index: 0, child: _HeroCard(
          vehicle: vehicle,
          parts: _parts,
          canSwitch: (widget.vehicles?.length ?? 0) > 1,
          onTap: _pickVehicle,
        )),
        const SizedBox(height: MotoSpacing.lg),
        EntranceItem(
          index: 1,
          child: Row(
            children: [
              Expanded(
                child: _QuickAction(
                  icon: Icons.local_gas_station_rounded,
                  label: 'Isi BBM',
                  onTap: loading ? null : _openFuelLogger,
                ),
              ),
              const SizedBox(width: MotoSpacing.sm),
              Expanded(
                child: _QuickAction(
                  icon: Icons.build_rounded,
                  label: 'Servis',
                  onTap: loading ? null : _openMaintenanceLogger,
                ),
              ),
              const SizedBox(width: MotoSpacing.sm),
              Expanded(
                child: _QuickAction(
                  icon: Icons.navigation_rounded,
                  label: 'Rekam Ride',
                  onTap: () => widget.onOpenTab(kRidesTab),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: MotoSpacing.xxl),
        if (_error != null)
          ErrorBox(message: _error!, onRetry: _load)
        else if (loading)
          const Column(
            children: [
              SkeletonBox(height: 120, radius: MotoDims.cardRadius),
              SizedBox(height: MotoSpacing.md),
              SkeletonBox(height: 120, radius: MotoDims.cardRadius),
            ],
          )
        else ...[
          SectionHeader(
            title: 'Pengingat servis',
            actionLabel: 'Lihat semua',
            onAction: () => widget.onOpenTab(kServiceTab),
          ),
          const SizedBox(height: MotoSpacing.sm),
          _RemindersCard(parts: _parts ?? const []),
          const SizedBox(height: MotoSpacing.xxl),
          const SectionHeader(title: 'Bulan ini'),
          const SizedBox(height: MotoSpacing.sm),
          _MonthlySummary(vehicle: vehicle, fuel: _fuel ?? const [], summary: _summary),
          const SizedBox(height: MotoSpacing.xxl),
          SectionHeader(
            title: 'Aktivitas terbaru',
            actionLabel: 'Lihat semua',
            onAction: () => widget.onOpenTab(kServiceTab),
          ),
          const SizedBox(height: MotoSpacing.sm),
          _RecentActivity(history: _history ?? const [], fuel: _fuel ?? const []),
        ],
      ],
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({
    required this.vehicle,
    required this.parts,
    required this.canSwitch,
    required this.onTap,
  });

  final Vehicle vehicle;
  final List<PartStatus>? parts;
  final bool canSwitch;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final isCar = vehicle.vehicleType == 'car';
    final worst = _worstStatus(parts);
    return MotoCard(
      child: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(color: tokens.accent, width: 2),
          ),
        ),
        padding: const EdgeInsets.all(MotoSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              borderRadius: BorderRadius.circular(MotoDims.controlRadius),
              onTap: canSwitch ? onTap : null,
              child: Row(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: tokens.surfaceAlt,
                      borderRadius: BorderRadius.circular(MotoDims.controlRadius),
                    ),
                    child: Icon(
                      isCar ? Icons.directions_car_rounded : Icons.two_wheeler_rounded,
                      size: 30,
                      color: tokens.accent,
                    ),
                  ),
                  const SizedBox(width: MotoSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          vehicle.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: MotoType.sectionHeading.copyWith(
                            color: tokens.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          [
                            vehicle.licensePlate,
                            if (vehicle.manufactureYear != null) '${vehicle.manufactureYear}',
                            vehicle.kindLabel,
                          ].join(' · '),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: MotoType.captionStyle.copyWith(
                            color: tokens.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (canSwitch) ...[
                    const SizedBox(width: MotoSpacing.sm),
                    Icon(Icons.swap_horiz_rounded, color: tokens.textSecondary),
                  ],
                ],
              ),
            ),
            const SizedBox(height: MotoSpacing.xl),
            Text(
              'Odometer',
              style: MotoType.overline.copyWith(color: tokens.textSecondary),
            ),
            const SizedBox(height: MotoSpacing.xs),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    Format.number(vehicle.displayOdometer, decimals: vehicle.displayOdometer == vehicle.displayOdometer.roundToDouble() ? 0 : 1),
                    style: odometerTextStyle(context),
                  ),
                  const SizedBox(width: MotoSpacing.sm),
                  Text(
                    'km',
                    style: MotoType.cardTitle.copyWith(color: tokens.textSecondary),
                  ),
                ],
              ),
            ),
            if (vehicle.estimatedOdometer != null &&
                vehicle.estimatedOdometer!.round() != vehicle.currentOdometer)
              Padding(
                padding: const EdgeInsets.only(top: MotoSpacing.xs),
                child: Text(
                  'Perkiraan dari trip · speedometer ${Format.km(vehicle.currentOdometer)}',
                  style: MotoType.captionStyle.copyWith(color: tokens.textMuted),
                ),
              ),
            const SizedBox(height: MotoSpacing.lg),
            Row(
              children: [
                if (parts == null)
                  Text(
                    'Memuat status…',
                    style: MotoType.captionStyle.copyWith(color: tokens.textSecondary),
                  )
                else if (worst == null)
                  Text(
                    'Belum ada jadwal servis',
                    style: MotoType.captionStyle.copyWith(color: tokens.textSecondary),
                  )
                else
                  StatusBadge(status: worst),
                const Spacer(),
                Text(
                  vehicle.lastServiceDate == null
                      ? 'Belum ada servis'
                      : 'Servis terakhir ${Format.date(vehicle.lastServiceDate)}',
                  style: MotoType.captionStyle.copyWith(color: tokens.textSecondary),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  static String? _worstStatus(List<PartStatus>? parts) {
    if (parts == null) return null;
    final configured = parts.where((part) => part.status != 'unconfigured');
    if (configured.isEmpty) return null;
    return configured.first.status;
  }
}

class _QuickAction extends StatelessWidget {
  const _QuickAction({required this.icon, required this.label, this.onTap});

  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return MotoCard(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: MotoSpacing.lg,
          horizontal: MotoSpacing.sm,
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: onTap == null ? tokens.textMuted : tokens.accent,
              size: 24,
            ),
            const SizedBox(height: MotoSpacing.sm),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: MotoType.captionStyle.copyWith(
                color: tokens.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RemindersCard extends StatelessWidget {
  const _RemindersCard({required this.parts});

  final List<PartStatus> parts;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final urgent = parts
        .where((part) => part.status == 'critical' || part.status == 'warning')
        .take(3)
        .toList();
    if (parts.isEmpty) {
      return MotoCard(
        child: Padding(
          padding: const EdgeInsets.all(MotoSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Belum ada jadwal servis',
                style: MotoType.cardTitle.copyWith(color: tokens.textPrimary),
              ),
              const SizedBox(height: MotoSpacing.xs),
              Text(
                'Tambahkan komponen dan interval di menu Service.',
                style: MotoType.captionStyle.copyWith(color: tokens.textSecondary),
              ),
            ],
          ),
        ),
      );
    }
    if (urgent.isEmpty) {
      return MotoCard(
        child: Padding(
          padding: const EdgeInsets.all(MotoSpacing.lg),
          child: Row(
            children: [
              Icon(Icons.check_circle_rounded, color: tokens.statusHealthy),
              const SizedBox(width: MotoSpacing.md),
              Expanded(
                child: Text(
                  'Semua komponen dalam kondisi aman.',
                  style: MotoType.bodyStyle.copyWith(color: tokens.textPrimary),
                ),
              ),
            ],
          ),
        ),
      );
    }
    return MotoCard(
      child: Column(
        children: [
          for (var i = 0; i < urgent.length; i++) ...[
            if (i > 0) Divider(height: 1, color: tokens.outline),
            Padding(
              padding: const EdgeInsets.all(MotoSpacing.lg),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          urgent[i].partName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: MotoType.cardTitle.copyWith(color: tokens.textPrimary),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          _remainingLabel(urgent[i]),
                          style: MotoType.captionStyle.copyWith(
                            color: statusColor(context, urgent[i].status),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: MotoSpacing.sm),
                  StatusBadge(status: urgent[i].status),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  static String _remainingLabel(PartStatus part) {
    final pieces = <String>[];
    if (part.remainingKm != null) {
      pieces.add(part.remainingKm! <= 0
          ? 'lewat ${Format.km(part.remainingKm!.abs())}'
          : 'sisa ${Format.km(part.remainingKm!)}');
    }
    if (part.remainingDays != null) {
      pieces.add(part.remainingDays! <= 0
          ? 'lewat ${part.remainingDays!.abs()} hari'
          : 'sisa ${part.remainingDays} hari');
    }
    return pieces.join(' · ');
  }
}

class _MonthlySummary extends StatelessWidget {
  const _MonthlySummary({
    required this.vehicle,
    required this.fuel,
    required this.summary,
  });

  final Vehicle vehicle;
  final List<FuelLog> fuel;
  final ExpenseSummary? summary;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final monthKey = '${now.year.toString().padLeft(4, '0')}-'
        '${now.month.toString().padLeft(2, '0')}';
    num fuelTotal = 0;
    for (final log in fuel) {
      if (log.logDate.startsWith(monthKey)) fuelTotal += log.totalCost;
    }
    num serviceTotal = 0;
    final trend = summary?.monthlyTrend ?? const [];
    if (trend.isNotEmpty) serviceTotal = trend.last.total;
    return MotoCard(
      child: Padding(
        padding: const EdgeInsets.all(MotoSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: StatTile(
                    label: 'Total bulan ini',
                    value: Format.rupiah(serviceTotal + fuelTotal),
                    emphasized: true,
                  ),
                ),
              ],
            ),
            const SizedBox(height: MotoSpacing.lg),
            Row(
              children: [
                Expanded(
                  child: StatTile(
                    label: 'Servis',
                    value: Format.rupiah(serviceTotal),
                  ),
                ),
                Expanded(
                  child: StatTile(
                    label: 'BBM',
                    value: Format.rupiah(fuelTotal),
                  ),
                ),
                Expanded(
                  child: StatTile(
                    label: 'Biaya/km servis',
                    value: summary?.costPerKm == null
                        ? '-'
                        : Format.rupiah(summary!.costPerKm!),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ActivityRow {
  _ActivityRow({
    required this.sortDate,
    required this.dateLabel,
    required this.title,
    required this.detail,
    required this.cost,
    required this.icon,
  });

  final DateTime sortDate;
  final String dateLabel;
  final String title;
  final String detail;
  final num cost;
  final IconData icon;
}

class _RecentActivity extends StatelessWidget {
  const _RecentActivity({required this.history, required this.fuel});

  final List<MaintenanceLog> history;
  final List<FuelLog> fuel;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final rows = <_ActivityRow>[];
    for (final log in history) {
      final names = log.items.map((item) => item.itemName).join(', ');
      rows.add(_ActivityRow(
        sortDate: DateTime.tryParse(log.serviceDate) ?? DateTime(1970),
        dateLabel: Format.date(log.serviceDate),
        title: names.isEmpty ? 'Servis' : names,
        detail: 'Servis · ${Format.km(log.odometer)}',
        cost: log.totalCost,
        icon: Icons.build_rounded,
      ));
    }
    for (final log in fuel) {
      rows.add(_ActivityRow(
        sortDate: DateTime.tryParse(log.logDate) ?? DateTime(1970),
        dateLabel: Format.date(log.logDate),
        title: 'Isi BBM ${Format.number(log.liters, decimals: 2)} L',
        detail: [
          if (log.fuelType != null && log.fuelType!.isNotEmpty) log.fuelType!,
          Format.km(log.odometer),
        ].join(' · '),
        cost: log.totalCost,
        icon: Icons.local_gas_station_rounded,
      ));
    }
    rows.sort((a, b) => b.sortDate.compareTo(a.sortDate));
    final top = rows.take(4).toList();
    if (top.isEmpty) {
      return MotoCard(
        child: Padding(
          padding: const EdgeInsets.all(MotoSpacing.lg),
          child: Text(
            'Belum ada aktivitas. Catat BBM atau servis pertama lewat tombol cepat di atas.',
            style: MotoType.bodyStyle.copyWith(color: tokens.textSecondary),
          ),
        ),
      );
    }
    return MotoCard(
      child: Column(
        children: [
          for (var i = 0; i < top.length; i++) ...[
            if (i > 0) Divider(height: 1, color: tokens.outline),
            Padding(
              padding: const EdgeInsets.all(MotoSpacing.lg),
              child: Row(
                children: [
                  Icon(top[i].icon, size: 20, color: tokens.textSecondary),
                  const SizedBox(width: MotoSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          top[i].title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: MotoType.cardTitle.copyWith(color: tokens.textPrimary),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${top[i].dateLabel} · ${top[i].detail}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: MotoType.captionStyle.copyWith(
                            color: tokens.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: MotoSpacing.sm),
                  Text(
                    Format.rupiah(top[i].cost),
                    style: MotoType.captionStyle.copyWith(
                      color: tokens.textPrimary,
                      fontWeight: FontWeight.w700,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
