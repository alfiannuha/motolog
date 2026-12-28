import 'package:flutter/material.dart';

import '../components.dart';
import '../logic/nearby.dart';
import '../logic/troubleshooting.dart';
import '../ui.dart';
import 'nearby_screen.dart';
import 'sos_screen.dart';

const _flowIcons = {
  'wont_start': Icons.key_off_rounded,
  'battery': Icons.battery_alert_rounded,
  'flat_tire': Icons.tire_repair_rounded,
  'overheating': Icons.local_fire_department_rounded,
  'out_of_fuel': Icons.local_gas_station_rounded,
  'engine_stops': Icons.power_settings_new_rounded,
  'unusual_noise': Icons.graphic_eq_rounded,
  'other': Icons.help_outline_rounded,
};

String _recommendedLabel(NearbyCategory category) => switch (category) {
  NearbyCategory.workshop => 'Cari bengkel terdekat',
  NearbyCategory.tireShop => 'Cari tambal ban terdekat',
  NearbyCategory.fuelStation => 'Cari SPBU terdekat',
  NearbyCategory.restArea => 'Cari rest area terdekat',
};

class TroubleshootingScreen extends StatefulWidget {
  const TroubleshootingScreen({super.key, this.transmission});

  final String? transmission;

  @override
  State<TroubleshootingScreen> createState() => _TroubleshootingScreenState();
}

