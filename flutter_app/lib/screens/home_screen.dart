import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';

import '../components.dart';
import '../features/overview/application/overview_provider.dart';
import '../logic/format.dart';
import '../logic/health.dart';
import '../app/app_providers.dart';
import '../main.dart';
import '../models.dart';
import '../ui.dart';
import 'components_tab.dart';
import 'fuel_tab.dart';

class HomeScreen extends ConsumerStatefulWidget {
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
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  int _segment = 0;

  Vehicle? get _vehicle {
    final list = widget.vehicles;
    if (list == null || list.isEmpty) return null;
    return list.firstWhere(
      (vehicle) => vehicle.id == widget.activeVehicleId,
      orElse: () => list.first,
    );
  }

  Future<void> _refresh() async {
    await widget.onReloadVehicles();
    final vehicle = _vehicle;
    if (vehicle == null) return;
    await ref.read(overviewProvider(vehicle.id).notifier).load();
  }

  Future<void> _reloadOverview() async {
    final vehicle = _vehicle;
    if (vehicle == null) return;
    await ref.read(overviewProvider(vehicle.id).notifier).load();
  }

  Future<void> _pickVehicle() async {
    final list = widget.vehicles;
    if (list == null || list.length < 2) return;
    final current = _vehicle;
    final picked = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      useSafeArea: true,
      backgroundColor: context.tokens.surface,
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
                                    style: MotoType.cardTitle.copyWith(color: tokens.textPrimary),
                                  ),
                                  Text(
                                    '${vehicle.licensePlate} · ${Format.km(vehicle.displayOdometer)}',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: MotoType.captionStyle.copyWith(color: tokens.textSecondary),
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

  Future<void> _share() async {
    final vehicle = _vehicle;
    if (vehicle == null) return;
    final text = '${vehicle.name} (${vehicle.licensePlate})\n'
        'Odometer: ${Format.km(vehicle.displayOdometer)}\n'
        'Servis terakhir: ${vehicle.lastServiceDate == null ? '-' : Format.date(vehicle.lastServiceDate)}';
    await SharePlus.instance.share(ShareParams(text: text, subject: vehicle.name));
  }

  Future<void> _openSettings() async {
    final action = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      useSafeArea: true,
      backgroundColor: context.tokens.surface,
      builder: (context) {
        final tokens = context.tokens;
        return SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(MotoSpacing.screen, 0, MotoSpacing.screen, MotoSpacing.lg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  leading: Icon(Icons.garage_outlined, color: tokens.textSecondary),
                  title: const Text('Buka Garasi'),
                  onTap: () => Navigator.pop(context, 'garage'),
                ),
                ListTile(
                  leading: Icon(Icons.lock_outline_rounded, color: tokens.textSecondary),
                  title: const Text('Keluar'),
                  onTap: () => Navigator.pop(context, 'logout'),
                ),
              ],
            ),
          ),
        );
      },
    );
    if (!mounted || action == null) return;
    if (action == 'garage') widget.onOpenTab(kGarageTab);
    if (action == 'logout') {
      final ok = await confirmAction(context, title: 'Keluar', message: 'Kunci aplikasi dan minta PIN lagi?', confirmLabel: 'Keluar');
      if (!ok || !mounted) return;
      await ref.read(apiProvider).clearToken();
      if (mounted) pushLocked(context);
    }
  }

  Future<void> _openMaintenanceLogger() async {
    final vehicle = _vehicle;
    if (vehicle == null) return;
    final parts = ref.read(overviewProvider(vehicle.id)).overview?.parts;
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
    final vehicleId = _vehicle?.id;
    final overview = vehicleId == null
        ? const OverviewState()
        : ref.watch(overviewProvider(vehicleId));
    if (vehicleId != null) {
      ref.listen(overviewProvider(vehicleId).select((s) => s.locked), (_, locked) {
        if (locked) pushLocked(context);
      });
    }
    final vehicle = _vehicle;
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          onRefresh: _refresh,
          child: _buildBody(tokens, overview, vehicle),
        ),
      ),
    );
  }

  Widget _buildBody(MotoLogTokens tokens, OverviewState overview, Vehicle? vehicle) {
    if (widget.vehiclesError != null) {
      return ListView(
        padding: const EdgeInsets.all(MotoSpacing.screen),
        children: [ErrorBox(message: widget.vehiclesError!, onRetry: widget.onReloadVehicles)],
      );
    }
    if (widget.vehicles == null) return const ListSkeleton(count: 4);
    if (widget.vehicles!.isEmpty || vehicle == null) {
      return ListView(
        padding: const EdgeInsets.symmetric(horizontal: MotoSpacing.screen),
        children: [
          const SizedBox(height: 72),
          EmptyState(
            icon: Icons.two_wheeler_outlined,
            title: 'Mulai dari kendaraanmu',
            message: 'Tambahkan kendaraan di Garasi untuk mulai memantau servis, BBM, dan perjalanan.',
            actionLabel: 'Buka Garasi',
            onAction: () => widget.onOpenTab(kGarageTab),
          ),
        ],
      );
    }

    final data = overview.overview;
    final parts = data?.parts;
    final error = overview.error;
    final loading = data == null && error == null;
    final worst = _worstStatus(parts);

    return ListView(
      padding: const EdgeInsets.fromLTRB(MotoSpacing.screen, MotoSpacing.sm, MotoSpacing.screen, 120),
      children: [
        _Header(
          vehicleName: vehicle.name,
          canSwitch: (widget.vehicles?.length ?? 0) > 1,
          onSettings: _openSettings,
          onPick: _pickVehicle,
          onShare: _share,
        ),
        const SizedBox(height: MotoSpacing.lg),
        EntranceItem(
          index: 0,
          child: Center(child: worst == null && parts != null
              ? StatusBadge(status: 'healthy')
              : worst != null ? StatusBadge(status: worst) : const SizedBox.shrink()),
        ),
        const SizedBox(height: MotoSpacing.lg),
        EntranceItem(index: 1, child: _OdometerBox(vehicle: vehicle)),
        const SizedBox(height: MotoSpacing.lg),
        const EntranceItem(index: 2, child: _VehicleIllustration()),
        const SizedBox(height: MotoSpacing.lg),
        EntranceItem(
          index: 3,
          child: _SummaryCard(
            vehicle: vehicle,
            parts: parts,
            onFuel: loading ? null : _openFuelLogger,
            onService: loading ? null : _openMaintenanceLogger,
            onRide: () => widget.onOpenTab(kRidesTab),
          ),
        ),
        const SizedBox(height: MotoSpacing.xl),
        EntranceItem(
          index: 4,
          child: MotoSegmentedControl(
            labels: const ['Komponen', 'Perawatan', 'Dokumen'],
            selectedIndex: _segment,
            onChanged: (i) => setState(() => _segment = i),
          ),
        ),
        const SizedBox(height: MotoSpacing.lg),
        if (error != null)
          ErrorBox(message: error, onRetry: _reloadOverview)
        else if (loading)
          const _LoadingGrid()
        else
          AnimatedSwitcher(
            duration: context.motionDuration(const Duration(milliseconds: 250)),
            switchInCurve: Curves.easeOutCubic,
            switchOutCurve: Curves.easeOutCubic,
            transitionBuilder: (child, anim) => FadeTransition(
              opacity: anim,
              child: SlideTransition(
                position: Tween(begin: const Offset(0, 0.04), end: Offset.zero).animate(anim),
                child: child,
              ),
            ),
            child: KeyedSubtree(
              key: ValueKey('seg-$_segment-${vehicle.id}'),
              child: _SegmentBody(
                segment: _segment,
                vehicle: vehicle,
                parts: parts ?? const [],
                history: data?.history ?? const [],
                onRefresh: _refresh,
              ),
            ),
          ),
      ],
    );
  }

  static String? _worstStatus(List<PartStatus>? parts) {
    if (parts == null) return null;
    final configured = parts.where((p) => p.status != 'unconfigured');
    if (configured.isEmpty) return null;
    return configured.first.status;
  }
}


