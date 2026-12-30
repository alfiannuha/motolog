import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'ui.dart';

/// Tap wrapper: scales to 0.97 for 100ms and triggers light haptic.
class Pressable extends StatefulWidget {
  const Pressable({
    super.key,
    required this.child,
    this.onTap,
    this.borderRadius,
  });

  final Widget child;
  final VoidCallback? onTap;
  final BorderRadius? borderRadius;

  @override
  State<Pressable> createState() => _PressableState();
}

class _PressableState extends State<Pressable> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final duration = context.motionFast;
    return AnimatedScale(
      scale: _pressed ? 0.97 : 1,
      duration: duration,
      curve: MotoMotion.standardCurve,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          borderRadius: widget.borderRadius,
          onTap: widget.onTap == null
              ? null
              : () {
                  HapticFeedback.lightImpact();
                  widget.onTap!();
                },
          onHighlightChanged: (value) {
            if (mounted && _pressed != value) {
              setState(() => _pressed = value);
            }
          },
          child: widget.child,
        ),
      ),
    );
  }
}

class MotoCard extends StatelessWidget {
  const MotoCard({super.key, required this.child, this.padding, this.onTap});

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(MotoDims.cardRadius);
    final body = padding == null
        ? child
        : Padding(padding: padding!, child: child);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: onTap == null
          ? body
          : Pressable(onTap: onTap, borderRadius: radius, child: body),
    );
  }
}

class PillButton extends StatelessWidget {
  const PillButton({
    super.key,
    required this.label,
    this.onPressed,
    this.icon,
    this.outlined = false,
    this.loading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool outlined;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    final effectiveOnPressed = loading ? null : onPressed;
    final labelWidget = AnimatedSwitcher(
      duration: context.motionFast,
      child: loading
          ? const SizedBox(
              key: ValueKey('loading'),
              width: 18,
              height: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : Text(
              label,
              key: const ValueKey('label'),
              textAlign: TextAlign.center,
            ),
    );
    final iconData = icon;
    if (outlined) {
      return iconData == null
          ? OutlinedButton(onPressed: effectiveOnPressed, child: labelWidget)
          : OutlinedButton.icon(
              onPressed: effectiveOnPressed,
              icon: Icon(iconData, size: MotoDims.iconRegular),
              label: labelWidget,
            );
    }
    return iconData == null
        ? FilledButton(onPressed: effectiveOnPressed, child: labelWidget)
        : FilledButton.icon(
            onPressed: effectiveOnPressed,
            icon: Icon(iconData, size: MotoDims.iconRegular),
            label: labelWidget,
          );
  }
}

/// Subtle repeating halo used for warning/recording emphasis.
class PulseRing extends StatefulWidget {
  const PulseRing({super.key, required this.child, required this.color});

  final Widget child;
  final Color color;

  @override
  State<PulseRing> createState() => _PulseRingState();
}

class _PulseRingState extends State<PulseRing>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (context.motionDisabled) {
      if (_controller.isAnimating) _controller.stop();
      _controller.value = 0;
    } else if (!_controller.isAnimating) {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (context.motionDisabled) {
      return Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: widget.color.withValues(alpha: 0.35)),
            ),
          ),
          widget.child,
        ],
      );
    }
    return Stack(
      alignment: Alignment.center,
      children: [
        AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            final t = Curves.easeOut.transform(_controller.value);
            return Transform.scale(
              scale: 1 + 0.5 * t,
              child: Opacity(
                opacity: 0.45 * (1 - t),
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: widget.color,
                  ),
                ),
              ),
            );
          },
        ),
        widget.child,
      ],
    );
  }
}

class MotoSegmentedControl extends StatelessWidget {
  const MotoSegmentedControl({
    super.key,
    required this.labels,
    required this.selectedIndex,
    required this.onChanged,
  }) : assert(labels.length > 0);

