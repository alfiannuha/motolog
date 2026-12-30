import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../app/app_providers.dart';
import '../features/garage/application/vehicles_provider.dart';
import '../components.dart';
import '../features/components/application/component_providers.dart';
import '../features/components/domain/component_compatibility.dart';
import '../features/components/domain/component_due.dart';
import '../features/components/domain/component_models.dart';
import '../features/components/presentation/component_ui.dart';
import '../models.dart';
import '../ui.dart';

class VehicleComponentsScreen extends ConsumerStatefulWidget {
  const VehicleComponentsScreen({super.key, required this.vehicleId});

  final String vehicleId;

  @override
  ConsumerState<VehicleComponentsScreen> createState() =>
      _VehicleComponentsScreenState();
}

class _VehicleComponentsScreenState
    extends ConsumerState<VehicleComponentsScreen> {
  final _search = TextEditingController();
  String _category = 'Semua';
  bool _sortByUrgency = true;
  bool _gridView = true;

  @override
  void initState() {
    super.initState();
    Future.microtask(() async {
      try {
        await ref.read(componentRepositoryProvider).ensureSeeded();
      } catch (_) {
        // Retried on next open.
      }
    });
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  int? _currentOdometer(Vehicle vehicle) {
    final value = vehicle.displayOdometer.round();
    return value > 0 ? value : null;
  }

  Future<void> _openCatalog(Vehicle vehicle, VehicleSnapshot snapshot) async {
    await showFormDialog(
      context: context,
      title: 'Tambah dari katalog',
      builder: (_) => _CatalogSheet(
        vehicle: vehicle,
        snapshot: snapshot,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final vehicles = ref.watch(vehiclesProvider).vehicles ?? const <Vehicle>[];
    final vehicle = vehicles.where((item) => item.id == widget.vehicleId).firstOrNull;
    final componentsAsync = ref.watch(vehicleComponentsProvider(widget.vehicleId));
    final spec = ref.watch(vehicleSpecProvider(widget.vehicleId)).value;
    if (vehicle == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Komponen')),
        body: const Center(child: Text('Kendaraan tidak ditemukan.')),
      );
    }
    final snapshot = vehicleSnapshot(vehicle, spec);
    final currentOdometer = _currentOdometer(vehicle);
    final all = componentsAsync.value ?? const <VehicleComponent>[];
    final categories = <String>{for (final item in all) item.category}.toList()
      ..sort();
    final query = _search.text.trim().toLowerCase();
    final dueById = {
      for (final component in all)
        component.id: computeComponentDue(
          component,
          currentOdometer: currentOdometer,
          now: DateTime.now(),
        ),
    };
    final filtered = all.where((component) {
      if (_category != 'Semua' && component.category != _category) return false;
      if (query.isEmpty) return true;
      return [
        component.name,
        component.category,
        component.brand ?? '',
        component.model ?? '',
        component.partNumber ?? '',
      ].any((value) => value.toLowerCase().contains(query));
    }).toList();
    filtered.sort((a, b) {
      if (_sortByUrgency) {
        final byDue = compareComponentUrgency(dueById[a.id]!, dueById[b.id]!);
        if (byDue != 0) return byDue;
      }
      return a.name.toLowerCase().compareTo(b.name.toLowerCase());
    });

    return Scaffold(
      appBar: AppBar(
        title: Text('Komponen ${vehicle.name}'),
        actions: [
          IconButton(
            tooltip: isCar(vehicle) ? 'Mobil' : 'Motor',
            onPressed: null,
            icon: Icon(
              isCar(vehicle) ? Icons.directions_car_outlined : Icons.two_wheeler_outlined,
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              MotoSpacing.screen,
              MotoSpacing.md,
              MotoSpacing.screen,
              MotoSpacing.sm,
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: PillButton(
                        label: 'Dari Katalog',
                        icon: Icons.grid_view_rounded,
                        onPressed: () => _openCatalog(vehicle, snapshot),
                      ),
                    ),
                    const SizedBox(width: MotoSpacing.sm),
                    Expanded(
                      child: PillButton(
                        label: 'Custom',
                        outlined: true,
                        icon: Icons.add_rounded,
                        onPressed: () => context.push(
                          '/vehicle/${widget.vehicleId}/components/new',
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: MotoSpacing.md),
                TextField(
                  controller: _search,
                  decoration: const InputDecoration(
                    hintText: 'Cari komponen, merek, atau part number',
                    prefixIcon: Icon(Icons.search_rounded),
                  ),
                  onChanged: (_) => setState(() {}),
                ),
                const SizedBox(height: MotoSpacing.sm),
                Row(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            for (final category in ['Semua', ...categories])
                              Padding(
                                padding: const EdgeInsets.only(
                                  right: MotoSpacing.sm,
                                ),
                                child: ChoiceChip(
                                  label: Text(category),
                                  selected: _category == category,
                                  onSelected: (_) =>
                                      setState(() => _category = category),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: _sortByUrgency
                          ? 'Urut urgensi'
                          : 'Urut nama',
                      onPressed: () => setState(
                        () => _sortByUrgency = !_sortByUrgency,
                      ),
                      icon: Icon(
                        _sortByUrgency
                            ? Icons.sort_rounded
                            : Icons.sort_by_alpha_rounded,
                      ),
                    ),
                    IconButton(
                      tooltip: _gridView ? 'Tampilan daftar' : 'Tampilan grid',
                      onPressed: () => setState(() => _gridView = !_gridView),
                      icon: Icon(
                        _gridView
                            ? Icons.view_list_rounded
                            : Icons.grid_view_rounded,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: componentsAsync.isLoading && all.isEmpty
                ? const ListSkeleton(count: 3)
                : all.isEmpty
                ? Center(
                    child: SingleChildScrollView(
                      child: EmptyState(
                        icon: Icons.build_circle_outlined,
                        title: 'Belum ada komponen',
                        message:
                            'Tambahkan komponen yang cocok untuk ${vehicle.name} dari katalog atau buat komponen custom.',
                        actionLabel: 'Tambah dari katalog',
                        onAction: () => _openCatalog(vehicle, snapshot),
                      ),
                    ),
                  )
                : filtered.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(MotoSpacing.screen),
                      child: Text(
                        'Tidak ada komponen yang sesuai filter.',
                        style: MotoType.bodyStyle.copyWith(
                          color: tokens.textSecondary,
                        ),
                      ),
                    ),
                  )
                : _gridView
                ? GridView.builder(
                    padding: const EdgeInsets.fromLTRB(
                      MotoSpacing.screen,
                      MotoSpacing.xs,
                      MotoSpacing.screen,
                      MotoSpacing.xxxl,
                    ),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: MotoSpacing.md,
                          mainAxisSpacing: MotoSpacing.md,
                          childAspectRatio: 0.70,
                        ),
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final component = filtered[index];
                      return ComponentCard(
                        component: component,
                        due: dueById[component.id]!,
                        compact: true,
                        onTap: () => context.push(
                          '/vehicle/${widget.vehicleId}/components/${component.id}',
                        ),
                      );
                    },
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(
                      MotoSpacing.screen,
                      MotoSpacing.xs,
                      MotoSpacing.screen,
                      MotoSpacing.xxxl,
                    ),
                    itemCount: filtered.length,
                    separatorBuilder: (_, _) =>
                        const SizedBox(height: MotoSpacing.md),
                    itemBuilder: (context, index) {
                      final component = filtered[index];
                      return ComponentCard(
                        component: component,
                        due: dueById[component.id]!,
                        onTap: () => context.push(
                          '/vehicle/${widget.vehicleId}/components/${component.id}',
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

bool isCar(Vehicle vehicle) => vehicle.vehicleType == 'car';

/// Component card used for both grid and list views.
class ComponentCard extends StatelessWidget {
  const ComponentCard({
    super.key,
    required this.component,
    required this.due,
    this.compact = false,
    this.onTap,
  });

  final VehicleComponent component;
  final ComponentDue due;
  final bool compact;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final dueColor = componentDueColor(context, due.status);
    final conditionColor = componentConditionColor(context, component.condition);
    final icon = Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: tokens.surfaceAlt,
        borderRadius: BorderRadius.circular(MotoDims.controlRadius),
      ),
      child: component.imagePath != null && component.imagePath!.isNotEmpty
          ? ClipRRect(
              borderRadius: BorderRadius.circular(MotoDims.controlRadius),
              child: Image.asset(
                component.imagePath!,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => Icon(
                  componentIconFor(component.iconKey),
                  color: tokens.textSecondary,
                ),
              ),
            )
          : Icon(
              componentIconFor(component.iconKey),
              color: tokens.textSecondary,
            ),
    );
    final nextInfo = [
      if (due.nextDate != null) 'Tanggal ${due.nextDate}',
      if (due.nextOdometer != null)
        'Km ${due.nextOdometer}',
    ];
    return MotoCard(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.all(compact ? MotoSpacing.md : MotoSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                icon,
                const Spacer(),
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: dueColor.withValues(alpha: 0.14),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    componentDueIcon(due.status),
                    size: 16,
                    color: dueColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: MotoSpacing.sm),
            Text(
              component.name,
              style: MotoType.cardTitle.copyWith(color: tokens.textPrimary),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 2),
            Text(
              component.category,
              style: MotoType.captionStyle.copyWith(
                color: tokens.textSecondary,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: MotoSpacing.sm),
            Row(
              children: [
                Icon(componentConditionIcon(component.condition), size: 13, color: conditionColor),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    componentConditionLabel(component.condition),
                    style: MotoType.captionStyle.copyWith(
                      color: conditionColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: MotoSpacing.xs),
            Text(
              componentDueSummary(due),
              style: MotoType.captionStyle.copyWith(
                color: due.status == 'ok'
                    ? tokens.textSecondary
                    : dueColor,
                fontWeight: FontWeight.w600,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            if (!compact && nextInfo.isNotEmpty) ...[
              const SizedBox(height: MotoSpacing.xs),
              Text(
                nextInfo.join(' · '),
                style: MotoType.captionStyle.copyWith(
                  color: tokens.textSecondary,
                ),
              ),
            ],
            if (!compact) ...[
              const SizedBox(height: MotoSpacing.sm),
              Text(
                componentDueLabel(due.status),
                style: MotoType.captionStyle.copyWith(
                  color: dueColor,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _CatalogSheet extends ConsumerWidget {
  const _CatalogSheet({required this.vehicle, required this.snapshot});

  final Vehicle vehicle;
  final VehicleSnapshot snapshot;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tokens = context.tokens;
    final catalogAsync = ref.watch(componentCatalogProvider);
    final existing = ref.watch(vehicleComponentsProvider(vehicle.id)).value ??
        const <VehicleComponent>[];
    final existingCatalogIds = {
      for (final item in existing)
        if (item.catalogId != null) item.catalogId!,
    };
    final catalog = catalogAsync.value ?? const <ComponentCatalogItem>[];
    final compatible = compatibleCatalogFor(catalog, snapshot).where((item) {
      if (item.isCustom) return false;
      return !existingCatalogIds.contains(item.id);
    }).toList();

    if (catalogAsync.isLoading && catalog.isEmpty) {
      return const ListSkeleton(count: 3);
    }
    if (compatible.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: MotoSpacing.lg),
        child: Text(
          'Semua komponen katalog yang cocok untuk ${vehicle.name} sudah ditambahkan.',
          style: MotoType.bodyStyle.copyWith(color: tokens.textSecondary),
        ),
      );
    }
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.6,
      ),
      child: ListView.separated(
        shrinkWrap: true,
        itemCount: compatible.length,
        separatorBuilder: (_, _) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = compatible[index];
          return ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(
              componentIconFor(item.iconKey),
              color: tokens.textSecondary,
            ),
            title: Text(item.name),
            subtitle: Text(
              [
                item.category,
                if (item.defaultIntervalKm != null)
                  '${item.defaultIntervalKm} km',
                if (item.defaultIntervalMonths != null)
                  '${item.defaultIntervalMonths} bulan',
              ].join(' · '),
            ),
            trailing: IconButton(
              tooltip: 'Tambahkan',
              icon: const Icon(Icons.add_circle_outline_rounded),
              onPressed: () async {
                try {
                  await ref
                      .read(componentRepositoryProvider)
                      .addFromCatalog(vehicleId: vehicle.id, item: item);
                  if (context.mounted) {
                    Navigator.of(context).pop();
                    showSnack(context, '${item.name} ditambahkan');
                  }
                } catch (_) {
                  if (context.mounted) {
                    showSnack(context, 'Gagal menambahkan komponen');
                  }
                }
              },
            ),
            onTap: () async {
              try {
                await ref
                    .read(componentRepositoryProvider)
                    .addFromCatalog(vehicleId: vehicle.id, item: item);
                if (context.mounted) {
                  Navigator.of(context).pop();
                  showSnack(context, '${item.name} ditambahkan');
                }
              } catch (_) {
                if (context.mounted) {
                  showSnack(context, 'Gagal menambahkan komponen');
                }
              }
            },
          );
        },
      ),
    );
  }
}
