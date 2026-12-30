import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:motolog/app/app_providers.dart';
import 'package:motolog/core/database/app_database.dart';
import 'package:motolog/features/ride_video/data/ride_video_service.dart';
import 'package:motolog/features/ride_video/domain/ride_video_project.dart';
import 'package:motolog/features/ride_video/domain/video_renderer.dart';
import 'package:motolog/features/ride_video/domain/video_template.dart';
import 'package:motolog/features/ride_video/presentation/ride_video_preview.dart';
import 'package:motolog/features/trips/data/trip_media_repository.dart';
import 'package:motolog/features/trips/domain/trip_media.dart';
import 'package:motolog/features/trips/domain/trip_repository.dart';
import 'package:motolog/logic/trip.dart';
import 'package:motolog/models.dart';
import 'package:motolog/screens/ride_video_export_screen.dart';
import 'package:motolog/ui.dart';

TripRecord _trip() => TripRecord(
  id: 'trip-1',
  vehicleId: 'v-1',
  startedAt: '2026-12-01T10:00:00.000Z',
  endedAt: '2026-12-01T10:30:00.000Z',
  distanceM: 12500,
  durationS: 1800,
  avgSpeedKmh: 25,
  maxSpeedKmh: 62.5,
  vehicleName: 'Vario 160',
  vehiclePlate: 'B 1234 XYZ',
  routePoints: [
    GpsPoint(lat: -6.2, lng: 106.8, timestampMs: 1000),
    GpsPoint(lat: -6.21, lng: 106.81, timestampMs: 2000),
    GpsPoint(lat: -6.22, lng: 106.82, timestampMs: 3000),
  ],
);

class _FakeRenderer implements RideVideoRenderer {
  _FakeRenderer({this.mode = 'complete'});
  final String mode;
  final List<String> cancelled = [];
  final List<double> progress = [];
  RideVideoRequest? lastRequest;

  @override
  Future<int> maxResolutionHeight() async => 720;

  @override
  Future<void> cancel(String taskId) async {
    cancelled.add(taskId);
  }

  @override
  Future<RideVideoResult> render(
    RideVideoRequest request, {
    required void Function(double progress) onProgress,
  }) async {
    lastRequest = request;
    progress.add(0.5);
    onProgress(0.5);
    if (mode == 'cancel') {
      onProgress(1);
      return const RideVideoResult.cancelled();
    }
    if (mode == 'low_memory') {
      throw RideVideoException('Memori kurang.', lowMemory: true);
    }
    if (mode == 'fail') {
      throw RideVideoException('Render video gagal. Coba lagi.');
    }
    if (mode == 'throw_raw') {
      throw StateError('boom');
    }
    final file = File(request.outputPath);
    await file.parent.create(recursive: true);
    await file.writeAsBytes(List.filled(1024, 7));
    onProgress(1);
    return RideVideoResult.completed(request.outputPath);
  }
}

class _FakeTripRepository implements TripRepository {
  _FakeTripRepository(this.trip);
  final TripRecord trip;

  @override
  Future<TripsResult> cached() async => TripsResult([trip]);

  @override
  Future<TripsResult> refresh() async => TripsResult([trip]);

  @override
  Future<void> addPoint(String sessionId, int sequence, GpsPoint point) async {}

  @override
  Future<void> discardRecording(String sessionId) async {}

  @override
  Future<TripRecord> finishRecording({
    required String sessionId,
    required String vehicleId,
    required int startedAtMs,
    required int endedAtMs,
    required List<GpsPoint> points,
  }) => throw UnimplementedError();

  @override
  Future<RecordingSession?> unfinishedRecording() async => null;

  @override
  Future<String> startRecording({
    required String vehicleId,
    required int startedAtMs,
  }) => throw UnimplementedError();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('video formats scale to even dimensions under max height', () {
    expect(RideVideoFormat.portrait.scaledHeight(720), 720);
    expect(RideVideoFormat.portrait.scaledWidth(720), 404);
    expect(RideVideoFormat.portrait.scaledHeight(1080), 1080);
    expect(RideVideoFormat.portrait.scaledWidth(1080), 608);
    expect(RideVideoFormat.landscape.scaledWidth(720), 1280);
    expect(RideVideoFormat.landscape.scaledHeight(720), 720);
    expect(RideVideoFormat.square.scaledWidth(720), 720);
    expect(RideVideoFormat.square.scaledHeight(720), 720);
    expect(RideVideoFormat.fromId('unknown'), RideVideoFormat.portrait);
    expect(
      RideVideoTemplate.fromId('social_media'),
      RideVideoTemplate.socialMedia,
    );
    expect(RideVideoTemplate.fromId(null), RideVideoTemplate.cinematic);
  });