class _Header extends StatelessWidget {
  const _Header({
    required this.vehicleName,
    required this.canSwitch,
    required this.onSettings,
    required this.onPick,
    required this.onShare,
  });

  final String vehicleName;
  final bool canSwitch;
  final VoidCallback onSettings;
  final VoidCallback onPick;
  final VoidCallback onShare;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Row(
      children: [
        _CircleIcon(icon: Icons.settings_outlined, onTap: onSettings, tooltip: 'Pengaturan'),
        Expanded(
          child: Pressable(
            onTap: canSwitch ? onPick : null,
            borderRadius: BorderRadius.circular(MotoDims.controlRadius),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: MotoSpacing.sm, vertical: MotoSpacing.xs),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Flexible(
                    child: Text(
                      vehicleName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: MotoType.sectionHeading.copyWith(
                        color: tokens.textPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  if (canSwitch) ...[
                    const SizedBox(width: 2),
                    Icon(Icons.keyboard_arrow_down_rounded, color: tokens.textSecondary, size: 22),
                  ],
                ],
              ),
            ),
          ),
        ),
        _CircleIcon(icon: Icons.ios_share_rounded, onTap: onShare, tooltip: 'Bagikan'),
      ],
    );
  }
}

class _CircleIcon extends StatelessWidget {
  const _CircleIcon({required this.icon, required this.onTap, required this.tooltip});
  final IconData icon;
  final VoidCallback onTap;
  final String tooltip;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Pressable(
      onTap: onTap,
      borderRadius: BorderRadius.circular(MotoDims.pillRadius),
      child: Semantics(
        button: true,
        label: tooltip,
        child: Container(
          width: MotoDims.minTouch,
          height: MotoDims.minTouch,
          decoration: BoxDecoration(
            color: tokens.surfaceAlt,
            shape: BoxShape.circle,
            border: Border.all(color: tokens.outline),
          ),
          child: Icon(icon, size: 20, color: tokens.textSecondary),
        ),
      ),
    );
  }
}

