import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../app/app_providers.dart';
import '../features/garage/application/vehicles_provider.dart';
import '../components.dart';
import '../features/documents/application/document_providers.dart';
import '../features/documents/domain/document_status.dart';
import '../features/documents/domain/document_models.dart';
import '../features/documents/presentation/document_ui.dart';
import '../models.dart';
import '../ui.dart';

class DocumentRemindersScreen extends ConsumerStatefulWidget {
  const DocumentRemindersScreen({super.key, this.initialVehicleId});

  final String? initialVehicleId;

  @override
  ConsumerState<DocumentRemindersScreen> createState() =>
      _DocumentRemindersScreenState();
}

class _DocumentRemindersScreenState
    extends ConsumerState<DocumentRemindersScreen> {
  String? _vehicleFilter;

  @override
  void initState() {
    super.initState();
    _vehicleFilter = widget.initialVehicleId;
    Future.microtask(() async {
      try {
        await ref.read(documentRepositoryProvider).ensureSeeded();
      } catch (_) {
        // Seeding is retried on next open; UI still reads cached data.
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final vehicles = ref.watch(vehiclesProvider).vehicles ?? const <Vehicle>[];
    final vehicleNames = {for (final vehicle in vehicles) vehicle.id: vehicle.name};
    final selected = _vehicleFilter != null &&
            vehicles.any((vehicle) => vehicle.id == _vehicleFilter)
        ? _vehicleFilter
        : null;
    final summaries = ref.watch(documentSummariesProvider(selected));
    final types = ref.watch(documentTypesProvider).value ?? const <DocumentType>[];
    final typeById = {for (final type in types) type.id: type};

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pengingat Dokumen'),
        actions: [
          IconButton(
            tooltip: 'Tipe dokumen',
            onPressed: () => context.push('/documents/types'),
            icon: const Icon(Icons.category_outlined),
          ),
        ],
      ),
      floatingActionButton: vehicles.isEmpty
          ? null
          : FloatingActionButton.extended(
              onPressed: () => context.push(
                '/documents/new'
                '${selected == null ? '' : '?vehicleId=$selected'}',
              ),
              icon: const Icon(Icons.add_rounded),
              label: const Text('Tambah'),
            ),
      body: vehicles.isEmpty
          ? Center(
              child: EmptyState(
                icon: Icons.two_wheeler_outlined,
                title: 'Belum ada kendaraan',
                message:
                    'Tambahkan kendaraan di Garasi untuk mulai memantau masa berlaku dokumen.',
                actionLabel: 'Buka Garasi',
                onAction: () => context.go('/garage'),
              ),
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(
                MotoSpacing.screen,
                MotoSpacing.md,
                MotoSpacing.screen,
                96,
              ),
              children: [
                if (vehicles.length > 1)
                  Padding(
                    padding: const EdgeInsets.only(bottom: MotoSpacing.md),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(right: MotoSpacing.sm),
                            child: ChoiceChip(
                              label: const Text('Semua kendaraan'),
                              selected: selected == null,
                              onSelected: (_) =>
                                  setState(() => _vehicleFilter = null),
                            ),
                          ),
                          for (final vehicle in vehicles)
                            Padding(
                              padding:
                                  const EdgeInsets.only(right: MotoSpacing.sm),
                              child: ChoiceChip(
                                label: Text(vehicle.name),
                                selected: selected == vehicle.id,
                                onSelected: (_) =>
                                    setState(() => _vehicleFilter = vehicle.id),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                summaries.when(
                  loading: () => const ListSkeleton(count: 3),
                  error: (_, _) =>
                      const ErrorBox(message: 'Gagal memuat dokumen.'),
                  data: (items) {
                    if (items.isEmpty) {
                      return EmptyState(
                        icon: Icons.folder_open_rounded,
                        title: 'Belum ada dokumen',
                        message:
                            'Catat STNK, SIM, asuransi, atau dokumen lain agar masa berlakunya terpantau.',
                        actionLabel: 'Tambah dokumen',
                        onAction: () => context.push(
                          '/documents/new'
                          '${selected == null ? '' : '?vehicleId=$selected'}',
                        ),
                      );
                    }
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(bottom: MotoSpacing.sm),
                          child: Text(
                            '${items.length} dokumen · diurutkan berdasarkan urgensi',
                            style: MotoType.captionStyle.copyWith(
                              color: context.tokens.textSecondary,
                            ),
                          ),
                        ),
                        for (final summary in items) ...[
                          DocumentReminderCard(
                            summary: summary,
                            vehicleName: vehicleNames[summary.document.vehicleId],
                            typeName: typeById[summary.document.typeId]?.name,
                            onTap: () =>
                                context.push('/documents/${summary.document.id}'),
                          ),
                          const SizedBox(height: MotoSpacing.md),
                        ],
                      ],
                    );
                  },
                ),
              ],
            ),
    );
  }
}

