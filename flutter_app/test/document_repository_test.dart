import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:motolog/core/database/app_database.dart';
import 'package:motolog/features/documents/data/document_repository_impl.dart';
import 'package:motolog/features/documents/domain/document_models.dart';
import 'package:motolog/features/documents/domain/document_types.dart';
import 'package:motolog/features/documents/domain/notification_scheduler.dart';

class _FakeScheduler implements DocumentNotificationScheduler {
  final scheduled = <({int id, DateTime when, String title})>[];
  final cancelled = <int>[];

  @override
  Future<void> schedule({
    required int id,
    required DateTime when,
    required String title,
    required String body,
    required String payload,
  }) async {
    scheduled.add((id: id, when: when, title: title));
  }

  @override
  Future<void> cancelMany(Iterable<int> ids) async {
    cancelled.addAll(ids);
  }
}

void main() {
  late AppDatabase db;
  late _FakeScheduler scheduler;
  late DriftDocumentRepository repo;
  late Directory tempDir;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    scheduler = _FakeScheduler();
    tempDir = await Directory.systemTemp.createTemp('motolog_docs_');
    repo = DriftDocumentRepository(
      db,
      scheduler,
      documentsDirectory: () async => tempDir,
    );
    await db
        .into(db.vehicles)
        .insert(
          VehiclesCompanion.insert(
            id: 'v1',
            name: 'Vario',
            licensePlate: 'B 1234 XYZ',
          ),
        );
  });

  tearDown(() async {
    await db.close();
    if (await tempDir.exists()) await tempDir.delete(recursive: true);
  });

  test('seeds built-in types and supports custom type CRUD', () async {
    await repo.ensureSeeded();
    final types = await repo.documentTypes();
    expect(types.map((t) => t.id), contains('doctype_stnk'));
    expect(types.length, builtInDocumentTypes.length);

    final created = await repo.saveDocumentType(
      const DocumentType(
        id: '',
        name: 'Kartu Parkir',
        allowsExpiration: true,
        fields: [DocumentFieldDef(key: 'zone', label: 'Zona')],
      ),
    );
    expect(created.id, startsWith('doctype_'));
    expect(created.isBuiltIn, isFalse);
    expect(created.fields.single.key, 'zone');
    expect((await repo.documentTypes()).any((t) => t.id == created.id), isTrue);

    await repo.saveDocumentType(created.copyWith(name: 'Kartu Parkir Baru'));
    final updated = (await repo.documentTypes())
        .firstWhere((t) => t.id == created.id);
    expect(updated.name, 'Kartu Parkir Baru');

    await repo.deleteDocumentType(created.id);
    expect((await repo.documentTypes()).any((t) => t.id == created.id), isFalse);

    await expectLater(
      repo.deleteDocumentType('doctype_stnk'),
      throwsA(isA<ArgumentError>()),
    );
  });

  test('creates document, assigns uuid, validates input and persists reminders',
      () async {
    await expectLater(
      repo.createDocument(
        const DocumentRecord(id: '', vehicleId: 'v1', name: '  '),
      ),
      throwsA(isA<ArgumentError>()),
    );
    await expectLater(
      repo.createDocument(
        const DocumentRecord(id: '', vehicleId: 'missing', name: 'STNK'),
      ),
      throwsA(isA<ArgumentError>()),
    );

    final created = await repo.createDocument(
      const DocumentRecord(
        id: '',
        vehicleId: 'v1',
        name: 'STNK Vario',
        typeId: 'doctype_stnk',
        expirationDate: '2090-03-15',
        reminderLeadMonths: 3,
        reminderRepeatMonths: 1,
        additionalReminderDays: [7, 1],
        reminderTime: '18:30',
        customFields: {'registration_number': '123'},
      ),
    );
    expect(created.id, isNotEmpty);
    expect(created.syncStatus, 'pending');
    expect(created.additionalReminderDays, [7, 1]);

    final reminders = await repo.remindersFor(created.id);
    expect(reminders.map((r) => r.dueDate).toList(), [
      '2089-12-15',
      '2090-01-15',
      '2090-02-15',
      '2090-03-08',
      '2090-03-14',
    ]);
    expect(scheduler.scheduled.length, 5);
    expect(scheduler.scheduled.first.when.hour, 18);
    expect(scheduler.scheduled.first.when.minute, 30);
    expect(
      scheduler.scheduled.map((e) => e.id).toSet().length,
      5,
    );

    // Re-saving the same data replaces rows (no duplicates) and cancels old ids.
    final before = scheduler.cancelled.length;
    await repo.updateDocument(created.copyWith(notes: 'Catatan'));
    expect((await repo.remindersFor(created.id)).length, 5);
    expect(scheduler.cancelled.length, before + 5);

    await repo.updateDocument(created.copyWith(reminderEnabled: false));
    expect(await repo.remindersFor(created.id), isEmpty);

    await repo.deleteDocument(created.id);
    expect(await repo.documentById(created.id), isNull);
    expect((await repo.documents()).isEmpty, isTrue);
  });

  test('explicit renewal records history, direct edit does not', () async {
    final doc = await repo.createDocument(
      const DocumentRecord(
        id: '',
        vehicleId: 'v1',
        name: 'STNK Vario',
        expirationDate: '2090-03-15',
      ),
    );

    final edited = await repo.setExpirationDate(doc.id, '2090-06-15');
    expect(edited.expirationDate, '2090-06-15');
    expect(await repo.watchHistory(doc.id).first, isEmpty);

    await repo.renewDocument(
      documentId: doc.id,
      newExpirationDate: '2091-03-15',
      renewalDate: '2090-06-10',
      note: 'Perpanjang di Samsat',
    );
    final history = await repo.watchHistory(doc.id).first;
    expect(history.length, 1);
    expect(history.single.previousExpirationDate, '2090-06-15');
    expect(history.single.newExpirationDate, '2091-03-15');
    expect(history.single.renewalDate, '2090-06-10');
    final renewed = await repo.documentById(doc.id);
    expect(renewed!.expirationDate, '2091-03-15');
    expect(renewed.lastRenewalDate, '2090-06-10');

    // Renewing a document without previous expiration records no history.
    final fresh = await repo.createDocument(
      const DocumentRecord(id: '', vehicleId: 'v1', name: 'BPKB'),
    );
    await repo.renewDocument(
      documentId: fresh.id,
      newExpirationDate: '2091-01-01',
      renewalDate: '2090-12-01',
    );
    expect(await repo.watchHistory(fresh.id).first, isEmpty);

    await expectLater(
      repo.renewDocument(
        documentId: doc.id,
        newExpirationDate: 'bukan-tanggal',
        renewalDate: '2090-12-01',
      ),
      throwsA(isA<ArgumentError>()),
    );
  });

  test('rescheduleAll rebuilds persisted reminders and notifications', () async {
    final doc = await repo.createDocument(
      const DocumentRecord(
        id: '',
        vehicleId: 'v1',
        name: 'STNK Vario',
        expirationDate: '2090-03-15',
      ),
    );
    scheduler.scheduled.clear();
    await (db.delete(db.documentReminders)).go();

    await repo.rescheduleAll();

    expect((await repo.remindersFor(doc.id)).length, 5);
    expect(scheduler.scheduled.length, 5);
  });

  test('syncLegacyExpirations bridges dates without deleting or writing history',
      () async {
    await repo.syncLegacyExpirations('v1', {
      'doctype_stnk': '2090-03-15',
      'doctype_emission': null,
    });
    final docs = await repo.documents(vehicleId: 'v1');
    expect(docs, hasLength(1));
    expect(docs.single.typeId, 'doctype_stnk');
    expect(docs.single.expirationDate, '2090-03-15');
    expect(docs.single.name, 'STNK');

    await repo.syncLegacyExpirations('v1', {'doctype_stnk': '2091-03-15'});
    final updated = (await repo.documents(vehicleId: 'v1')).single;
    expect(updated.expirationDate, '2091-03-15');
    expect(await repo.watchHistory(updated.id).first, isEmpty);

    await repo.syncLegacyExpirations('v1', {'doctype_stnk': null});
    expect(await repo.documents(vehicleId: 'v1'), hasLength(1));
  });

  test('copies attachments into app storage and removes them', () async {
    final doc = await repo.createDocument(
      const DocumentRecord(id: '', vehicleId: 'v1', name: 'STNK Vario'),
    );
    final source = File('${tempDir.path}/foto stnk.jpg');
    await source.writeAsBytes([1, 2, 3]);

    final withAttachment = await repo.addAttachment(
      documentId: doc.id,
      sourcePath: source.path,
      fileName: 'foto stnk.jpg',
      mime: 'image/jpeg',
    );
    final attachment = withAttachment.attachments.single;
    expect(attachment.name, 'foto stnk.jpg');
    expect(attachment.isImage, isTrue);
    expect(attachment.relativePath, startsWith('documents/${doc.id}/'));
    final resolved = await repo.resolveAttachmentPath(attachment);
    expect(File(resolved).existsSync(), isTrue);
    expect(await File(resolved).readAsBytes(), [1, 2, 3]);

    final removed = await repo.removeAttachment(
      documentId: doc.id,
      attachmentId: attachment.id,
    );
    expect(removed.attachments, isEmpty);
    expect(File(resolved).existsSync(), isFalse);

    await expectLater(
      repo.addAttachment(
        documentId: doc.id,
        sourcePath: '${tempDir.path}/missing.pdf',
        fileName: 'missing.pdf',
        mime: 'application/pdf',
      ),
      throwsA(isA<ArgumentError>()),
    );
  });
}