class _OdometerBox extends StatelessWidget {
  const _OdometerBox({required this.vehicle});
  final Vehicle vehicle;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final value = vehicle.displayOdometer.toDouble();
    final estimated = vehicle.estimatedOdometer != null &&
        vehicle.estimatedOdometer!.round() != vehicle.currentOdometer;
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: MotoSpacing.xl, vertical: MotoSpacing.xxl),
          decoration: BoxDecoration(
            color: tokens.surface,
            borderRadius: BorderRadius.circular(MotoDims.cardRadius),
            border: Border.all(color: tokens.outline),
            boxShadow: [
              BoxShadow(
                color: tokens.accent.withValues(alpha: 0.06),
                blurRadius: 32,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            children: [
              Text('ODOMETER', style: MotoType.overline.copyWith(color: tokens.textSecondary, letterSpacing: 1.6)),
              const SizedBox(height: MotoSpacing.md),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: AnimatedOdometer(
                  value: value,
                  style: odometerTextStyle(context),
                  suffix: 'km',
                  suffixStyle: MotoType.sectionHeading.copyWith(color: tokens.textSecondary, fontWeight: FontWeight.w600, fontSize: 20),
                ),
              ),
              if (estimated) ...[
                const SizedBox(height: MotoSpacing.sm),
                Text(
                  'Perkiraan dari trip · speedometer ${Format.km(vehicle.currentOdometer)}',
                  textAlign: TextAlign.center,
                  style: MotoType.captionStyle.copyWith(color: tokens.textMuted),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _VehicleIllustration extends StatelessWidget {
  const _VehicleIllustration();

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return SizedBox(
      height: 150,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            bottom: 10,
            left: 40,
            right: 40,
            child: Container(
              height: 24,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(999),
                boxShadow: [
                  BoxShadow(color: tokens.accent.withValues(alpha: 0.18), blurRadius: 40, spreadRadius: 4),
                ],
              ),
            ),
          ),
          // Stylized motor silhouette built from icons/shapes (no external asset/brand).
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.two_wheeler_rounded, size: 112, color: tokens.textPrimary.withValues(alpha: 0.92)),
              const SizedBox(height: 4),
              Container(
                width: 160,
                height: 6,
                decoration: BoxDecoration(
                  color: tokens.outline,
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
            ],
          ),
          Positioned(
            right: 24,
            top: 10,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: tokens.surfaceAlt,
                borderRadius: BorderRadius.circular(MotoDims.pillRadius),
                border: Border.all(color: tokens.outline),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.auto_awesome, size: 14, color: tokens.accent),
                  const SizedBox(width: 4),
                  Text('Siap jalan', style: MotoType.captionStyle.copyWith(color: tokens.textSecondary, fontWeight: FontWeight.w600)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.vehicle, required this.parts, required this.onFuel, required this.onService, required this.onRide});
  final Vehicle vehicle;
  final List<PartStatus>? parts;
  final VoidCallback? onFuel;
  final VoidCallback? onService;
  final VoidCallback? onRide;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final worst = _worst(parts);
    final overdueCount = (parts ?? const []).where((p) => p.status == 'critical').length;
    final dueCount = (parts ?? const []).where((p) => p.status == 'warning').length;
    final statusLabel = worst == null
        ? 'Belum ada jadwal'
        : worst == 'critical'
            ? '$overdueCount komponen overdue'
            : worst == 'warning'
                ? '$dueCount komponen perlu segera'
                : 'Semua komponen aman';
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
                      Text(vehicle.name, style: MotoType.cardTitle.copyWith(color: tokens.textPrimary)),
                      const SizedBox(height: 2),
                      Text(
                        [vehicle.licensePlate, if (vehicle.manufactureYear != null) '${vehicle.manufactureYear}'].join(' · '),
                        style: MotoType.captionStyle.copyWith(color: tokens.textSecondary),
                      ),
                    ],
                  ),
                ),
                if (worst != null) StatusBadge(status: worst),
              ],
            ),
            const SizedBox(height: MotoSpacing.md),
            Divider(height: 1, color: tokens.outline),
            const SizedBox(height: MotoSpacing.md),
            _InfoRow(
              icon: statusIcon(worst ?? 'healthy'),
              color: worst == null ? tokens.textSecondary : statusColor(context, worst),
              label: statusLabel,
            ),
            const SizedBox(height: MotoSpacing.sm),
            _InfoRow(
              icon: Icons.build_circle_outlined,
              color: tokens.textSecondary,
              label: vehicle.lastServiceDate == null
                  ? 'Belum ada riwayat servis'
                  : 'Servis terakhir ${Format.date(vehicle.lastServiceDate)}',
            ),
            const SizedBox(height: MotoSpacing.lg),
            Row(
              children: [
                Expanded(child: _MiniAction(icon: Icons.local_gas_station_rounded, label: 'Isi BBM', onTap: onFuel)),
                const SizedBox(width: MotoSpacing.sm),
                Expanded(child: _MiniAction(icon: Icons.build_rounded, label: 'Servis', onTap: onService)),
                const SizedBox(width: MotoSpacing.sm),
                Expanded(child: _MiniAction(icon: Icons.navigation_rounded, label: 'Mulai Ride', onTap: onRide)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  static String? _worst(List<PartStatus>? parts) {
    if (parts == null) return null;
    final configured = parts.where((p) => p.status != 'unconfigured');
    if (configured.isEmpty) return null;
    return configured.first.status;
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.color, required this.label});
  final IconData icon;
  final Color color;
  final String label;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: color),
        const SizedBox(width: MotoSpacing.sm),
        Expanded(child: Text(label, style: MotoType.bodyStyle.copyWith(color: context.tokens.textPrimary))),
      ],
    );
  }
}

