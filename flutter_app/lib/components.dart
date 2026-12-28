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
    final duration = context.motionDuration(const Duration(milliseconds: 100));
    return AnimatedScale(
      scale: _pressed ? 0.97 : 1,
      duration: duration,
      curve: Curves.easeOut,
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
  const MotoCard({
    super.key,
    required this.child,
    this.padding,
    this.onTap,
  });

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
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool outlined;

  @override
  Widget build(BuildContext context) {
    final labelWidget = Text(label, textAlign: TextAlign.center);
    final iconData = icon;
    if (outlined) {
      return iconData == null
          ? OutlinedButton(onPressed: onPressed, child: labelWidget)
          : OutlinedButton.icon(
              onPressed: onPressed,
              icon: Icon(iconData, size: MotoDims.iconRegular),
              label: labelWidget,
            );
    }
    return iconData == null
        ? FilledButton(onPressed: onPressed, child: labelWidget)
        : FilledButton.icon(
            onPressed: onPressed,
            icon: Icon(iconData, size: MotoDims.iconRegular),
            label: labelWidget,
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
    final motion = context.motionDuration(const Duration(milliseconds: 250));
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
                        borderRadius: BorderRadius.circular(MotoDims.pillRadius),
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

/// Fade + 12px rise, staggered 40ms, first 8 items only, plays on first build.
class EntranceItem extends StatefulWidget {
  const EntranceItem({
    super.key,
    required this.index,
    required this.child,
  });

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