  final List<String> labels;
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final index = selectedIndex.clamp(0, labels.length - 1);
    final motion = context.motionStandard;
    return Material(
      color: tokens.surfaceAlt,
      shape: const StadiumBorder(),
      clipBehavior: Clip.antiAlias,
      child: SizedBox(
        height: MotoDims.minTouch,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final segmentWidth = constraints.maxWidth / labels.length;
            return Stack(
              children: [
                AnimatedPositioned(
                  duration: motion,
                  curve: Curves.easeOutCubic,
                  left: segmentWidth * index,
                  top: 0,
                  bottom: 0,
                  width: segmentWidth,
                  child: Padding(
                    padding: const EdgeInsets.all(MotoSpacing.xs),
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: tokens.surface,
                        borderRadius: BorderRadius.circular(
                          MotoDims.pillRadius,
                        ),
                        border: Border.all(color: tokens.outline),
                      ),
                    ),
                  ),
                ),
                Row(
                  children: [
                    for (var i = 0; i < labels.length; i++)
                      Expanded(
                        child: Semantics(
                          button: true,
                          selected: i == index,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(
                              MotoDims.pillRadius,
                            ),
                            onTap: () => onChanged(i),
                            child: Center(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: MotoSpacing.xs,
                                ),
                                child: Text(
                                  labels[i],
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: i == index
                                        ? tokens.textPrimary
                                        : tokens.textSecondary,
                                    fontSize: MotoType.body,
                                    fontWeight: i == index
                                        ? FontWeight.w700
                                        : FontWeight.w500,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class SkeletonBox extends StatefulWidget {
  const SkeletonBox({
    super.key,
    this.width,
    this.height = MotoSpacing.md,
    this.radius,
  });

  final double? width;
  final double height;
  final double? radius;

  @override
  State<SkeletonBox> createState() => _SkeletonBoxState();
}

class _SkeletonBoxState extends State<SkeletonBox>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1200),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (context.motionDisabled) {
      if (_controller.isAnimating) _controller.stop();
      _controller.value = 0;
    } else if (!_controller.isAnimating) {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final base = tokens.surfaceAlt;
    final radius = widget.radius ?? MotoDims.controlRadius;
    Widget box(Color color) => Container(
      width: widget.width,
      height: widget.height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
    if (context.motionDisabled) return box(base);

    final highlight = Theme.of(context).brightness == Brightness.dark
        ? Color.lerp(base, tokens.textPrimary, 0.12)!
        : Color.lerp(base, tokens.surface, 0.6)!;
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final slide = _controller.value * 2 - 1;
        return ShaderMask(
          blendMode: BlendMode.srcIn,
          shaderCallback: (bounds) => LinearGradient(
            colors: [base, highlight, base],
            stops: const [0.35, 0.5, 0.65],
            begin: Alignment(slide * 2 - 1, 0),
            end: Alignment(slide * 2 + 1, 0),
          ).createShader(bounds),
          child: box(tokens.textPrimary),
        );
      },
    );
  }
}

class SosPillButton extends StatelessWidget {
  const SosPillButton({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      button: true,
      label: 'SOS — bantuan darurat',
      child: Padding(
        padding: const EdgeInsets.only(right: MotoSpacing.md),
        child: Pressable(
          onTap: onTap,
          borderRadius: BorderRadius.circular(MotoDims.pillRadius),
          child: Container(
            height: 40,
            padding: const EdgeInsets.symmetric(horizontal: MotoSpacing.md),
            decoration: BoxDecoration(
              color: tokens.statusOverdue.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(MotoDims.pillRadius),
              border: Border.all(
                color: tokens.statusOverdue.withValues(alpha: 0.5),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.sos_rounded, size: 18, color: tokens.statusOverdue),
                const SizedBox(width: MotoSpacing.xs),
                Text(
                  'SOS',
                  style: MotoType.captionStyle.copyWith(
                    color: tokens.statusOverdue,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Small inline indicator shown on cards whose local change is not synced yet.
class SyncStatusBadge extends StatelessWidget {
  const SyncStatusBadge({super.key, required this.conflict});

  final bool conflict;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final color = conflict ? tokens.statusOverdue : tokens.textMuted;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          conflict ? Icons.sync_problem_rounded : Icons.cloud_upload_outlined,
          size: 13,
          color: color,
        ),
        const SizedBox(width: 4),
        Text(
          conflict ? 'Gagal sinkron' : 'Menunggu sinkron',
          style: MotoType.captionStyle.copyWith(
            color: color,
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: MotoType.sectionHeading.copyWith(color: tokens.textPrimary),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        if (actionLabel != null && onAction != null)
          TextButton(
            onPressed: onAction,
            style: TextButton.styleFrom(
              foregroundColor: tokens.accent,
              visualDensity: VisualDensity.compact,
              padding: const EdgeInsets.symmetric(horizontal: MotoSpacing.sm),
              minimumSize: const Size(MotoDims.minTouch, 36),
            ),
            child: Text(
              actionLabel!,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
      ],
    );
  }
}

class StatTile extends StatelessWidget {
  const StatTile({
    super.key,
    required this.label,
    required this.value,
    this.unit,
    this.emphasized = false,
  });

  final String label;
  final String value;
  final String? unit;
  final bool emphasized;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: MotoType.captionStyle.copyWith(color: tokens.textSecondary),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: MotoSpacing.xs),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                value,
                style:
                    (emphasized ? MotoType.statStyle : MotoType.statSmallStyle)
                        .copyWith(color: tokens.textPrimary),
                maxLines: 1,
              ),
              if (unit != null) ...[
                const SizedBox(width: 3),
                Text(
                  unit!,
                  style: MotoType.captionStyle.copyWith(
                    color: tokens.textSecondary,
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: MotoSpacing.xxl,
        vertical: MotoSpacing.xxxl,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: tokens.surfaceAlt,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              size: MotoDims.iconLarge,
              color: tokens.textSecondary,
            ),
          ),
          const SizedBox(height: MotoSpacing.lg),
          Text(
            title,
            textAlign: TextAlign.center,
            style: MotoType.sectionHeading.copyWith(color: tokens.textPrimary),
          ),
          const SizedBox(height: MotoSpacing.sm),
          Text(
            message,
            textAlign: TextAlign.center,
            style: MotoType.bodyStyle.copyWith(color: tokens.textSecondary),
          ),
          if (actionLabel != null && onAction != null) ...[
            const SizedBox(height: MotoSpacing.xl),
            PillButton(label: actionLabel!, onPressed: onAction),
          ],
        ],
      ),
    );
  }
}

/// Placeholder cards shown while a screen loads its first data.
class ListSkeleton extends StatelessWidget {
  const ListSkeleton({super.key, this.count = 3, this.padding});

  final int count;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return ListView.separated(
      padding:
          padding ??
          const EdgeInsets.fromLTRB(
            MotoSpacing.screen,
            MotoSpacing.md,
            MotoSpacing.screen,
            MotoSpacing.xxxl,
          ),
      itemCount: count,
      separatorBuilder: (_, _) => const SizedBox(height: MotoSpacing.md),
      itemBuilder: (_, _) => Container(
        padding: const EdgeInsets.all(MotoSpacing.lg),
        decoration: BoxDecoration(
          color: tokens.surface,
          borderRadius: BorderRadius.circular(MotoDims.cardRadius),
          border: Border.all(color: tokens.outline),
        ),
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                SkeletonBox(width: 44, height: 44, radius: 22),
                SizedBox(width: MotoSpacing.md),
                Expanded(child: SkeletonBox(height: 16)),
              ],
            ),
            SizedBox(height: MotoSpacing.lg),
            SkeletonBox(width: 160, height: 28, radius: 8),
          ],
        ),
      ),
    );
  }
}

/// Fade + 12px rise, staggered 40ms, first 8 items only, plays on first build.
class EntranceItem extends StatefulWidget {
  const EntranceItem({super.key, required this.index, required this.child});

  final int index;
  final Widget child;

  @override
  State<EntranceItem> createState() => _EntranceItemState();
}

class _EntranceItemState extends State<EntranceItem>
    with SingleTickerProviderStateMixin {
  static const _rise = 12.0;
  static const _fadeMs = 260.0;
  static const _staggerMs = 40.0;
  static const _maxStaggered = 8;

  AnimationController? _controller;
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (widget.index >= _maxStaggered || context.motionDisabled) return;
    final delay = widget.index * _staggerMs;
    final controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: (_fadeMs + delay).round()),
    );
    _controller = controller;
    controller.forward();
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller;
    if (controller == null) return widget.child;
    final delay = widget.index * _staggerMs;
    final total = _fadeMs + delay;
    return AnimatedBuilder(
      animation: controller,
      child: widget.child,
      builder: (context, child) {
        final elapsed = controller.value * total;
        final t = ((elapsed - delay) / _fadeMs).clamp(0.0, 1.0);
        final curved = Curves.easeOutCubic.transform(t);
        return Opacity(
          opacity: curved,
          child: Transform.translate(
            offset: Offset(0, _rise * (1 - curved)),
            child: child,
          ),
        );
      },
    );
  }
}

/// Odometer that rolls to [value] over 600ms. Respects reduced motion.
class AnimatedOdometer extends ImplicitlyAnimatedWidget {
  const AnimatedOdometer({
    super.key,
    required this.value,
    required this.style,
    this.suffix,
    this.suffixStyle,
  }) : super(duration: const Duration(milliseconds: 600), curve: Curves.easeOutCubic);

