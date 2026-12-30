import 'package:flutter/material.dart';

import '../../../ui.dart';
import '../domain/component_models.dart';

const componentIconKeys = <String>[
  'part',
  'oil',
  'filter',
  'spark',
  'battery',
  'tire',
  'brake',
  'brakeDisc',
  'suspension',
  'light',
  'fluid',
  'belt',
  'roller',
  'chain',
  'sprocket',
  'clutch',
  'coolant',
  'wiper',
];

IconData componentIconFor(String? iconKey) {
  return switch (iconKey) {
    'oil' || 'fluid' => Icons.opacity_rounded,
    'filter' => Icons.filter_alt_outlined,
    'spark' => Icons.bolt_rounded,
    'battery' => Icons.battery_charging_full_rounded,
    'tire' => Icons.tire_repair_rounded,
    'brake' => Icons.stop_circle_outlined,
    'brakeDisc' => Icons.radio_button_unchecked_rounded,
    'suspension' => Icons.height_rounded,
    'light' => Icons.lightbulb_outline_rounded,
    'belt' => Icons.sync_alt_rounded,
    'roller' => Icons.blur_circular_rounded,
    'chain' => Icons.link_rounded,
    'sprocket' => Icons.settings_outlined,
    'clutch' => Icons.settings_input_component_rounded,
    'coolant' => Icons.ac_unit_rounded,
    'wiper' => Icons.water_rounded,
    _ => Icons.build_circle_outlined,
  };
}

String componentConditionLabel(String condition) => switch (condition) {
  'fair' => 'Cukup',
  'poor' => 'Perlu diganti',
  _ => 'Baik',
};

IconData componentConditionIcon(String condition) => switch (condition) {
  'fair' => Icons.remove_circle_outline_rounded,
  'poor' => Icons.error_outline_rounded,
  _ => Icons.check_circle_outline_rounded,
};

Color componentConditionColor(BuildContext context, String condition) {
  final tokens = context.tokens;
  return switch (condition) {
    'fair' => tokens.statusWarning,
    'poor' => tokens.statusOverdue,
    _ => tokens.statusHealthy,
  };
}

String componentDueLabel(String status) => switch (status) {
  'overdue' => 'Terlambat',
  'dueSoon' => 'Segera diganti',
  'missingOdometer' => 'Odometer tidak tersedia',
  'unconfigured' => 'Belum ada jadwal',
  _ => 'Aman',
};

IconData componentDueIcon(String status) => switch (status) {
  'overdue' => Icons.warning_amber_rounded,
  'dueSoon' => Icons.schedule_rounded,
  'missingOdometer' => Icons.speed_rounded,
  'unconfigured' => Icons.remove_circle_outline_rounded,
  _ => Icons.check_circle_outline_rounded,
};

Color componentDueColor(BuildContext context, String status) {
  final tokens = context.tokens;
  return switch (status) {
    'overdue' => tokens.statusOverdue,
    'dueSoon' => tokens.statusWarning,
    'missingOdometer' => tokens.statusInfo,
    'unconfigured' => tokens.textSecondary,
    _ => tokens.statusHealthy,
  };
}

String componentDueSummary(ComponentDue due) {
  if (due.status == 'missingOdometer') {
    return 'Odometer belum tersedia untuk menghitung jadwal km';
  }
  final parts = <String>[];
  if (due.remainingKm != null) {
    parts.add(
      due.remainingKm! <= 0
          ? 'lewat ${_km(due.remainingKm!.abs())}'
          : 'sisa ${_km(due.remainingKm!)}',
    );
  }
  if (due.remainingDays != null) {
    parts.add(
      due.remainingDays! <= 0
          ? 'lewat ${due.remainingDays!.abs()} hari'
          : 'sisa ${due.remainingDays} hari',
    );
  }
  if (parts.isEmpty) return 'Belum ada jadwal penggantian';
  return parts.join(' · ');
}

String _km(int value) {
  final digits = value.toString();
  final buffer = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) buffer.write('.');
    buffer.write(digits[i]);
  }
  return '$buffer km';
}

String formatRupiah(num? value) {
  if (value == null) return '-';
  final rounded = value.round().toString();
  final buffer = StringBuffer('Rp ');
  for (var i = 0; i < rounded.length; i++) {
    if (i > 0 && (rounded.length - i) % 3 == 0) buffer.write('.');
    buffer.write(rounded[i]);
  }
  return buffer.toString();
}

String componentIntervalLabel(VehicleComponent component) {
  final parts = <String>[
    if (component.replacementIntervalKm != null &&
        component.replacementIntervalKm! > 0)
      _km(component.replacementIntervalKm!),
    if (component.replacementIntervalMonths != null &&
        component.replacementIntervalMonths! > 0)
      '${component.replacementIntervalMonths} bulan',
  ];
  return parts.isEmpty ? 'Tidak diatur' : parts.join(' / ');
}