  test('normalizeRoutePoints handles empty, single, invalid and bounds', () {
    expect(normalizeRoutePoints(const []), isEmpty);
    expect(
      normalizeRoutePoints([
        GpsPoint(lat: -6.2, lng: 106.8, timestampMs: 1),
      ]).single.x,
      0.5,
    );
    final valid = normalizeRoutePoints([
      GpsPoint(lat: -6.2, lng: 106.8, timestampMs: 1),
      GpsPoint(lat: -6.3, lng: 106.9, timestampMs: 2),
      GpsPoint(lat: 200, lng: 106.9, timestampMs: 3),
    ]);
    expect(valid.length, 2);
    for (final point in valid) {
      expect(point.x, inInclusiveRange(0, 1));
      expect(point.y, inInclusiveRange(0, 1));
    }
    // North-most point maps to top (smaller y).
    expect(valid.first.y, lessThan(valid.last.y));
  });

  test('buildRideVideoRequest builds dimensions, stats and template', () {
    final request = buildRideVideoRequest(
      taskId: 'task-1',
      outputPath: '/tmp/ride.mp4',
      trip: _trip(),
      template: RideVideoTemplate.socialMedia,
      format: RideVideoFormat.square,
      maxHeight: 720,
    );
    expect(request.width, 720);
    expect(request.height, 720);
    expect(request.templateId, 'social_media');
    expect(request.durationSeconds, 7);
    expect(request.title, 'Vario 160');
    expect(request.routePoints.length, 3);
    expect(request.toMap()['width'], 720);
    final blankTitle = buildRideVideoRequest(
      taskId: 'task-2',
      outputPath: '/tmp/ride.mp4',
      trip: TripRecord(
        id: 'trip-2',
        vehicleId: '',
        startedAt: '2026-12-01T10:00:00.000Z',
        endedAt: '2026-12-01T10:00:00.000Z',
        distanceM: 0,
        durationS: 0,
        avgSpeedKmh: 0,
        maxSpeedKmh: 0,
        vehicleName: '  ',
        vehiclePlate: null,
        routePoints: const [],
      ),
      template: RideVideoTemplate.cinematic,
      format: RideVideoFormat.portrait,
      maxHeight: 1080,
    );
    expect(blankTitle.title, 'Perjalanan MotoLog');
    expect(blankTitle.routePoints, isEmpty);
  });

  test(
    'service exports MP4, moves to output dir and cleans temp file',
    () async {
      final root = await Directory.systemTemp.createTemp('motolog_video_test');
      addTearDown(() => root.delete(recursive: true));
      final tempDir = Directory('${root.path}/temp');
      final outputDir = Directory('${root.path}/out');
      final renderer = _FakeRenderer();
      final service = RideVideoService(
        renderer,
        tempDirProvider: () async => tempDir,
        outputDirProvider: () async => outputDir,
      );
      final progress = <double>[];
      final result = await service.export(
        taskId: '12345678-abcd-ef00-1122-334455667788',
        trip: _trip(),
        template: RideVideoTemplate.cinematic,
        format: RideVideoFormat.portrait,
        onProgress: progress.add,
      );
      expect(result.cancelled, isFalse);
      expect(
        result.path,
        startsWith('${outputDir.path}/motolog-vario-160-12345678.mp4'),
      );
      expect(result.sizeBytes, 1024);
      expect(File(result.path!).existsSync(), isTrue);
      expect(
        File(
          '${tempDir.path}/ride_12345678-abcd-ef00-1122-334455667788.mp4',
        ).existsSync(),
        isFalse,
      );
      expect(progress, [0.5, 1]);
    },
  );

