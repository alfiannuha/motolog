import 'package:flutter/material.dart';

import '../../../ui.dart';
import '../domain/document_models.dart';
import '../domain/document_status.dart';

IconData documentIconFor(String? iconKey) {
  return switch (iconKey) {
    'stnk' => Icons.description_outlined,
    'plate' => Icons.pin_outlined,
    'sim' => Icons.badge_outlined,
    'insurance' => Icons.shield_outlined,
    'emission' => Icons.eco_outlined,
    'bpkb' => Icons.menu_book_outlined,
    'tax' => Icons.receipt_long_outlined,
    'receipt' => Icons.receipt_outlined,
    'shield' => Icons.verified_user_outlined,
    _ => Icons.folder_outlined,
  };
}

IconData documentStatusIcon(DocumentStatus status) => switch (status) {
  DocumentStatus.expired => Icons.warning_amber_rounded,
  DocumentStatus.upcomingExpiration => Icons.schedule_rounded,
  DocumentStatus.reminderDisabled => Icons.notifications_off_outlined,
  DocumentStatus.noExpirationDate => Icons.event_busy_outlined,
  DocumentStatus.active => Icons.check_circle_outline_rounded,
};

Color documentStatusColor(BuildContext context, DocumentStatus status) {
  final tokens = context.tokens;
  return switch (status) {
    DocumentStatus.expired => tokens.statusOverdue,
    DocumentStatus.upcomingExpiration => tokens.statusWarning,
    DocumentStatus.reminderDisabled => tokens.textSecondary,
    DocumentStatus.noExpirationDate => tokens.textSecondary,
    DocumentStatus.active => tokens.statusHealthy,
  };
}

String nextReminderLabel(DocumentReminderOccurrence? occurrence) {
  if (occurrence == null) return '-';
  return occurrence.dueDate;
}

String reminderKindLabel(ReminderKind kind) => switch (kind) {
  ReminderKind.lead => 'Bulanan',
  ReminderKind.additional => 'Tambahan',
  ReminderKind.afterExpiration => 'Setelah kedaluwarsa',
  ReminderKind.override => 'Manual',
};

String reminderTimeLabel(String raw) => raw.isEmpty ? '09:00' : raw;
