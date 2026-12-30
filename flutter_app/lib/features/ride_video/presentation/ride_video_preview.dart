import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../../../ui.dart';
import '../domain/video_renderer.dart';
import '../domain/video_template.dart';

class RideVideoPreviewData {
  const RideVideoPreviewData({
    required this.title,
    required this.dateText,
    required this.distanceText,
    required this.durationText,
    required this.avgSpeedText,
    required this.maxSpeedText,
    required this.routePoints,
    this.mediaImagePaths = const [],
  });

  final String title;
  final String dateText;
  final String distanceText;
  final String durationText;
  final String avgSpeedText;
  final String maxSpeedText;
  final List<NormalizedRoutePoint> routePoints;
  final List<String> mediaImagePaths;
}

class RideVideoPreview extends StatefulWidget {
  const RideVideoPreview({
    super.key,
    required this.data,
    required this.template,
    required this.format,
  });

  final RideVideoPreviewData data;
  final RideVideoTemplate template;
  final RideVideoFormat format;

  @override
  State<RideVideoPreview> createState() => _RideVideoPreviewState();
}

class _RideVideoPreviewState extends State<RideVideoPreview>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: Duration(seconds: widget.template.durationSeconds),
  );

  ui.Image? _backgroundImage;
  String? _loadedPath;

  @override
  void initState() {
    super.initState();
    _loadBackgroundImage();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncMotion();
  }

  @override
  void didUpdateWidget(covariant RideVideoPreview oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.template != widget.template) {
      _controller.duration = Duration(seconds: widget.template.durationSeconds);
      _controller.value = 0;
      _syncMotion();
    }
    if (oldWidget.data.mediaImagePaths != widget.data.mediaImagePaths) {
      _loadBackgroundImage();
    }
  }

  Future<void> _loadBackgroundImage() async {
    final paths = widget.data.mediaImagePaths;
    final path = paths.isEmpty ? null : paths.first;
    if (path == _loadedPath) return;
    _loadedPath = path;
    if (path == null) {
      if (_backgroundImage != null && mounted) {
        setState(() => _backgroundImage = null);
      }
      return;
    }
    try {
      final bytes = await File(path).readAsBytes();
      final codec = await ui.instantiateImageCodec(bytes, targetWidth: 720);
      final frame = await codec.getNextFrame();
      if (!mounted || _loadedPath != path) {
        frame.image.dispose();
        return;
      }
      final old = _backgroundImage;
      setState(() => _backgroundImage = frame.image);
      old?.dispose();
    } catch (_) {
      if (mounted && _loadedPath == path) {
        setState(() => _backgroundImage = null);
      }
    }
  }

  void _syncMotion() {
    if (context.motionDisabled) {
      _controller.stop();
      _controller.value = 1;
    } else if (!_controller.isAnimating) {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _backgroundImage?.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final aspect = widget.format.baseWidth / widget.format.baseHeight;
    return AspectRatio(
      aspectRatio: aspect,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(MotoDims.cardRadius),
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) => CustomPaint(
            painter: RideVideoFramePainter(
              data: widget.data,
              template: widget.template,
              progress: _controller.value,
              backgroundImage: _backgroundImage,
            ),
            size: Size.infinite,
          ),
        ),
      ),
    );
  }
}

class RideVideoFramePainter extends CustomPainter {
  RideVideoFramePainter({
    required this.data,
    required this.template,
    required this.progress,
    this.backgroundImage,
  });

  final RideVideoPreviewData data;
  final RideVideoTemplate template;
  final double progress;
  final ui.Image? backgroundImage;

  static const _bg = Color(0xFF0B0D10);
  static const _surface = Color(0xFF15191F);
  static const _surfaceAlt = Color(0xFF1C222A);
  static const _accent = Color(0xFFFF6B2C);
  static const _textColor = Color(0xFFF4F5F7);
  static const _muted = Color(0xFF9299A4);