class _MiniAction extends StatelessWidget {
  const _MiniAction({required this.icon, required this.label, this.onTap});
  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final disabled = onTap == null;
    return Pressable(
      onTap: onTap,
      borderRadius: BorderRadius.circular(MotoDims.controlRadius),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: tokens.surfaceAlt,
          borderRadius: BorderRadius.circular(MotoDims.controlRadius),
          border: Border.all(color: tokens.outline),
        ),
        child: Column(
          children: [
            Icon(icon, size: 20, color: disabled ? tokens.textMuted : tokens.accent),
            const SizedBox(height: 4),
            Text(label, style: MotoType.captionStyle.copyWith(color: disabled ? tokens.textMuted : tokens.textPrimary, fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }
}


class _SegmentBody extends StatelessWidget {
  const _SegmentBody({required this.segment, required this.vehicle, required this.parts, required this.history, required this.onRefresh});
  final int segment;
  final Vehicle vehicle;
  final List<PartStatus> parts;
  final List<MaintenanceLog> history;
  final Future<void> Function() onRefresh;

  @override
  Widget build(BuildContext context) {
    if (segment == 0) return _ComponentsGrid(vehicle: vehicle, parts: parts, onRefresh: onRefresh);
    if (segment == 1) return _HistoryList(history: history, onRefresh: onRefresh);
    return _DocumentsView(vehicle: vehicle);
  }
}

class _LoadingGrid extends StatelessWidget {
  const _LoadingGrid();
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 4,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, mainAxisSpacing: MotoSpacing.md, crossAxisSpacing: MotoSpacing.md, childAspectRatio: 0.92,
      ),
      itemBuilder: (context, i) => const SkeletonBox(radius: MotoDims.cardRadius),
    );
  }
}