  final double value;
  final TextStyle style;
  final String? suffix;
  final TextStyle? suffixStyle;

  @override
  ImplicitlyAnimatedWidgetState<AnimatedOdometer> createState() => _AnimatedOdometerState();
}

class _AnimatedOdometerState extends AnimatedWidgetBaseState<AnimatedOdometer> {
  Tween<double>? _tween;
  double _last = 0;

  @override
  void forEachTween(TweenVisitor<dynamic> visitor) {
    _tween = visitor(
      _tween,
      widget.value,
      (dynamic value) => Tween<double>(begin: _last),
    ) as Tween<double>?;
  }

  @override
  void didUpdateWidget(covariant AnimatedOdometer oldWidget) {
    _last = _tween?.evaluate(animation) ?? oldWidget.value;
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    final value = (context.motionDisabled ? widget.value : (_tween?.evaluate(animation) ?? widget.value));
    final decimals = widget.value == widget.value.roundToDouble() ? 0 : 1;
    final text = _format(value, decimals);
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        Text(text, style: widget.style),
        if (widget.suffix != null) ...[
          const SizedBox(width: MotoSpacing.sm),
          Text(widget.suffix!, style: widget.suffixStyle ?? widget.style),
        ],
      ],
    );
  }

  static String _format(num value, int decimals) {
    final fixed = value.toStringAsFixed(decimals);
    final parts = fixed.split('.');
    final grouped = parts[0].replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
      (m) => '${m[1]}.',
    );
    if (parts.length == 2 && decimals > 0) return '$grouped,${parts[1]}';
    return grouped;
  }
}