  double _smooth(double t) {
    final value = t.clamp(0.0, 1.0);
    return value * value * (3 - 2 * value);
  }

  double _phase(double start, double end) =>
      _smooth((progress - start) / (end - start));

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final minSide = math.min(w, h);
    const routeStart = 0.18;
    const routeEnd = 0.65;
    const statsStart = 0.62;
    const statsEnd = 0.84;
    const closingStart = 0.86;

    final bgPaint = Paint()
      ..shader = RadialGradient(
        center: const Alignment(-0.4, -0.6),
        radius: 1.1,
        colors: template == RideVideoTemplate.socialMedia
            ? [const Color(0xFF2A1A12), _bg]
            : [const Color(0xFF17202B), _bg],
      ).createShader(Rect.fromLTWH(0, 0, w, h));
    canvas.drawRect(Rect.fromLTWH(0, 0, w, h), bgPaint);
    final media = backgroundImage;
    if (media != null) {
      final iw = media.width.toDouble();
      final ih = media.height.toDouble();
      final scale = math.max(w / iw, h / ih);
      final dw = iw * scale;
      final dh = ih * scale;
      canvas.drawImageRect(
        media,
        Rect.fromLTWH(0, 0, iw, ih),
        Rect.fromLTWH((w - dw) / 2, (h - dh) / 2, dw, dh),
        Paint()..filterQuality = FilterQuality.medium,
      );
      canvas.drawRect(
        Rect.fromLTWH(0, 0, w, h),
        Paint()..color = _bg.withValues(alpha: 0.62),
      );
    }

    switch (template) {
      case RideVideoTemplate.cinematic:
        _paintCinematic(
          canvas,
          w,
          h,
          minSide,
          routeStart,
          routeEnd,
          statsStart,
          statsEnd,
          closingStart,
        );
      case RideVideoTemplate.animatedRoute:
        _paintAnimatedRoute(
          canvas,
          w,
          h,
          minSide,
          routeStart,
          routeEnd,
          statsStart,
          statsEnd,
          closingStart,
        );
      case RideVideoTemplate.socialMedia:
        _paintSocial(
          canvas,
          w,
          h,
          minSide,
          routeStart,
          routeEnd,
          statsStart,
          statsEnd,
          closingStart,
        );
      case RideVideoTemplate.minimalStatistics:
        _paintMinimal(
          canvas,
          w,
          h,
          minSide,
          routeStart,
          routeEnd,
          statsStart,
          statsEnd,
          closingStart,
        );
    }

