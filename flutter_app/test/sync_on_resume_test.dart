import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:motolog/api.dart';
import 'package:motolog/app/app_providers.dart';
import 'package:motolog/core/database/app_database.dart';
import 'package:motolog/core/sync/sync_on_resume.dart';
import 'package:motolog/core/sync/sync_queue_service.dart';

class _FakeSyncQueueService extends SyncQueueService {
  _FakeSyncQueueService()
    : super(
        AppDatabase(NativeDatabase.memory()),
        Api(readToken: () async => null),
      );

  int processCalls = 0;

  @override
  Future<bool> process() async {
    processCalls++;
    return true;
  }
}

void main() {
  testWidgets('resuming the app retries the sync queue', (tester) async {
    final service = _FakeSyncQueueService();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [syncQueueServiceProvider.overrideWithValue(service)],
        child: const SyncOnResume(child: SizedBox.shrink()),
      ),
    );
    expect(service.processCalls, 0);

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    await tester.pump();
    expect(service.processCalls, 0);

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pump();
    expect(service.processCalls, 1);
  });
}