  test('service cleans temp file on cancel and failure', () async {
    final root = await Directory.systemTemp.createTemp('motolog_video_test');
    addTearDown(() => root.delete(recursive: true));
    final tempDir = Directory('${root.path}/temp');
    final outputDir = Directory('${root.path}/out');
    const taskId = 'aaaaaaaa-bbbb-cccc-dddd-eeeeeeeeeeee';
    final tempFile = File('${tempDir.path}/ride_$taskId.mp4');

    final cancelledService = RideVideoService(
      _FakeRenderer(mode: 'cancel'),
      tempDirProvider: () async => tempDir,
      outputDirProvider: () async => outputDir,
    );
    final cancelled = await cancelledService.export(
      taskId: taskId,
      trip: _trip(),
      template: RideVideoTemplate.cinematic,
      format: RideVideoFormat.portrait,
      onProgress: (_) {},
    );
    expect(cancelled.cancelled, isTrue);
    expect(cancelled.path, isNull);
    expect(tempFile.existsSync(), isFalse);

    final failingService = RideVideoService(
      _FakeRenderer(mode: 'low_memory'),
      tempDirProvider: () async => tempDir,
      outputDirProvider: () async => outputDir,
    );
    await expectLater(
      failingService.export(
        taskId: taskId,
        trip: _trip(),
        template: RideVideoTemplate.cinematic,
        format: RideVideoFormat.portrait,
        onProgress: (_) {},
      ),
      throwsA(
        isA<RideVideoException>()
            .having((error) => error.lowMemory, 'lowMemory', isTrue)
            .having((error) => error.message, 'message', contains('Memori')),
      ),
    );
    expect(tempFile.existsSync(), isFalse);

    final rawFailService = RideVideoService(
      _FakeRenderer(mode: 'throw_raw'),
      tempDirProvider: () async => tempDir,
      outputDirProvider: () async => outputDir,
    );
    await expectLater(
      rawFailService.export(
        taskId: taskId,
        trip: _trip(),
        template: RideVideoTemplate.cinematic,
        format: RideVideoFormat.portrait,
        onProgress: (_) {},
      ),
      throwsA(
        isA<RideVideoException>().having(
          (error) => error.message,
          'message',
          'Render video gagal. Coba lagi.',
        ),
      ),
    );
  });

  test('build request forwards audio and media attachments', () {
    final request = buildRideVideoRequest(
      taskId: 'task-9',
      outputPath: '/tmp/ride.mp4',
      trip: _trip(),
      template: RideVideoTemplate.cinematic,
      format: RideVideoFormat.portrait,
      maxHeight: 720,
      audioPath: '/tmp/music.m4a',
      media: const [
        RideVideoAttachment(kind: 'image', path: '/tmp/a.jpg'),
        RideVideoAttachment(kind: 'video', path: '/tmp/b.mp4'),
      ],
    );
    final map = request.toMap();
    expect(map['audioPath'], '/tmp/music.m4a');
    expect((map['media'] as List).length, 2);
    expect((map['media'] as List).first, {
      'kind': 'image',
      'path': '/tmp/a.jpg',
    });
  });

  test('service copies bundled music and keeps existing media only', () async {
    final root = await Directory.systemTemp.createTemp('motolog_video_media');
    addTearDown(() => root.delete(recursive: true));
    final tempDir = Directory('${root.path}/temp');
    final outputDir = Directory('${root.path}/out');
    final image = File('${root.path}/photo.jpg')..writeAsBytesSync([1, 2, 3]);
    final missing = '${root.path}/missing.jpg';
    final renderer = _FakeRenderer();
    final service = RideVideoService(
      renderer,
      tempDirProvider: () async => tempDir,
      outputDirProvider: () async => outputDir,
    );
    await service.export(
      taskId: '12345678-abcd-ef00-1122-334455667788',
      trip: _trip(),
      template: RideVideoTemplate.cinematic,
      format: RideVideoFormat.portrait,
      music: RideVideoMusic.loFi,
      media: [
        RideVideoAttachment(kind: 'image', path: image.path),
        RideVideoAttachment(kind: 'image', path: missing),
      ],
      onProgress: (_) {},
    );
    final request = renderer.lastRequest!;
    expect(request.audioPath, endsWith('/music_lo_fi.m4a'));
    expect(File(request.audioPath!).lengthSync(), greaterThan(1000));
    expect(request.media.length, 1);
    expect(request.media.single.path, image.path);
    expect(RideVideoMusic.fromId('night_drive'), RideVideoMusic.nightDrive);
    expect(RideVideoMusic.fromId('unknown'), RideVideoMusic.loFi);
  });

