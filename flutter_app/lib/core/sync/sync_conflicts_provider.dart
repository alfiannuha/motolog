import 'package:drift/drift.dart' show OrderingTerm;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/app_providers.dart';
import '../database/app_database.dart';

final syncConflictsProvider = StreamProvider<List<SyncQueueRow>>((ref) {
  final db = ref.watch(databaseProvider);
  return (db.select(db.syncQueue)
        ..where((row) => row.status.equals('conflict'))
        ..orderBy([(row) => OrderingTerm.asc(row.id)]))
      .watch();
});

final syncQueueProvider = StreamProvider<List<SyncQueueRow>>((ref) {
  final db = ref.watch(databaseProvider);
  return (db.select(
    db.syncQueue,
  )..orderBy([(row) => OrderingTerm.asc(row.id)])).watch();
});