/// Pulses [child] opacity gently twice (overdue hint). Runs once on mount.
class OverduePulse extends StatefulWidget {
  const OverduePulse({super.key, required this.active, required this.child});

  final bool active;
  final Widget child;

  @override
  State<OverduePulse> createState() => _OverduePulseState();
}

class _OverduePulseState extends State<OverduePulse>
    with SingleTickerProviderStateMixin {
  AnimationController? _controller;

  @override
  void initState() {
    super.initState();
    _schedule();
  }

  @override
  void didUpdateWidget(covariant OverduePulse oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.active && !oldWidget.active) _schedule();
  }

  void _schedule() {
    if (!widget.active) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !widget.active || context.motionDisabled) return;
      _controller?.dispose();
      final c = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 1200),
      );
      _controller = c;
      c.forward(from: 0);
    });
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = _controller;
    if (!widget.active || context.motionDisabled || c == null) return widget.child;
    final anim = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 0.35), weight: 1),
      TweenSequenceItem(tween: Tween(begin: 0.35, end: 1.0), weight: 1),
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 0.35), weight: 1),
      TweenSequenceItem(tween: Tween(begin: 0.35, end: 1.0), weight: 1),
    ]).animate(CurvedAnimation(parent: c, curve: Curves.easeInOut));
    return FadeTransition(opacity: anim, child: widget.child);
  }
}
