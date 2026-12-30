import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/app_providers.dart';
import '../../../app/router.dart';
import '../data/local_notification_scheduler.dart';

/// Restores local document reminders on app start and routes notification taps.
class DocumentReminderBootstrap extends ConsumerStatefulWidget {
  const DocumentReminderBootstrap({super.key, required this.child});

  final Widget child;

  @override
  ConsumerState<DocumentReminderBootstrap> createState() =>
      _DocumentReminderBootstrapState();
}

class _DocumentReminderBootstrapState
    extends ConsumerState<DocumentReminderBootstrap> {
  @override
  void initState() {
    super.initState();
    final scheduler = ref.read(documentNotificationSchedulerProvider);
    if (scheduler is LocalDocumentNotificationScheduler) {
      scheduler.onDocumentTap = (id) => appRouter.push('/documents/$id');
    }
    ref.read(documentRepositoryProvider).rescheduleAll().catchError((_) {});
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
