import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../ui.dart';

const _navMotionDuration = Duration(milliseconds: 300);

@immutable
class AnimatedNavDestination {
  const AnimatedNavDestination({required this.label, required this.iconAsset});

  final String label;
  final String iconAsset;
}

/// Renders a monochrome SVG asset tinted by [color].
class SvgNavIcon extends StatelessWidget {
  const SvgNavIcon({
    super.key,
    required this.asset,
    required this.color,
    this.size = MotoDims.iconRegular,
    this.semanticsLabel,
  });

  final String asset;
  final Color color;
  final double size;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      asset,
      width: size,
      height: size,
      colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
      semanticsLabel: semanticsLabel,
      excludeFromSemantics: semanticsLabel == null,
    );
  }
}

class AnimatedNavBar extends StatelessWidget {
  const AnimatedNavBar({
    super.key,
    required this.destinations,
    required this.selectedIndex,
    required this.onSelected,
  });

  final List<AnimatedNavDestination> destinations;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final activeIndex =
        selectedIndex >= 0 && selectedIndex < destinations.length
        ? selectedIndex
        : -1;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: tokens.surface,
        border: Border(top: BorderSide(color: tokens.outline)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Row(
            children: [
              for (var index = 0; index < destinations.length; index++)
                Expanded(
                  child: AnimatedNavItem(
                    key: ValueKey(destinations[index].iconAsset),
                    iconAsset: destinations[index].iconAsset,
                    label: destinations[index].label,
                    selected: index == activeIndex,
                    onTap: () => onSelected(index),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class AnimatedNavItem extends StatefulWidget {
  const AnimatedNavItem({
    super.key,
    required this.iconAsset,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String iconAsset;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  State<AnimatedNavItem> createState() => _AnimatedNavItemState();
}

class _AnimatedNavItemState extends State<AnimatedNavItem>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: _navMotionDuration,
    value: widget.selected ? 1 : 0,
  );
  late final CurvedAnimation _fade = CurvedAnimation(
    parent: _controller,
    curve: Curves.easeOutCubic,
  );
  late final CurvedAnimation _bounce = CurvedAnimation(
    parent: _controller,
    curve: Curves.easeOutBack,
    reverseCurve: Curves.easeInOutCubic,
  );
  late Widget _icon;

  @override
  void initState() {
    super.initState();
    _icon = _buildIcon();
  }

  Widget _buildIcon() => ExcludeSemantics(
    child: SvgNavIcon(asset: widget.iconAsset, color: Colors.white),
  );

  @override
  void didUpdateWidget(covariant AnimatedNavItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.iconAsset != widget.iconAsset) {
      _icon = _buildIcon();
    }
    if (oldWidget.selected == widget.selected) return;
    if (context.motionDisabled) {
      _controller.stop();
      _controller.value = widget.selected ? 1 : 0;
      return;
    }
    _controller.duration = _navMotionDuration;
    if (widget.selected) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (context.motionDisabled && _controller.isAnimating) {
      _controller.stop();
      _controller.value = widget.selected ? 1 : 0;
    }
  }

  @override
  void dispose() {
    _fade.dispose();
    _bounce.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final inactive = tokens.textSecondary;
    final active = tokens.accent;
    return Semantics(
      button: true,
      selected: widget.selected,
      label: widget.label,
      onTap: widget.onTap,
      excludeSemantics: true,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: widget.onTap,
          borderRadius: BorderRadius.circular(MotoDims.controlRadius),
          splashColor: tokens.accent.withValues(alpha: 0.08),
          highlightColor: tokens.accent.withValues(alpha: 0.05),
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              minHeight: MotoDims.minTouch,
              minWidth: MotoDims.minTouch,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
              child: AnimatedBuilder(
                animation: _controller,
                child: _icon,
                builder: (context, icon) {
                  final fade = _fade.value.clamp(0.0, 1.0);
                  final bounce = _bounce.value;
                  final iconColor = Color.lerp(inactive, active, fade)!;
                  final labelColor = Color.lerp(inactive, active, fade)!;
                  final labelWeight = FontWeight.lerp(
                    FontWeight.w500,
                    FontWeight.w700,
                    fade,
                  );
                  final scale = 1 + 0.14 * bounce;
                  final pillScale = 0.72 + 0.28 * fade;
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          Transform.scale(
                            scale: pillScale,
                            child: Container(
                              width: 46,
                              height: 28,
                              decoration: BoxDecoration(
                                color: active.withValues(alpha: 0.16 * fade),
                                borderRadius: BorderRadius.circular(
                                  MotoDims.pillRadius,
                                ),
                              ),
                            ),
                          ),
                          Transform.scale(
                            scale: scale,
                            child: ColorFiltered(
                              colorFilter: ColorFilter.mode(
                                iconColor,
                                BlendMode.srcIn,
                              ),
                              child: icon,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 3),
                      Transform.translate(
                        offset: Offset(0, 2 * (1 - fade)),
                        child: Text(
                          widget.label,
                          maxLines: 1,
                          softWrap: false,
                          overflow: TextOverflow.fade,
                          style: TextStyle(
                            fontSize: 11,
                            height: 1.2,
                            fontWeight: labelWeight,
                            letterSpacing: 0.1,
                            color: labelColor,
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