class _ComponentsGrid extends StatelessWidget {
  const _ComponentsGrid({required this.vehicle, required this.parts, required this.onRefresh});
  final Vehicle vehicle;
  final List<PartStatus> parts;
  final Future<void> Function() onRefresh;

  @override
  Widget build(BuildContext context) {
    if (parts.isEmpty) {
      return EmptyState(
        icon: Icons.build_circle_outlined,
        title: 'Belum ada komponen',
        message: 'Tambahkan komponen di Garasi untuk memantau jadwal servis.',
        actionLabel: 'Buka Garasi',
        onAction: () => context.go('/garage'),
      );
    }
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: parts.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: MotoSpacing.md,
        crossAxisSpacing: MotoSpacing.md,
        childAspectRatio: 0.88,
      ),
      itemBuilder: (context, index) {
        final part = parts[index];
        return EntranceItem(
          index: index,
          child: _ComponentTile(
            part: part,
            isPrimary: index == 0 && part.status != 'unconfigured',
            onTap: () => _openLog(context, part.ruleId),
          ),
        );
      },
    );
  }

  Future<void> _openLog(BuildContext context, String ruleId) async {
    await showFormDialog(
      context: context,
      title: 'Catat Servis',
      builder: (sheetContext) => LogServiceForm(
        vehicleId: vehicle.id,
        odometer: vehicle.displayOdometer.round(),
        parts: parts,
        initialRuleId: ruleId,
        onSaved: () {
          Navigator.pop(sheetContext);
          onRefresh();
        },
      ),
    );
  }
}

class _ComponentTile extends StatelessWidget {
  const _ComponentTile({required this.part, required this.isPrimary, required this.onTap});
  final PartStatus part;
  final bool isPrimary;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final configured = part.status != 'unconfigured';
    final color = statusColor(context, part.status);
    final progress = (part.percentageRemaining / 100).clamp(0.0, 1.0);
    return OverduePulse(
      active: part.status == 'critical',
      child: MotoCard(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(MotoSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    isPrimary ? Icons.star_rounded : Icons.star_border_rounded,
                    size: 18,
                    color: isPrimary ? tokens.statusWarning : tokens.textMuted,
                  ),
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
                child: Icon(_iconForPart(part.partName), size: 48, color: configured ? tokens.textSecondary : tokens.textMuted),
              ),
              const Spacer(),
              if (configured) ...[
                _ProgressBar(value: progress, color: color),
                const SizedBox(height: MotoSpacing.sm),
                Row(children:[Icon(statusIcon(part.status), size: 14, color: color), const SizedBox(width:4), Expanded(child: Text(
                  _remaining(part),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: MotoType.captionStyle.copyWith(color: color, fontWeight: FontWeight.w700),
                ))]),
              ] else ...[
                Text(
                  'Ketuk untuk atur',
                  style: MotoType.captionStyle.copyWith(color: tokens.textMuted),
                ),
              ],
              if (isPrimary) ...[
                const SizedBox(height: MotoSpacing.xs),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: tokens.surfaceAlt,
                    borderRadius: BorderRadius.circular(MotoDims.pillRadius),
                    border: Border.all(color: tokens.outline),
                  ),
                  child: Text('Paling penting', style: MotoType.captionStyle.copyWith(fontSize: 10, color: tokens.textSecondary, fontWeight: FontWeight.w600)),
                ),
              ],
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

class _ProgressBar extends StatelessWidget {
  const _ProgressBar({required this.value, required this.color});
  final double value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final reduce = context.motionDisabled;
    return SizedBox(
      height: 6,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(MotoDims.pillRadius),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth * value;
            final bar = Container(
              width: width,
              decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(MotoDims.pillRadius)),
            );
            return Stack(
              children: [
                Container(color: tokens.surfaceAlt),
                if (reduce)
                  bar
                else
                  TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0, end: width),
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.easeOutCubic,
                    builder: (context, w, _) => Container(
                      width: w,
                      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(MotoDims.pillRadius)),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}


class _HistoryList extends StatelessWidget {
  const _HistoryList({required this.history, required this.onRefresh});
  final List<MaintenanceLog> history;
  final Future<void> Function() onRefresh;

