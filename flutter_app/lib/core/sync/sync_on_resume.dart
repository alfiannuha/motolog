import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/app_providers.dart';

/// Retries queued mutations when the app returns to the foreground.
class SyncOnResume extends ConsumerStatefulWidget {
  const SyncOnResume({super.key, required this.child});

  final Widget child;

  @override
  ConsumerState<SyncOnResume> createState() => _SyncOnResumeState();
}

class _SyncOnResumeState extends ConsumerState<SyncOnResume>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) return;
    // Failures stay queued for the next retry or manual conflict handling.
    ref.read(syncQueueServiceProvider).process().catchError((_) => false);
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