class _TroubleshootingScreenState extends State<TroubleshootingScreen> {
  late final List<TroubleshootingFlow> _flows = buildTroubleshootingFlows(
    transmission: widget.transmission,
  );

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Scaffold(
      appBar: AppBar(title: const Text('Panduan Darurat')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          MotoSpacing.screen,
          MotoSpacing.xs,
          MotoSpacing.screen,
          MotoSpacing.xxxl,
        ),
        children: [
          MotoCard(
            child: Padding(
              padding: const EdgeInsets.all(MotoSpacing.lg),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.health_and_safety_outlined,
                    color: tokens.statusWarning,
                  ),
                  const SizedBox(width: MotoSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Utamakan keselamatan',
                          style: MotoType.cardTitle.copyWith(
                            color: tokens.textPrimary,
                          ),
                        ),
                        const SizedBox(height: MotoSpacing.xs),
                        Text(
                          'Menepilah ke tempat aman sebelum memeriksa motor. '
                          'Panduan ini bersifat umum, bukan instruksi spesifik '
                          'model. Untuk api, asap, atau kebocoran bahan bakar, '
                          'jauhi motor dan cari bantuan darurat.',
                          style: MotoType.captionStyle.copyWith(
                            color: tokens.textSecondary,
                          ),
                        ),
                        if (widget.transmission != null) ...[
                          const SizedBox(height: MotoSpacing.sm),
                          Text(
                            widget.transmission == 'manual'
                                ? 'Bahasa panduan disesuaikan untuk motor manual.'
                                : 'Bahasa panduan disesuaikan untuk motor matic.',
                            style: MotoType.captionStyle.copyWith(
                              color: tokens.textMuted,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: MotoSpacing.xl),
          const SectionHeader(title: 'Pilih masalah'),
          const SizedBox(height: MotoSpacing.sm),
          for (var i = 0; i < _flows.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: MotoSpacing.md),
              child: EntranceItem(
                index: i,
                child: MotoCard(
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) =>
                          TroubleshootingWizardScreen(flow: _flows[i]),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(MotoSpacing.lg),
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: tokens.surfaceAlt,
                            borderRadius: BorderRadius.circular(
                              MotoDims.controlRadius,
                            ),
                          ),
                          child: Icon(
                            _flowIcons[_flows[i].id] ?? Icons.build_rounded,
                            color: tokens.accent,
                          ),
                        ),
                        const SizedBox(width: MotoSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _flows[i].title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: MotoType.cardTitle.copyWith(
                                  color: tokens.textPrimary,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                _flows[i].subtitle,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: MotoType.captionStyle.copyWith(
                                  color: tokens.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.chevron_right_rounded,
                          color: tokens.textMuted,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class TroubleshootingWizardScreen extends StatefulWidget {
  const TroubleshootingWizardScreen({super.key, required this.flow});

  final TroubleshootingFlow flow;

  @override
  State<TroubleshootingWizardScreen> createState() =>
      _TroubleshootingWizardScreenState();
}

class _TroubleshootingWizardScreenState
    extends State<TroubleshootingWizardScreen> {
  int _index = 0;
  bool _hazard = false;
  bool _done = false;

  TroubleshootingFlow get _flow => widget.flow;
  TroubleStep get _step => _flow.steps[_index];

  void _next() {
    if (_index >= _flow.steps.length - 1) {
      setState(() => _done = true);
      return;
    }
    setState(() => _index += 1);
  }

  void _back() {
    if (_index == 0) return;
    setState(() => _index -= 1);
  }

  void _restart() {
    setState(() {
      _index = 0;
      _hazard = false;
      _done = false;
    });
  }

  void _openNearby(NearbyCategory category) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => NearbyPlacesScreen(category: category)),
    );
  }

  void _openSos() {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => const SosScreen()));
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Scaffold(
      appBar: AppBar(
        title: Text(_flow.title),
        actions: [
          if (!_done && (_index > 0 || _hazard))
            TextButton(onPressed: _restart, child: const Text('Ulangi')),
        ],
      ),
      body: SafeArea(
        top: false,
        child: AnimatedSwitcher(
          duration: context.motionStandard,
          switchInCurve: Curves.easeOutCubic,
          switchOutCurve: Curves.easeInCubic,
          child: _hazard
              ? _buildHazard(tokens)
              : _done
              ? _buildCompletion(tokens)
              : _buildSteps(tokens),
        ),
      ),
    );
  }

  Widget _buildSteps(MotoLogTokens tokens) {
    final total = _flow.steps.length;
    final progress = (_index + 1) / total;
    return ListView(
      key: ValueKey('step-$_index'),
      padding: const EdgeInsets.fromLTRB(
        MotoSpacing.screen,
        MotoSpacing.sm,
        MotoSpacing.screen,
        MotoSpacing.xxl,
      ),
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Langkah ${_index + 1} dari $total',
                style: MotoType.captionStyle.copyWith(
                  color: tokens.textSecondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Text(
              '${(progress * 100).round()}%',
              style: MotoType.captionStyle.copyWith(color: tokens.accent),
            ),
          ],
        ),
        const SizedBox(height: MotoSpacing.sm),
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: progress),
          duration: context.motionStandard,
          curve: Curves.easeOutCubic,
          builder: (context, value, _) => ClipRRect(
            borderRadius: BorderRadius.circular(MotoDims.pillRadius),
            child: LinearProgressIndicator(
              value: value,
              minHeight: 6,
              backgroundColor: tokens.surfaceAlt,
              color: tokens.accent,
            ),
          ),
        ),
        const SizedBox(height: MotoSpacing.xl),
        Text(
          _flow.description,
          style: MotoType.bodyStyle.copyWith(color: tokens.textSecondary),
        ),
        const SizedBox(height: MotoSpacing.md),
        MotoCard(
          child: ExpansionTile(
            title: Text(
              'Kemungkinan penyebab',
              style: MotoType.cardTitle.copyWith(color: tokens.textPrimary),
            ),
            iconColor: tokens.textSecondary,
            collapsedIconColor: tokens.textSecondary,
            childrenPadding: const EdgeInsets.fromLTRB(
              MotoSpacing.lg,
              0,
              MotoSpacing.lg,
              MotoSpacing.lg,
            ),
            children: [
              for (final cause in _flow.causes)
                Padding(
                  padding: const EdgeInsets.only(bottom: MotoSpacing.sm),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('•  ', style: TextStyle(color: tokens.accent)),
                      Expanded(
                        child: Text(
                          cause,
                          style: MotoType.captionStyle.copyWith(
                            color: tokens.textSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: MotoSpacing.md),
        _SafetyCard(warnings: _flow.safety),
        const SizedBox(height: MotoSpacing.lg),
        MotoCard(
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(MotoSpacing.lg),
            decoration: BoxDecoration(
              border: Border(left: BorderSide(color: tokens.accent, width: 3)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _step.title,
                  style: MotoType.sectionHeading.copyWith(
                    color: tokens.textPrimary,
                  ),
                ),
                const SizedBox(height: MotoSpacing.sm),
                Text(
                  _step.detail,
                  style: MotoType.bodyStyle.copyWith(
                    color: tokens.textSecondary,
                  ),
                ),
                if (_step.hazardPrompt != null) ...[
                  const SizedBox(height: MotoSpacing.lg),
                  Text(
                    _step.hazardPrompt!,
                    style: MotoType.cardTitle.copyWith(
                      color: tokens.statusWarning,
                    ),
                  ),
                  const SizedBox(height: MotoSpacing.md),
                  Row(
                    children: [
                      Expanded(
                        child: FilledButton(
                          onPressed: () => setState(() => _hazard = true),
                          style: FilledButton.styleFrom(
                            backgroundColor: tokens.statusWarning,
                            foregroundColor: Colors.black,
                          ),
                          child: const Text('Ya'),
                        ),
                      ),
                      const SizedBox(width: MotoSpacing.sm),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: _next,
                          child: const Text('Tidak'),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ),
        const SizedBox(height: MotoSpacing.xl),
        if (_step.hazardPrompt == null)
          Row(
            children: [
              if (_index > 0) ...[
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _back,
                    icon: const Icon(Icons.arrow_back_rounded, size: 18),
                    label: const Text('Kembali'),
                  ),
                ),
                const SizedBox(width: MotoSpacing.sm),
              ],
              Expanded(
                flex: _index > 0 ? 1 : 2,
                child: FilledButton.icon(
                  onPressed: _next,
                  icon: Icon(
                    _index == total - 1
                        ? Icons.check_rounded
                        : Icons.arrow_forward_rounded,
                    size: 18,
                  ),
                  label: Text(_index == total - 1 ? 'Selesai' : 'Lanjut'),
                ),
              ),
            ],
          ),
        if (_step.hazardPrompt == null && _index == 0)
          const SizedBox(height: MotoSpacing.md),
        if (_step.hazardPrompt == null && _index == 0)
          OutlinedButton.icon(
            onPressed: () => _openNearby(_flow.recommended!),
            icon: const Icon(Icons.near_me_rounded, size: 18),
            label: Text(_recommendedLabel(_flow.recommended!)),
          ),
      ],
    );
  }

  Widget _buildHazard(MotoLogTokens tokens) {
    return ListView(
      key: const ValueKey('hazard'),
      padding: const EdgeInsets.all(MotoSpacing.screen),
      children: [
        const SizedBox(height: MotoSpacing.lg),
        Container(
          width: 72,
          height: 72,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: tokens.statusOverdue.withValues(alpha: 0.16),
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.warning_amber_rounded,
            size: 40,
            color: tokens.statusOverdue,
          ),
        ),
        const SizedBox(height: MotoSpacing.lg),
        Text(
          hazardTitle,
          textAlign: TextAlign.center,
          style: MotoType.pageTitle.copyWith(
            color: tokens.textPrimary,
            fontSize: 24,
          ),
        ),
        const SizedBox(height: MotoSpacing.sm),
        Text(
          hazardMessage,
          textAlign: TextAlign.center,
          style: MotoType.bodyStyle.copyWith(color: tokens.textSecondary),
        ),
        const SizedBox(height: MotoSpacing.xl),
        FilledButton.icon(
          onPressed: _openSos,
          style: FilledButton.styleFrom(
            backgroundColor: tokens.statusOverdue,
            foregroundColor: Colors.white,
          ),
          icon: const Icon(Icons.sos_rounded),
          label: const Text('Buka SOS'),
        ),
        const SizedBox(height: MotoSpacing.sm),
        OutlinedButton(
          onPressed: _restart,
          child: const Text('Ulangi panduan'),
        ),
      ],
    );
  }

  Widget _buildCompletion(MotoLogTokens tokens) {
    final recommended = _flow.recommended;
    return ListView(
      key: const ValueKey('done'),
      padding: const EdgeInsets.all(MotoSpacing.screen),
      children: [
        const SizedBox(height: MotoSpacing.lg),
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.6, end: 1),
          duration: context.motionEmphasized,
          curve: Curves.easeOutBack,
          builder: (context, value, child) =>
              Transform.scale(scale: value, child: child),
          child: Container(
            width: 72,
            height: 72,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: tokens.statusHealthy.withValues(alpha: 0.16),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.check_rounded,
              size: 40,
              color: tokens.statusHealthy,
            ),
          ),
        ),
        const SizedBox(height: MotoSpacing.lg),
        Text(
          'Panduan selesai',
          textAlign: TextAlign.center,
          style: MotoType.pageTitle.copyWith(
            color: tokens.textPrimary,
            fontSize: 24,
          ),
        ),
        const SizedBox(height: MotoSpacing.sm),
        Text(
          'Jika masalah belum teratasi, jangan paksa melanjutkan perjalanan. '
          'Cari bantuan terdekat atau hubungi kontak daruratmu.',
          textAlign: TextAlign.center,
          style: MotoType.bodyStyle.copyWith(color: tokens.textSecondary),
        ),
        const SizedBox(height: MotoSpacing.xl),
        if (recommended != null) ...[
          FilledButton.icon(
            onPressed: () => _openNearby(recommended),
            icon: const Icon(Icons.near_me_rounded),
            label: Text(_recommendedLabel(recommended)),
          ),
          const SizedBox(height: MotoSpacing.sm),
        ],
        OutlinedButton.icon(
          onPressed: _openSos,
          icon: const Icon(Icons.sos_rounded),
          label: const Text('Buka SOS & kontak darurat'),
        ),
        const SizedBox(height: MotoSpacing.sm),
        TextButton(onPressed: _restart, child: const Text('Ulangi panduan')),
      ],
    );
  }
}

class _SafetyCard extends StatelessWidget {
  const _SafetyCard({required this.warnings});

  final List<String> warnings;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return MotoCard(
      child: Padding(
        padding: const EdgeInsets.all(MotoSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.warning_amber_rounded,
                  size: 18,
                  color: tokens.statusWarning,
                ),
                const SizedBox(width: MotoSpacing.sm),
                Text(
                  'Peringatan keselamatan',
                  style: MotoType.cardTitle.copyWith(
                    color: tokens.statusWarning,
                  ),
                ),
              ],
            ),
            const SizedBox(height: MotoSpacing.sm),
            for (final warning in warnings)
              Padding(
                padding: const EdgeInsets.only(bottom: MotoSpacing.xs),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('•  ', style: TextStyle(color: tokens.statusWarning)),
                    Expanded(
                      child: Text(
                        warning,
                        style: MotoType.captionStyle.copyWith(
                          color: tokens.textSecondary,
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