    if (progress >= closingStart) {
      final closing = _phase(closingStart, 1.0);
      canvas.drawRect(
        Rect.fromLTWH(0, 0, w, h),
        Paint()..color = _bg.withValues(alpha: 0.78 * closing),
      );
      _text(
        canvas,
        'MotoLog',
        Offset(0, h * 0.44),
        maxWidth: w,
        fontSize: minSide * 0.12,
        weight: FontWeight.w900,
        color: _textColor.withValues(alpha: closing),
        align: TextAlign.center,
      );
      _text(
        canvas,
        'Catat. Rawat. Jalan terus.',
        Offset(0, h * 0.58),
        maxWidth: w,
        fontSize: minSide * 0.038,
        weight: FontWeight.w500,
        color: _muted.withValues(alpha: closing),
        align: TextAlign.center,
      );
    }
  }

  void _paintCinematic(
    Canvas canvas,
    double w,
    double h,
    double minSide,
    double routeStart,
    double routeEnd,
    double statsStart,
    double statsEnd,
    double closingStart,
  ) {
    final opening = _phase(0, 0.16);
    final introFade = (1 - _phase(0.2, 0.3)).clamp(0.0, 1.0);
    final opacity = opening * introFade;
    _paintTitleBlock(
      canvas,
      title: data.title,
      date: data.dateText,
      rect: Rect.fromLTWH(w * 0.08, h * 0.12, w * 0.84, h * 0.16),
      minSide: minSide,
      opacity: opacity,
      center: true,
      large: true,
    );
    final routeRect = Rect.fromLTWH(w * 0.1, h * 0.3, w * 0.8, h * 0.4);
    _paintRoute(
      canvas,
      routeRect,
      _phase(routeStart, routeEnd),
      minSide,
      glow: true,
    );
    final statsOpacity = _phase(statsStart, statsEnd);
    _paintStatsRow(
      canvas,
      Rect.fromLTWH(w * 0.06, h * 0.78, w * 0.88, h * 0.12),
      minSide,
      statsOpacity,
      cardStyle: true,
    );
  }

  void _paintAnimatedRoute(
    Canvas canvas,
    double w,
    double h,
    double minSide,
    double routeStart,
    double routeEnd,
    double statsStart,
    double statsEnd,
    double closingStart,
  ) {
    final opening = _phase(0, 0.14);
    _paintTitleBlock(
      canvas,
      title: data.title,
      date: data.dateText,
      rect: Rect.fromLTWH(w * 0.08, h * 0.06, w * 0.84, h * 0.12),
      minSide: minSide,
      opacity: opening,
      center: false,
      large: false,
    );
    final routeRect = Rect.fromLTWH(w * 0.06, h * 0.18, w * 0.88, h * 0.58);
    _paintRoute(
      canvas,
      routeRect,
      _phase(routeStart, routeEnd),
      minSide,
      glow: true,
    );
    final statsOpacity = _phase(statsStart, statsEnd);
    _paintStatsRow(
      canvas,
      Rect.fromLTWH(w * 0.06, h * 0.8, w * 0.88, h * 0.12),
      minSide,
      statsOpacity,
      cardStyle: true,
    );
  }

  void _paintSocial(
    Canvas canvas,
    double w,
    double h,
    double minSide,
    double routeStart,
    double routeEnd,
    double statsStart,
    double statsEnd,
    double closingStart,
  ) {
    final opening = _phase(0, 0.14);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.05, h * 0.05, w * 0.9, h * 0.2),
        Radius.circular(minSide * 0.05),
      ),
      Paint()..color = _accent.withValues(alpha: 0.18 * opening),
    );
    _paintTitleBlock(
      canvas,
      title: data.title,
      date: data.dateText,
      rect: Rect.fromLTWH(w * 0.09, h * 0.085, w * 0.82, h * 0.14),
      minSide: minSide,
      opacity: opening,
      center: false,
      large: true,
    );
    final routeRect = Rect.fromLTWH(w * 0.1, h * 0.28, w * 0.8, h * 0.34);
    _paintRoute(
      canvas,
      routeRect,
      _phase(routeStart, routeEnd),
      minSide,
      glow: false,
    );
    final statsOpacity = _phase(statsStart, statsEnd);
    _paintStatsGrid(
      canvas,
      Rect.fromLTWH(w * 0.06, h * 0.65, w * 0.88, h * 0.26),
      minSide,
      statsOpacity,
    );
  }

  void _paintMinimal(
    Canvas canvas,
    double w,
    double h,
    double minSide,
    double routeStart,
    double routeEnd,
    double statsStart,
    double statsEnd,
    double closingStart,
  ) {
    final opening = _phase(0, 0.14);
    _paintTitleBlock(
      canvas,
      title: data.title,
      date: data.dateText,
      rect: Rect.fromLTWH(w * 0.08, h * 0.06, w * 0.84, h * 0.12),
      minSide: minSide,
      opacity: opening,
      center: false,
      large: false,
    );
    final statsOpacity = _phase(statsStart, statsEnd);
    _paintStatsGrid(
      canvas,
      Rect.fromLTWH(w * 0.08, h * 0.22, w * 0.84, h * 0.48),
      minSide,
      statsOpacity,
      large: true,
    );
    final routeRect = Rect.fromLTWH(w * 0.3, h * 0.72, w * 0.4, h * 0.18);
    _paintRoute(
      canvas,
      routeRect,
      _phase(routeStart, routeEnd),
      minSide,
      glow: false,
      strokeScale: 0.55,
    );
  }

  void _paintTitleBlock(
    Canvas canvas, {
    required String title,
    required String date,
    required Rect rect,
    required double minSide,
    required double opacity,
    required bool center,
    required bool large,
  }) {
    if (opacity <= 0) return;
    _text(
      canvas,
      title,
      rect.topLeft,
      maxWidth: rect.width,
      fontSize: minSide * (large ? 0.075 : 0.055),
      weight: FontWeight.w800,
      color: _textColor.withValues(alpha: opacity),
      align: center ? TextAlign.center : TextAlign.left,
      maxLines: 2,
    );
    _text(
      canvas,
      date,
      Offset(rect.left, rect.top + rect.height * (large ? 0.72 : 0.78)),
      maxWidth: rect.width,
      fontSize: minSide * 0.035,
      weight: FontWeight.w500,
      color: _muted.withValues(alpha: opacity),
      align: center ? TextAlign.center : TextAlign.left,
    );
  }

  void _paintRoute(
    Canvas canvas,
    Rect rect,
    double drawProgress,
    double minSide, {
    required bool glow,
    double strokeScale = 1,
  }) {
    final points = data.routePoints;
    if (points.length < 2 || drawProgress <= 0) {
      // Paint an empty route placeholder ring.
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, Radius.circular(minSide * 0.04)),
        Paint()..color = _surface.withValues(alpha: 0.65),
      );
      _text(
        canvas,
        'Rute tidak tersedia',
        Offset(rect.left, rect.center.dy - minSide * 0.025),
        maxWidth: rect.width,
        fontSize: minSide * 0.038,
        weight: FontWeight.w500,
        color: _muted,
        align: TextAlign.center,
      );
      return;
    }
    const pad = 0.06;
    final inner = Rect.fromLTWH(
      rect.left + rect.width * pad,
      rect.top + rect.height * pad,
      rect.width * (1 - pad * 2),
      rect.height * (1 - pad * 2),
    );
    Offset project(NormalizedRoutePoint point) => Offset(
      inner.left + point.x * inner.width,
      inner.top + point.y * inner.height,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, Radius.circular(minSide * 0.04)),
      Paint()..color = _surface.withValues(alpha: 0.65),
    );
    final totalSegments = points.length - 1;
    final visible = totalSegments * drawProgress.clamp(0.0, 1.0);
    final path = Path();
    final first = project(points.first);
    path.moveTo(first.dx, first.dy);
    var last = first;
    for (var i = 0; i < totalSegments; i++) {
      final start = points[i];
      final end = points[i + 1];
      final startPos = project(start);
      final endPos = project(end);
      if (i < visible.floor()) {
        path.lineTo(endPos.dx, endPos.dy);
        last = endPos;
      } else if (i < visible) {
        final t = visible - i;
        final partial = Offset.lerp(startPos, endPos, t)!;
        path.lineTo(partial.dx, partial.dy);
        last = partial;
        break;
      } else {
        break;
      }
    }
    final strokePaint = Paint()
      ..color = _accent
      ..style = PaintingStyle.stroke
      ..strokeWidth = minSide * 0.018 * strokeScale
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    if (glow) {
      canvas.drawPath(
        path,
        Paint()
          ..color = _accent.withValues(alpha: 0.25)
          ..style = PaintingStyle.stroke
          ..strokeWidth = minSide * 0.05 * strokeScale
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round,
      );
    }
    canvas.drawPath(path, strokePaint);
    canvas.drawCircle(
      first,
      minSide * 0.014,
      Paint()..color = const Color(0xFF39C98A),
    );
    canvas.drawCircle(last, minSide * 0.014, Paint()..color = _textColor);
  }

  void _paintStatsRow(
    Canvas canvas,
    Rect rect,
    double minSide,
    double opacity, {
    required bool cardStyle,
  }) {
    final stats = [
      ('Jarak', data.distanceText),
      ('Durasi', data.durationText),
      ('Rata-rata', data.avgSpeedText),
      ('Tertinggi', data.maxSpeedText),
    ];
    final gap = rect.width * 0.02;
    final cellWidth = (rect.width - gap * 3) / 4;
    for (var i = 0; i < stats.length; i++) {
      final cell = Rect.fromLTWH(
        rect.left + i * (cellWidth + gap),
        rect.top,
        cellWidth,
        rect.height,
      );
      if (cardStyle) {
        canvas.drawRRect(
          RRect.fromRectAndRadius(cell, Radius.circular(minSide * 0.03)),
          Paint()..color = _surfaceAlt.withValues(alpha: opacity),
        );
      }
      _text(
        canvas,
        stats[i].$1,
        Offset(cell.left, cell.top + cell.height * 0.18),
        maxWidth: cell.width,
        fontSize: minSide * 0.026,
        weight: FontWeight.w500,
        color: _muted.withValues(alpha: opacity),
        align: TextAlign.center,
      );
      _text(
        canvas,
        stats[i].$2,
        Offset(cell.left, cell.top + cell.height * 0.48),
        maxWidth: cell.width,
        fontSize: minSide * 0.04,
        weight: FontWeight.w700,
        color: _textColor.withValues(alpha: opacity),
        align: TextAlign.center,
      );
    }
  }

  void _paintStatsGrid(
    Canvas canvas,
    Rect rect,
    double minSide,
    double opacity, {
    bool large = false,
  }) {
    final stats = [
      ('Jarak', data.distanceText),
      ('Durasi', data.durationText),
      ('Kecepatan rata-rata', data.avgSpeedText),
      ('Kecepatan tertinggi', data.maxSpeedText),
    ];
    final gap = rect.width * 0.03;
    final cellWidth = (rect.width - gap) / 2;
    final cellHeight = (rect.height - gap) / 2;
    for (var i = 0; i < stats.length; i++) {
      final col = i % 2;
      final row = i ~/ 2;
      final cell = Rect.fromLTWH(
        rect.left + col * (cellWidth + gap),
        rect.top + row * (cellHeight + gap),
        cellWidth,
        cellHeight,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(cell, Radius.circular(minSide * 0.035)),
        Paint()..color = _surfaceAlt.withValues(alpha: opacity),
      );
      _text(
        canvas,
        stats[i].$1,
        Offset(cell.left + cell.width * 0.08, cell.top + cell.height * 0.18),
        maxWidth: cell.width * 0.84,
        fontSize: minSide * 0.028,
        weight: FontWeight.w500,
        color: _muted.withValues(alpha: opacity),
      );
      _text(
        canvas,
        stats[i].$2,
        Offset(
          cell.left + cell.width * 0.08,
          cell.top + cell.height * (large ? 0.42 : 0.46),
        ),
        maxWidth: cell.width * 0.84,
        fontSize: minSide * (large ? 0.06 : 0.05),
        weight: FontWeight.w800,
        color: _textColor.withValues(alpha: opacity),
      );
    }
  }

  void _text(
    Canvas canvas,
    String value,
    Offset offset, {
    required double maxWidth,
    required double fontSize,
    required FontWeight weight,
    required Color color,
    TextAlign align = TextAlign.left,
    int maxLines = 1,
  }) {
    if (color.a <= 0.01) return;
    final painter = TextPainter(
      text: TextSpan(
        text: value,
        style: TextStyle(
          color: color,
          fontSize: fontSize,
          fontWeight: weight,
          height: 1.15,
        ),
      ),
      textAlign: align,
      maxLines: maxLines,
      ellipsis: '…',
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: maxWidth);
    painter.paint(canvas, offset);
  }

  @override
  bool shouldRepaint(covariant RideVideoFramePainter oldDelegate) =>
      oldDelegate.progress != progress ||
      oldDelegate.template != template ||
      oldDelegate.data != data ||
      oldDelegate.backgroundImage != backgroundImage;
}