  test('trip media repository copies, lists and deletes files', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final root = await Directory.systemTemp.createTemp('motolog_media_repo');
    addTearDown(() => root.delete(recursive: true));
    final source = File('${root.path}/source.jpg')..writeAsBytesSync([9, 8, 7]);
    final repo = DriftTripMediaRepository(
      db,
      mediaRootProvider: () async => Directory('${root.path}/media'),
    );
    await db
        .into(db.vehicles)
        .insert(
          VehiclesCompanion.insert(
            id: 'v-1',
            name: 'Vario',
            licensePlate: 'B 1',
          ),
        );
    await db
        .into(db.rideSessions)
        .insert(
          RideSessionsCompanion.insert(
            id: 'trip-1',
            vehicleId: 'v-1',
            startedAt: DateTime(2026, 12, 1),
            endedAt: DateTime(2026, 12, 1),
          ),
        );
    final added = await repo.addFile(
      tripId: 'trip-1',
      sourcePath: source.path,
      type: TripMediaType.image,
    );
    expect(added.path, startsWith('${root.path}/media/trip-1/'));
    expect(File(added.path).existsSync(), isTrue);
    expect((await repo.list('trip-1')).single.id, added.id);
    await repo.delete(added);
    expect(await repo.list('trip-1'), isEmpty);
    expect(File(added.path).existsSync(), isFalse);
  });

  testWidgets('RideVideoPreview paints all templates without errors', (
    tester,
  ) async {
    final data = RideVideoPreviewData(
      title: 'Vario 160',
      dateText: '1 Des 2026',
      distanceText: '12,5 km',
      durationText: '30 m 0 d',
      avgSpeedText: '25 km/j',
      maxSpeedText: '63 km/j',
      routePoints: normalizeRoutePoints(_trip().routePoints),
    );
    for (final template in RideVideoTemplate.values) {
      await tester.pumpWidget(
        MaterialApp(
          theme: buildMotoLogTheme(Brightness.dark),
          home: MediaQuery(
            data: const MediaQueryData(disableAnimations: true),
            child: Scaffold(
              body: SizedBox(
                width: 360,
                height: 640,
                child: RideVideoPreview(
                  data: data,
                  template: template,
                  format: RideVideoFormat.portrait,
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('RideVideoExportScreen renders, reports progress and completes', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          tripRepositoryProvider.overrideWithValue(
            _FakeTripRepository(_trip()),
          ),
          tripMediaRepositoryProvider.overrideWithValue(
            _EmptyMediaRepository(),
          ),
          rideVideoServiceProvider.overrideWithValue(_FakeExportService()),
        ],
        child: MaterialApp(
          theme: buildMotoLogTheme(Brightness.dark),
          home: const RideVideoExportScreen(
            tripId: 'trip-1',
            template: RideVideoTemplate.socialMedia,
            format: RideVideoFormat.square,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Video siap'), findsOneWidget);
    expect(find.text('Bagikan Video'), findsOneWidget);
    expect(find.textContaining('2,00 MB'), findsOneWidget);
  });
}

class _EmptyMediaRepository implements TripMediaRepository {
  @override
  Future<List<TripMedia>> list(String tripId) async => const [];

  @override
  Future<TripMedia> addFile({
    required String tripId,
    required String sourcePath,
    required TripMediaType type,
  }) => throw UnimplementedError();

  @override
  Future<void> delete(TripMedia media) async {}
}

class _FakeExportService extends RideVideoService {
  _FakeExportService() : super(_FakeRenderer());

  @override
  Future<RideVideoExport> export({
    required String taskId,
    required TripRecord trip,
    required RideVideoTemplate template,
    required RideVideoFormat format,
    required void Function(double progress) onProgress,
    RideVideoMusic music = RideVideoMusic.none,
    List<RideVideoAttachment> media = const [],
  }) async {
    onProgress(0.5);
    onProgress(1);
    return const RideVideoExport.completed(
      path: '/tmp/motolog-video.mp4',
      sizeBytes: 2 * 1024 * 1024,
    );
  }
}
