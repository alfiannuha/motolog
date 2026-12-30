import 'dart:io';

import 'package:drift/drift.dart';
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

import '../../../core/database/app_database.dart';
import '../domain/trip_media.dart';

class DriftTripMediaRepository implements TripMediaRepository {
  DriftTripMediaRepository(
    this._db, {
    Future<Directory> Function()? mediaRootProvider,
  }) : _mediaRootProvider =
           mediaRootProvider ??
           (() async => Directory(
             '${(await getApplicationDocumentsDirectory()).path}/trip_media',
           ));

  final AppDatabase _db;
  final Future<Directory> Function() _mediaRootProvider;

  @override
  Future<List<TripMedia>> list(String tripId) async {
    final rows =
        await (_db.select(_db.tripMediaItems)
              ..where((row) => row.tripId.equals(tripId))
              ..orderBy([(row) => OrderingTerm.asc(row.createdAtMs)]))
            .get();
    return rows
        .map(
          (row) => TripMedia(
            id: row.id,
            tripId: row.tripId,
            type: row.mediaType == TripMediaType.video.name
                ? TripMediaType.video
                : TripMediaType.image,
            path: row.path,
            createdAtMs: row.createdAtMs,
          ),
        )
        .toList();
  }

  @override
  Future<TripMedia> addFile({
    required String tripId,
    required String sourcePath,
    required TripMediaType type,
  }) async {
    final source = File(sourcePath);
    if (!await source.exists()) {
      throw const FileSystemException('File media tidak ditemukan.');
    }
    final id = const Uuid().v4();
    final root = await _mediaRootProvider();
    final dir = Directory('${root.path}/$tripId');
    if (!await dir.exists()) await dir.create(recursive: true);
    final rawName = sourcePath.split(RegExp(r'[/\\]')).last;
    final dot = rawName.lastIndexOf('.');
    final ext = dot > 0 ? rawName.substring(dot + 1).toLowerCase() : null;
    final dest = File('${dir.path}/$id${ext == null ? '' : '.$ext'}');
    await source.copy(dest.path);
    final createdAtMs = DateTime.now().millisecondsSinceEpoch;
    await _db
        .into(_db.tripMediaItems)
        .insert(
          TripMediaItemsCompanion.insert(
            id: id,
            tripId: tripId,
            mediaType: type.name,
            path: dest.path,
            createdAtMs: createdAtMs,
          ),
        );
    return TripMedia(
      id: id,
      tripId: tripId,
      type: type,
      path: dest.path,
      createdAtMs: createdAtMs,
    );
  }

  @override
  Future<void> delete(TripMedia media) async {
    await (_db.delete(
      _db.tripMediaItems,
    )..where((row) => row.id.equals(media.id))).go();
    try {
      final file = File(media.path);
      if (await file.exists()) await file.delete();
    } catch (_) {
      // Removing the DB row is enough; orphaned file cleanup is best effort.
    }
  }
}