  @override
  Widget build(BuildContext context) {
    if (history.isEmpty) {
      return const EmptyState(
        icon: Icons.history_rounded,
        title: 'Belum ada perawatan',
        message: 'Catat servis pertama dari kartu komponen atau tombol Servis.',
      );
    }
    final items = history.take(6).toList();
    return Column(
      children: [
        for (var i = 0; i < items.length; i++) ...[
          EntranceItem(index: i, child: _HistoryTile(log: items[i])),
          if (i != items.length - 1) const SizedBox(height: MotoSpacing.md),
        ],
      ],
    );
  }
}

class _HistoryTile extends StatelessWidget {
  const _HistoryTile({required this.log});
  final MaintenanceLog log;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final title = log.items.isNotEmpty ? log.items.map((e) => e.itemName).take(2).join(', ') : 'Servis';
    final subtitle = [
      Format.date(log.serviceDate),
      if (log.workshopName != null && log.workshopName!.isNotEmpty) log.workshopName!,
    ].join(' · ');
    return MotoCard(
      child: Padding(
        padding: const EdgeInsets.all(MotoSpacing.lg),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: tokens.accent.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(MotoDims.controlRadius),
              ),
              child: Icon(Icons.build_rounded, color: tokens.accent, size: 20),
            ),
            const SizedBox(width: MotoSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, maxLines: 1, overflow: TextOverflow.ellipsis, style: MotoType.cardTitle.copyWith(color: tokens.textPrimary)),
                  const SizedBox(height: 2),
                  Text(subtitle, maxLines: 1, overflow: TextOverflow.ellipsis, style: MotoType.captionStyle.copyWith(color: tokens.textSecondary)),
                ],
              ),
            ),
            const SizedBox(width: MotoSpacing.sm),
            Text(Format.rupiah(log.totalCost), style: MotoType.bodyStyle.copyWith(color: tokens.textPrimary, fontWeight: FontWeight.w700)),
          ],
        ),
      ),
    );
  }
}

class _DocumentsView extends StatelessWidget {
  const _DocumentsView({required this.vehicle});
  final Vehicle vehicle;

  @override
  Widget build(BuildContext context) {
    final items = <({String label, String? value, IconData icon})>[
      (label: 'Pajak tahunan (STNK)', value: vehicle.taxDueDate, icon: Icons.receipt_long_outlined),
      (label: 'Ganti plat (5 tahunan)', value: vehicle.plateDueDate, icon: Icons.credit_card_outlined),
    ];
    final hasAny = items.any((i) => i.value != null && i.value!.isNotEmpty);
    if (!hasAny) {
      return EmptyState(
        icon: Icons.folder_open_outlined,
        title: 'Belum ada dokumen',
        message: 'Atur tanggal pajak/plat dari menu kendaraan agar pengingat muncul di sini.',
        actionLabel: 'Buka Service',
        onAction: () => context.go('/service'),
      );
    }
    return Column(
      children: [
        for (var i = 0; i < items.length; i++) ...[
          EntranceItem(index: i, child: _DocTile(label: items[i].label, value: items[i].value, icon: items[i].icon)),
          if (i != items.length - 1) const SizedBox(height: MotoSpacing.md),
        ],
      ],
    );
  }
}

class _DocTile extends StatelessWidget {
  const _DocTile({required this.label, required this.value, required this.icon});
  final String label;
  final String? value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final due = value == null || value!.isEmpty ? null : DateTime.tryParse(value!);
    final status = due == null
        ? 'healthy'
        : (due.difference(DateTime.now()).inDays < 0 ? 'critical' : due.difference(DateTime.now()).inDays <= 30 ? 'warning' : 'healthy');
    final color = statusColor(context, status);
    return MotoCard(
      child: Padding(
        padding: const EdgeInsets.all(MotoSpacing.lg),
        child: Row(
          children: [
            Container(
              width: 40, height: 40,
              decoration: BoxDecoration(color: color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(MotoDims.controlRadius)),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(width: MotoSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: MotoType.cardTitle.copyWith(color: tokens.textPrimary)),
                  const SizedBox(height: 2),
                  Text(value == null || value!.isEmpty ? 'Belum diatur' : Format.date(value), style: MotoType.captionStyle.copyWith(color: tokens.textSecondary)),
                ],
              ),
            ),
            if (value != null && value!.isNotEmpty) StatusBadge(status: status),
          ],
        ),
      ),
    );
  }
}