/// Clean, information-dense reminder card. Status is conveyed by icon, label
/// and color — never color alone.
class DocumentReminderCard extends StatelessWidget {
  const DocumentReminderCard({
    super.key,
    required this.summary,
    this.vehicleName,
    this.typeName,
    this.onTap,
  });

  final DocumentSummary summary;
  final String? vehicleName;
  final String? typeName;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final document = summary.document;
    final status = summary.status;
    final color = documentStatusColor(context, status);
    final reminder = summary.nextReminder;
    final subtitle = [
      if (vehicleName != null && vehicleName!.isNotEmpty) vehicleName!,
      if (typeName != null && typeName!.isNotEmpty) typeName!,
    ].join(' · ');

    return MotoCard(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(MotoSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(MotoDims.controlRadius),
                  ),
                  child: Icon(
                    documentStatusIcon(status),
                    color: color,
                    size: MotoDims.iconRegular,
                  ),
                ),
                const SizedBox(width: MotoSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        document.name,
                        style: MotoType.cardTitle.copyWith(
                          color: tokens.textPrimary,
                          fontSize: MotoType.title,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (subtitle.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Text(
                          subtitle,
                          style: MotoType.captionStyle.copyWith(
                            color: tokens.textSecondary,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: MotoSpacing.sm),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: MotoSpacing.sm,
                    vertical: MotoSpacing.xs,
                  ),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(MotoDims.pillRadius),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        documentStatusIcon(status),
                        size: MotoDims.iconSmall,
                        color: color,
                      ),
                      const SizedBox(width: MotoSpacing.xs),
                      Text(
                        status.label,
                        style: MotoType.captionStyle.copyWith(
                          color: color,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: MotoSpacing.md),
            Text(
              documentDaysLabel(summary),
              style: MotoType.statSmallStyle.copyWith(color: color),
            ),
            const SizedBox(height: MotoSpacing.sm),
            _InfoRow(
              icon: Icons.event_outlined,
              text: document.expirationDate == null
                  ? 'Tanggal berlaku belum diisi'
                  : 'Berlaku s.d. ${document.expirationDate}',
            ),
            const SizedBox(height: MotoSpacing.xs),
            _InfoRow(
              icon: Icons.notifications_none_rounded,
              text:
                  'Pengingat berikutnya: '
                  '${reminder == null ? '-' : '${nextReminderLabel(reminder)} (${reminderKindLabel(reminder.kind)})'}',
            ),
            if (summary.actionLabel.isNotEmpty) ...[
              const SizedBox(height: MotoSpacing.md),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      summary.actionLabel,
                      style: MotoType.captionStyle.copyWith(
                        color: status == DocumentStatus.active
                            ? tokens.textSecondary
                            : tokens.accent,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Icon(
                    Icons.chevron_right_rounded,
                    color: tokens.textMuted,
                    size: MotoDims.iconRegular,
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Row(
      children: [
        Icon(icon, size: 15, color: tokens.textSecondary),
        const SizedBox(width: MotoSpacing.sm),
        Expanded(
          child: Text(
            text,
            style: MotoType.captionStyle.copyWith(color: tokens.textSecondary),
          ),
        ),
      ],
    );
  }
}
