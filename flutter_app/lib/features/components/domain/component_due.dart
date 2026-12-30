import '../../documents/domain/month_calendar.dart';
import 'component_models.dart';

const _warningKm = 500;
const _warningDays = 14;

/// Computes maintenance/replacement due state. Time schedules use calendar
/// months; mileage schedules are only evaluated when the current odometer is
/// known. When both exist, whichever threshold is reached first wins.
ComponentDue computeComponentDue(
  VehicleComponent component, {
  required int? currentOdometer,
  required DateTime now,
}) {
  final intervalKm = component.replacementIntervalKm;
  final intervalMonths = component.replacementIntervalMonths;
  final mileageScheduled = intervalKm != null && intervalKm > 0;
  final timeScheduled = intervalMonths != null && intervalMonths > 0;
  final odometerAvailable = currentOdometer != null;

  int? nextOdometer;
  int? remainingKm;
  if (mileageScheduled &&
      odometerAvailable &&
      component.installationOdometer != null) {
    nextOdometer = component.installationOdometer! + intervalKm;
    remainingKm = nextOdometer - currentOdometer;
  }

  DateTime? nextDate;
  int? remainingDays;
  final installed = parseDateOnly(component.installationDate);
  if (timeScheduled && installed != null) {
    nextDate = addCalendarMonths(installed, intervalMonths);
    remainingDays = calendarDaysBetween(now, nextDate);
  }

  final String status;
  if (remainingKm == null && remainingDays == null) {
    if (mileageScheduled &&
        (!odometerAvailable || component.installationOdometer == null)) {
      status = 'missingOdometer';
    } else {
      status = 'unconfigured';
    }
  } else if ((remainingKm != null && remainingKm <= 0) ||
      (remainingDays != null && remainingDays <= 0)) {
    status = 'overdue';
  } else if ((remainingKm != null && remainingKm <= _warningKm) ||
      (remainingDays != null && remainingDays <= _warningDays)) {
    status = 'dueSoon';
  } else {
    status = 'ok';
  }

  return ComponentDue(
    status: status,
    nextOdometer: nextOdometer,
    nextDate: nextDate == null ? null : formatDateOnly(nextDate),
    remainingKm: remainingKm,
    remainingDays: remainingDays,
    odometerAvailable: odometerAvailable,
    mileageScheduled: mileageScheduled,
    timeScheduled: timeScheduled,
  );
}

const _statusRank = {
  'overdue': 0,
  'dueSoon': 1,
  'missingOdometer': 2,
  'unconfigured': 3,
  'ok': 4,
};

int compareComponentUrgency(ComponentDue a, ComponentDue b) {
  final rank = _statusRank[a.status]!.compareTo(_statusRank[b.status]!);
  if (rank != 0) return rank;
  final aMetric = a.remainingDays ?? a.remainingKm;
  final bMetric = b.remainingDays ?? b.remainingKm;
  if (aMetric != null && bMetric != null) return aMetric.compareTo(bMetric);
  if (aMetric != null || bMetric != null) return aMetric == null ? 1 : -1;
  return 0;
}
