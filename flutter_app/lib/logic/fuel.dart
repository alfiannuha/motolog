class FuelLogInput {
  FuelLogInput({
    required this.odometer,
    required this.liters,
    required this.totalCost,
    required this.isFullTank,
    required this.logDate,
  });

  final int odometer;
  final double liters;
  final double totalCost;
  final bool isFullTank;
  final String logDate;
}

class FuelSegment {
  FuelSegment({
    required this.date,
    required this.odometer,
    required this.distance,
    required this.liters,
    required this.kmPerLiter,
  });

  final String date;
  final int odometer;
  final num distance;
  final num liters;
  final num kmPerLiter;
}

class FuelStats {
  FuelStats({
    required this.entries,
    required this.totalLiters,
    required this.totalCost,
    required this.trackedKm,
    required this.segments,
    required this.averageKmPerLiter,
    required this.lastKmPerLiter,
    required this.bestKmPerLiter,
    required this.worstKmPerLiter,
    required this.costPerKm,
  });

  final int entries;
  final num totalLiters;
  final num totalCost;
  final int trackedKm;
  final List<FuelSegment> segments;
  final num? averageKmPerLiter;
  final num? lastKmPerLiter;
  final num? bestKmPerLiter;
  final num? worstKmPerLiter;
  final num? costPerKm;
}

num _round2(num value) => (value * 100).round() / 100;

FuelStats buildFuelStats(List<FuelLogInput> logs) {
  final sorted = [...logs]
    ..sort((a, b) {
      final byOdo = a.odometer.compareTo(b.odometer);
      return byOdo != 0 ? byOdo : a.logDate.compareTo(b.logDate);
    });

  final totalLiters =
      _round2(sorted.fold<double>(0, (sum, log) => sum + log.liters));
  final totalCost =
      _round2(sorted.fold<double>(0, (sum, log) => sum + log.totalCost));
  final trackedKm = sorted.length >= 2
      ? sorted.last.odometer - sorted.first.odometer
      : 0;
  final costPerKm = trackedKm > 0 ? totalCost / trackedKm : null;

  final segments = <FuelSegment>[];
  FuelLogInput? lastFull;
  var litersSinceFull = 0.0;
  for (final log in sorted) {
    if (lastFull == null) {
      if (log.isFullTank) lastFull = log;
      continue;
    }
    litersSinceFull += log.liters;
    if (!log.isFullTank) continue;
    final distance = log.odometer - lastFull.odometer;
    if (distance > 0 && litersSinceFull > 0) {
      segments.add(FuelSegment(
        date: log.logDate,
        odometer: log.odometer,
        distance: distance,
        liters: _round2(litersSinceFull),
        kmPerLiter: _round2(distance / litersSinceFull),
      ));
    }
    lastFull = log;
    litersSinceFull = 0;
  }

  final segmentDistance =
      segments.fold<num>(0, (sum, item) => sum + item.distance);
  final segmentLiters =
      segments.fold<num>(0, (sum, item) => sum + item.liters);
  final ratios = segments.map((item) => item.kmPerLiter).toList();

  return FuelStats(
    entries: sorted.length,
    totalLiters: totalLiters,
    totalCost: totalCost,
    trackedKm: trackedKm,
    segments: segments,
    averageKmPerLiter:
        segmentLiters > 0 ? _round2(segmentDistance / segmentLiters) : null,
    lastKmPerLiter: ratios.isEmpty ? null : ratios.last,
    bestKmPerLiter: ratios.isEmpty
        ? null
        : ratios.reduce((a, b) => a > b ? a : b),
    worstKmPerLiter: ratios.isEmpty
        ? null
        : ratios.reduce((a, b) => a < b ? a : b),
    costPerKm: costPerKm,
  );
}
