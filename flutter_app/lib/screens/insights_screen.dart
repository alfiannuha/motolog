import 'package:flutter/material.dart';

import '../api.dart';
import '../components.dart';
import '../logic/format.dart';
import '../logic/fuel.dart';
import '../main.dart';
import '../models.dart';
import '../ui.dart';

class InsightsScreen extends StatefulWidget {
  const InsightsScreen({
    super.key,
    required this.vehicleId,
    required this.vehicles,
    required this.onOpenGarage,
  });

  final String? vehicleId;
  final List<Vehicle>? vehicles;
  final VoidCallback onOpenGarage;

  @override
  State<InsightsScreen> createState() => _InsightsScreenState();
}

class _InsightsScreenState extends State<InsightsScreen> {
  ExpenseSummary? _summary;
  List<FuelLog>? _fuel;
  String? _error;
  String? _loadedFor;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(covariant InsightsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.vehicleId != _loadedFor) _load();
  }

  Future<void> _load() async {
    final id = widget.vehicleId;
    if (id == null) return;
    _loadedFor = id;
    if (mounted) setState(() => _error = null);
    try {
      final results = await Future.wait([
        api.call('analytics.summary', {'vehicleId': id, 'months': 6}),
        api.call('fuel.list', {'vehicleId': id}),
      ]);
      if (!mounted || _loadedFor != id) return;
      final summaryJson = results[0] as Map<String, dynamic>?;
      final fuel = ((results[1] as List?) ?? const [])
          .whereType<Map<String, dynamic>>()
          .map(FuelLog.fromJson)
          .toList();
      setState(() {
        _summary = summaryJson == null ? null : ExpenseSummary.fromJson(summaryJson);
        _fuel = fuel;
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

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final list = widget.vehicles;
    return Scaffold(
      appBar: AppBar(title: const Text('Insights')),
      body: RefreshIndicator(
        onRefresh: _load,
        child: list == null
            ? const ListSkeleton(count: 3)
            : list.isEmpty || widget.vehicleId == null
                ? ListView(
                    padding:
                        const EdgeInsets.symmetric(horizontal: MotoSpacing.screen),
                    children: [
                      const SizedBox(height: 48),
                      EmptyState(
                        icon: Icons.insights_rounded,
                        title: 'Belum ada data',
                        message:
                            'Tambahkan kendaraan dan catat servis atau BBM untuk melihat ringkasan pengeluaran.',
                        actionLabel: 'Buka Garasi',
                        onAction: widget.onOpenGarage,
                      ),
                    ],
                  )
                : _buildBody(tokens),
      ),
    );
  }

  Widget _buildBody(MotoLogTokens tokens) {
    if (_error != null) {
      return ListView(
        padding: const EdgeInsets.all(MotoSpacing.screen),
        children: [ErrorBox(message: _error!, onRetry: _load)],
      );
    }
    final fuel = _fuel;
    final summary = _summary;
    if (fuel == null || summary == null) {
      return const ListSkeleton(count: 3);
    }
    final stats = buildFuelStats(fuel
        .map((log) => FuelLogInput(
              odometer: log.odometer,
              liters: log.liters,
              totalCost: log.totalCost,
              isFullTank: log.isFullTank,
              logDate: log.logDate,
            ))
        .toList());
    final total = summary.lifetimeTotal + stats.totalCost;
    if (total <= 0 && summary.logCount == 0 && fuel.isEmpty) {
      return ListView(
        padding: const EdgeInsets.symmetric(horizontal: MotoSpacing.screen),
        children: [
          const SizedBox(height: 48),
          const EmptyState(
            icon: Icons.insights_rounded,
            title: 'Belum ada pengeluaran',
            message:
                'Catat servis atau pengisian BBM, ringkasan biaya akan muncul di sini.',
          ),
        ],
      );
    }
    return ListView(
      padding: const EdgeInsets.fromLTRB(
        MotoSpacing.screen,
        MotoSpacing.xs,
        MotoSpacing.screen,
        96,
      ),
      children: [
        MotoCard(
          child: Padding(
            padding: const EdgeInsets.all(MotoSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Total pengeluaran',
                  style: MotoType.captionStyle.copyWith(color: tokens.textSecondary),
                ),
                const SizedBox(height: MotoSpacing.xs),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    Format.rupiah(total),
                    style: MotoType.statStyle.copyWith(
                      color: tokens.textPrimary,
                      fontSize: 32,
                    ),
                  ),
                ),
                const SizedBox(height: MotoSpacing.lg),
                Row(
                  children: [
                    Expanded(
                      child: StatTile(
                        label: 'Servis',
                        value: Format.rupiah(summary.lifetimeTotal),
                      ),
                    ),
                    Expanded(
                      child: StatTile(
                        label: 'BBM',
                        value: Format.rupiah(stats.totalCost),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: MotoSpacing.xxl),
        const SectionHeader(title: 'Tren biaya servis'),
        const SizedBox(height: MotoSpacing.sm),
        MotoCard(
          child: Padding(
            padding: const EdgeInsets.all(MotoSpacing.lg),
            child: _MonthlyTrendChart(trend: summary.monthlyTrend),
          ),
        ),
        const SizedBox(height: MotoSpacing.xxl),
        const SectionHeader(title: 'Rincian & efisiensi'),
        const SizedBox(height: MotoSpacing.sm),
        MotoCard(
          child: Padding(
            padding: const EdgeInsets.all(MotoSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: StatTile(
                        label: 'Rata-rata / bulan',
                        value: Format.rupiah(summary.averageMonthly),
                      ),
                    ),
                    Expanded(
                      child: StatTile(
                        label: 'Biaya/km servis',
                        value: summary.costPerKm == null
                            ? '-'
                            : Format.rupiah(summary.costPerKm!),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: MotoSpacing.lg),
                Row(
                  children: [
                    Expanded(
                      child: StatTile(
                        label: 'Efisiensi BBM',
                        value: stats.averageKmPerLiter == null
                            ? '-'
                            : Format.number(stats.averageKmPerLiter!, decimals: 1),
                        unit: 'km/L',
                      ),
                    ),
                    Expanded(
                      child: StatTile(
                        label: 'Jarak tercatat',
                        value: Format.km(stats.trackedKm),
                      ),
                    ),
                  ],
                ),
                if (summary.partTotal + summary.serviceFeeTotal > 0) ...[
                  const SizedBox(height: MotoSpacing.xl),
                  _BreakdownBar(
                    partTotal: summary.partTotal,
                    serviceTotal: summary.serviceFeeTotal,
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _MonthlyTrendChart extends StatelessWidget {
  const _MonthlyTrendChart({required this.trend});

  final List<MonthlySpend> trend;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    if (trend.isEmpty) {
      return Text(
        'Belum ada data bulanan.',
        style: MotoType.bodyStyle.copyWith(color: tokens.textSecondary),
      );
    }
    var maxTotal = 0.0;
    for (final point in trend) {
      if (point.total.toDouble() > maxTotal) maxTotal = point.total.toDouble();
    }
    const chartHeight = 120.0;
    return Column(
      children: [
        SizedBox(
          height: chartHeight,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              for (final point in trend)
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TweenAnimationBuilder<double>(
                          tween: Tween(
                            begin: 0,
                            end: maxTotal <= 0
                                ? 0
                                : (point.total / maxTotal).toDouble(),
                          ),
                          duration: context.motionEmphasized,
                          curve: MotoMotion.standardCurve,
                          builder: (context, value, _) => Container(
                            height: (chartHeight - 20) * value,
                            constraints: const BoxConstraints(minHeight: 2),
                            decoration: BoxDecoration(
                              color: point.total > 0
                                  ? tokens.accent
                                  : tokens.surfaceAlt,
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(6),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: MotoSpacing.sm),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: MotoSpacing.xs),
        Row(
          children: [
            for (final point in trend)
              Expanded(
                child: Text(
                  point.month,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: MotoType.captionStyle.copyWith(
                    color: tokens.textSecondary,
                    fontSize: 11,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: MotoSpacing.sm),
        Text(
          'Tertinggi ${Format.rupiah(maxTotal)}',
          style: MotoType.captionStyle.copyWith(color: tokens.textMuted),
        ),
      ],
    );
  }
}

class _BreakdownBar extends StatelessWidget {
  const _BreakdownBar({required this.partTotal, required this.serviceTotal});

  final num partTotal;
  final num serviceTotal;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final total = partTotal + serviceTotal;
    final partFlex = total <= 0 ? 1 : (partTotal / total * 1000).round().clamp(1, 999);
    final serviceFlex = total <= 0 ? 1 : 1000 - partFlex;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Komposisi servis',
          style: MotoType.captionStyle.copyWith(color: tokens.textSecondary),
        ),
        const SizedBox(height: MotoSpacing.sm),
        ClipRRect(
          borderRadius: BorderRadius.circular(MotoDims.pillRadius),
          child: Row(
            children: [
              Expanded(flex: partFlex, child: Container(height: 8, color: tokens.accent)),
              Expanded(
                flex: serviceFlex,
                child: Container(height: 8, color: tokens.textMuted),
              ),
            ],
          ),
        ),
        const SizedBox(height: MotoSpacing.sm),
        Row(
          children: [
            Expanded(
              child: Text(
                'Part · ${Format.rupiah(partTotal)}',
                style: MotoType.captionStyle.copyWith(color: tokens.textSecondary),
              ),
            ),
            Expanded(
              child: Text(
                'Jasa · ${Format.rupiah(serviceTotal)}',
                textAlign: TextAlign.right,
                style: MotoType.captionStyle.copyWith(color: tokens.textSecondary),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
