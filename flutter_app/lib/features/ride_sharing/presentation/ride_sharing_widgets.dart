import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart' hide Path;

import '../../../logic/format.dart';
import '../../../logic/trip.dart';
import '../../../ui.dart';

class RideRouteMap extends StatefulWidget {
  const RideRouteMap({super.key, required this.points, this.height = 280});

  final List<GpsPoint> points;
  final double height;

  @override
  State<RideRouteMap> createState() => _RideRouteMapState();
}

class _RideRouteMapState extends State<RideRouteMap> {
  final _controller = MapController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _fit());
  }

  @override
  void didUpdateWidget(covariant RideRouteMap oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.points != widget.points) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _fit());
    }
  }

  void _fit() {
    if (!mounted || widget.points.isEmpty) return;
    if (widget.points.length == 1) {
      final point = widget.points.first;
      _controller.move(LatLng(point.lat, point.lng), 15);
      return;
    }
    final coords = [
      for (final point in widget.points) LatLng(point.lat, point.lng),
    ];
    _controller.fitCamera(
      CameraFit.bounds(
        bounds: LatLngBounds.fromPoints(coords),
        padding: const EdgeInsets.all(28),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    if (widget.points.isEmpty) {
      return SizedBox(
        height: widget.height,
        child: Center(
          child: Text(
            'Rute tidak tersedia untuk ditampilkan.',
            style: MotoType.captionStyle.copyWith(color: tokens.textSecondary),
          ),
        ),
      );
    }
    final coords = [
      for (final point in widget.points) LatLng(point.lat, point.lng),
    ];
    return SizedBox(
      height: widget.height,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(MotoDims.cardRadius),
        child: FlutterMap(
          mapController: _controller,
          options: MapOptions(
            initialCenter: coords.first,
            initialZoom: 13,
            interactionOptions: const InteractionOptions(
              flags: InteractiveFlag.all & ~InteractiveFlag.rotate,
            ),
          ),
          children: [
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'app.motolog.nuha',
            ),
            PolylineLayer(
              polylines: [
                Polyline(points: coords, strokeWidth: 5, color: tokens.accent),
              ],
            ),
            MarkerLayer(
              markers: [
                Marker(
                  point: coords.first,
                  width: 16,
                  height: 16,
                  child: _RouteDot(color: tokens.statusHealthy),
                ),
                Marker(
                  point: coords.last,
                  width: 16,
                  height: 16,
                  child: _RouteDot(color: tokens.statusOverdue),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _RouteDot extends StatelessWidget {
  const _RouteDot({required this.color});
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 2),
      ),
    );
  }
}

class RideStatsGrid extends StatelessWidget {
  const RideStatsGrid({
    super.key,
    required this.distanceM,
    required this.durationS,
    required this.avgSpeedKmh,
    required this.maxSpeedKmh,
  });

  final int distanceM;
  final int durationS;
  final double avgSpeedKmh;
  final double maxSpeedKmh;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final items = [
      ('Jarak', formatTripDistance(distanceM)),
      ('Durasi', formatTripDuration(durationS)),
      ('Rata-rata', formatTripSpeed(avgSpeedKmh)),
      ('Tertinggi', formatTripSpeed(maxSpeedKmh)),
    ];
    return Row(
      children: [
        for (var i = 0; i < items.length; i++) ...[
          if (i > 0) const SizedBox(width: MotoSpacing.sm),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(
                vertical: MotoSpacing.md,
                horizontal: MotoSpacing.xs,
              ),
              decoration: BoxDecoration(
                color: tokens.surfaceAlt,
                borderRadius: BorderRadius.circular(MotoDims.controlRadius),
              ),
              child: Column(
                children: [
                  Text(
                    items[i].$1,
                    style: MotoType.captionStyle.copyWith(
                      color: tokens.textSecondary,
                      fontSize: 11,
                    ),
                  ),
                  const SizedBox(height: MotoSpacing.xs),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      items[i].$2,
                      style: MotoType.cardTitle.copyWith(
                        color: tokens.textPrimary,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}

/// Offline-safe route drawing used inside the image summary card.
class RideRoutePainter extends CustomPainter {
  RideRoutePainter({required this.points, required this.color});

  final List<GpsPoint> points;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    if (points.length < 2 || size.isEmpty) return;
    final minLat = points.map((p) => p.lat).reduce(math.min);
    final maxLat = points.map((p) => p.lat).reduce(math.max);
    final minLng = points.map((p) => p.lng).reduce(math.min);
    final maxLng = points.map((p) => p.lng).reduce(math.max);
    final latSpan = math.max(maxLat - minLat, 1e-6);
    final lngSpan = math.max(maxLng - minLng, 1e-6);
    const pad = 14.0;
    final width = math.max(1.0, size.width - pad * 2);
    final height = math.max(1.0, size.height - pad * 2);
    final scale = math.min(width / lngSpan, height / latSpan);
    final drawWidth = lngSpan * scale;
    final drawHeight = latSpan * scale;
    final offsetX = (size.width - drawWidth) / 2;
    final offsetY = (size.height - drawHeight) / 2;

    Offset project(GpsPoint point) => Offset(
      offsetX + (point.lng - minLng) * scale,
      offsetY + (maxLat - point.lat) * scale,
    );

    final path = Path()
      ..moveTo(project(points.first).dx, project(points.first).dy);
    for (var i = 1; i < points.length; i++) {
      final offset = project(points[i]);
      path.lineTo(offset.dx, offset.dy);
    }
    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3.5
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
    final start = project(points.first);
    final end = project(points.last);
    canvas.drawCircle(start, 4, Paint()..color = color);
    canvas.drawCircle(
      end,
      4,
      Paint()
        ..color = const Color(0xFFFFFFFF)
        ..style = PaintingStyle.fill,
    );
    canvas.drawCircle(
      end,
      4,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
  }

  @override
  bool shouldRepaint(covariant RideRoutePainter oldDelegate) =>
      oldDelegate.points != points || oldDelegate.color != color;
}

class RideSummaryCard extends StatelessWidget {
  const RideSummaryCard({
    super.key,
    required this.title,
    required this.startedAt,
    required this.points,
    required this.distanceM,
    required this.durationS,
    required this.avgSpeedKmh,
    required this.maxSpeedKmh,
  });

  final String title;
  final String startedAt;
  final List<GpsPoint> points;
  final int distanceM;
  final int durationS;
  final double avgSpeedKmh;
  final double maxSpeedKmh;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Container(
      padding: const EdgeInsets.all(MotoSpacing.lg),
      decoration: BoxDecoration(
        color: tokens.background,
        borderRadius: BorderRadius.circular(MotoDims.cardRadius),
        border: Border.all(color: tokens.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: MotoType.sectionHeading.copyWith(color: tokens.textPrimary),
          ),
          const SizedBox(height: MotoSpacing.xs),
          Text(
            '${Format.dateTime(startedAt)} · MotoLog',
            style: MotoType.captionStyle.copyWith(color: tokens.textSecondary),
          ),
          const SizedBox(height: MotoSpacing.md),
          Container(
            height: 150,
            width: double.infinity,
            decoration: BoxDecoration(
              color: tokens.surface,
              borderRadius: BorderRadius.circular(MotoDims.controlRadius),
            ),
            child: CustomPaint(
              painter: RideRoutePainter(points: points, color: tokens.accent),
            ),
          ),
          const SizedBox(height: MotoSpacing.md),
          RideStatsGrid(
            distanceM: distanceM,
            durationS: durationS,
            avgSpeedKmh: avgSpeedKmh,
            maxSpeedKmh: maxSpeedKmh,
          ),
        ],
      ),
    );
  }
}
