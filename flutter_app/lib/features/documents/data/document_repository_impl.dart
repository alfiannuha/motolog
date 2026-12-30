import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

import '../../../core/database/app_database.dart';
import '../domain/document_models.dart';
import '../domain/document_reminder_engine.dart';
import '../domain/document_repository.dart';
import '../domain/document_types.dart';
import '../domain/notification_scheduler.dart';
import '../domain/month_calendar.dart';

const _uuid = Uuid();

class DriftDocumentRepository implements DocumentRepository {
  DriftDocumentRepository(
    this._db,
    this._scheduler, {
    Future<Directory> Function()? documentsDirectory,
  }) : _documentsDirectory =
           documentsDirectory ?? getApplicationDocumentsDirectory;

  final AppDatabase _db;
  final DocumentNotificationScheduler _scheduler;
  final Future<Directory> Function() _documentsDirectory;
  Future<void>? _seedFuture;

  @override
  Future<void> ensureSeeded() => _seedFuture ??= _seed();

  Future<void> _seed() async {
    final now = DateTime.now();
    for (final type in builtInDocumentTypes) {
      await _db
          .into(_db.documentTypes)
          .insert(
            DocumentTypesCompanion.insert(
              id: type.id,
              name: type.name,
              iconKey: Value(type.iconKey),
              isBuiltIn: const Value(true),
              allowsExpiration: Value(type.allowsExpiration),
              fieldsJson: Value(
                jsonEncode(type.fields.map((f) => f.toJson()).toList()),
              ),
              defaultLeadMonths: Value(type.defaultLeadMonths),
              defaultRepeatMonths: Value(type.defaultRepeatMonths),
              sortOrder: Value(type.sortOrder),
              createdAt: Value(now),
              updatedAt: Value(now),
            ),
            mode: InsertMode.insertOrIgnore,
          );
    }
  }

  @override
  Future<void> rescheduleAll() async {
    await ensureSeeded();
    final rows = await (_db.select(
      _db.vehicleDocumentRecords,
    )..where((row) => row.deletedAt.isNull())).get();
    for (final row in rows) {
      await _syncReminders(_toRecord(row));
    }
  }

  @override
  Stream<List<DocumentType>> watchDocumentTypes() {
    return (_db.select(_db.documentTypes)
          ..where((row) => row.deletedAt.isNull() & row.isActive.equals(true))
          ..orderBy([
            (row) => OrderingTerm.asc(row.sortOrder),
            (row) => OrderingTerm.asc(row.name),
          ]))
        .watch()
        .asyncMap((_) => documentTypes());
  }

  @override
  Future<List<DocumentType>> documentTypes() async {
    await ensureSeeded();
    final rows =
        await (_db.select(_db.documentTypes)
              ..where((row) => row.deletedAt.isNull() & row.isActive.equals(true))
              ..orderBy([
                (row) => OrderingTerm.asc(row.sortOrder),
                (row) => OrderingTerm.asc(row.name),
              ]))
            .get();
    return rows.map(_toType).toList();
  }

  DocumentType _toType(DocumentTypeRow row) {
    final fields = ((jsonDecode(row.fieldsJson) as List?) ?? const [])
        .whereType<Map>()
        .map((json) => DocumentFieldDef.fromJson(json.cast<String, dynamic>()))
        .toList();
    return DocumentType(
      id: row.id,
      name: row.name,
      iconKey: row.iconKey,
      isBuiltIn: row.isBuiltIn,
      allowsExpiration: row.allowsExpiration,
      fields: fields,
      defaultLeadMonths: row.defaultLeadMonths,
      defaultRepeatMonths: row.defaultRepeatMonths,
      sortOrder: row.sortOrder,
    );
  }

  @override
  Future<DocumentType> saveDocumentType(DocumentType type) async {
    final name = type.name.trim();
    if (name.isEmpty) throw ArgumentError('Nama tipe dokumen wajib diisi');
    await ensureSeeded();
    final existing = await (_db.select(
      _db.documentTypes,
    )..where((row) => row.id.equals(type.id))).getSingleOrNull();
    final id = type.id.isEmpty || type.id == 'new'
        ? 'doctype_${_uuid.v4()}'
        : type.id;
    final isBuiltIn = existing?.isBuiltIn ?? false;
    final fields = type.fields
        .where((field) => field.key.trim().isNotEmpty)
        .toList();
    final now = DateTime.now();
    await _db
        .into(_db.documentTypes)
        .insertOnConflictUpdate(
          DocumentTypesCompanion(
            id: Value(id),
            name: Value(name),
            iconKey: Value(type.iconKey),
            isBuiltIn: Value(isBuiltIn),
            allowsExpiration: Value(type.allowsExpiration),
            fieldsJson: Value(
              jsonEncode(fields.map((f) => f.toJson()).toList()),
            ),
            defaultLeadMonths: Value(type.defaultLeadMonths),
            defaultRepeatMonths: Value(type.defaultRepeatMonths),
            sortOrder: Value(
              existing?.sortOrder ?? (isBuiltIn ? type.sortOrder : 50),
            ),
            isActive: const Value(true),
            createdAt: Value(existing?.createdAt ?? now),
            updatedAt: Value(now),
            deletedAt: const Value(null),
          ),
        );
    final row = await (_db.select(
      _db.documentTypes,
    )..where((row) => row.id.equals(id))).getSingle();
    return _toType(row);
  }

  @override
  Future<void> deleteDocumentType(String id) async {
    final existing = await (_db.select(
      _db.documentTypes,
    )..where((row) => row.id.equals(id))).getSingleOrNull();
    if (existing == null) return;
    if (existing.isBuiltIn) {
      throw ArgumentError('Tipe dokumen bawaan tidak dapat dihapus');
    }
    await (_db.update(_db.documentTypes)..where((row) => row.id.equals(id)))
        .write(
          DocumentTypesCompanion(
            deletedAt: Value(DateTime.now()),
            updatedAt: Value(DateTime.now()),
          ),
        );
  }

  @override
  Stream<List<DocumentRecord>> watchDocuments({String? vehicleId}) {
    final query = _db.select(_db.vehicleDocumentRecords)
      ..where((row) => row.deletedAt.isNull())
      ..orderBy([(row) => OrderingTerm.asc(row.createdAt)]);
    if (vehicleId != null) {
      query.where((row) => row.vehicleId.equals(vehicleId));
    }
    return query.watch().asyncMap((_) => documents(vehicleId: vehicleId));
  }

  @override
  Future<List<DocumentRecord>> documents({String? vehicleId}) async {
    await ensureSeeded();
    final query = _db.select(_db.vehicleDocumentRecords)
      ..where((row) => row.deletedAt.isNull())
      ..orderBy([(row) => OrderingTerm.asc(row.createdAt)]);
    if (vehicleId != null) {
      query.where((row) => row.vehicleId.equals(vehicleId));
    }
    final rows = await query.get();
    return rows.map(_toRecord).toList();
  }

  @override
  Stream<DocumentRecord?> watchDocument(String id) {
    return (_db.select(
      _db.vehicleDocumentRecords,
    )..where((row) => row.id.equals(id))).watchSingleOrNull().asyncMap((row) {
      if (row == null || row.deletedAt != null) return null;
      return _toRecord(row);
    });
  }

  @override
  Future<DocumentRecord?> documentById(String id) async {
    await ensureSeeded();
    final row = await (_db.select(
      _db.vehicleDocumentRecords,
    )..where((row) => row.id.equals(id))).getSingleOrNull();
    if (row == null || row.deletedAt != null) return null;
    return _toRecord(row);
  }

  DocumentRecord _toRecord(VehicleDocumentRow row) {
    final customFields = <String, String>{};
    final decodedFields = jsonDecode(row.customFieldsJson);
    if (decodedFields is Map) {
      for (final entry in decodedFields.entries) {
        customFields['${entry.key}'] = '${entry.value ?? ''}';
      }
    }
    final attachments = ((jsonDecode(row.attachmentsJson) as List?) ?? const [])
        .whereType<Map>()
        .map(
          (json) =>
              DocumentAttachment.fromJson(json.cast<String, dynamic>()),
        )
        .toList();
    return DocumentRecord(
      id: row.id,
      vehicleId: row.vehicleId,
      typeId: row.typeId,
      name: row.name,
      documentNumber: row.documentNumber,
      issueDate: row.issueDate,
      validFrom: row.validFrom,
      expirationDate: row.expirationDate,
      lastRenewalDate: row.lastRenewalDate,
      reminderEnabled: row.reminderEnabled,
      reminderLeadMonths: row.reminderLeadMonths,
      reminderRepeatMonths: row.reminderRepeatMonths,
      additionalReminderDays: _intList(row.additionalReminderDaysJson),
      afterExpirationDays: _intList(row.afterExpirationDaysJson),
      reminderTime: row.reminderTime,
      nextReminderOverride: row.nextReminderOverride,
      notes: row.notes,
      customFields: customFields,
      attachments: attachments,
      isActive: row.isActive,
      createdAt: row.createdAt,
      updatedAt: row.updatedAt,
      syncStatus: row.syncStatus,
    );
  }

  List<int> _intList(String raw) {
    final decoded = jsonDecode(raw);
    if (decoded is! List) return const [];
    final values = <int>[];
    for (final item in decoded) {
      final parsed = item is num ? item.toInt() : int.tryParse('$item');
      if (parsed != null && parsed > 0) values.add(parsed);
    }
    values.sort();
    return values;
  }

  VehicleDocumentRecordsCompanion _companion(
    DocumentRecord doc, {
    required bool insert,
  }) {
    return VehicleDocumentRecordsCompanion(
      id: Value(doc.id),
      vehicleId: Value(doc.vehicleId),
      typeId: Value(doc.typeId),
      name: Value(doc.name),
      documentNumber: Value(_nullableTrim(doc.documentNumber)),
      issueDate: Value(normalizeDateString(doc.issueDate)),
      validFrom: Value(normalizeDateString(doc.validFrom)),
      expirationDate: Value(normalizeDateString(doc.expirationDate)),
      lastRenewalDate: Value(normalizeDateString(doc.lastRenewalDate)),
      reminderEnabled: Value(doc.reminderEnabled),
      reminderLeadMonths: Value(doc.reminderLeadMonths.clamp(0, 120)),
      reminderRepeatMonths: Value(doc.reminderRepeatMonths.clamp(0, 120)),
      additionalReminderDaysJson: Value(jsonEncode(doc.additionalReminderDays)),
      afterExpirationDaysJson: Value(jsonEncode(doc.afterExpirationDays)),
      reminderTime: Value(doc.reminderTime),
      nextReminderOverride: Value(normalizeDateString(doc.nextReminderOverride)),
      notes: Value(_nullableTrim(doc.notes)),
      customFieldsJson: Value(jsonEncode(doc.customFields)),
      attachmentsJson: Value(
        jsonEncode(doc.attachments.map((a) => a.toJson()).toList()),
      ),
      isActive: Value(doc.isActive),
      createdAt: insert ? Value(doc.createdAt ?? DateTime.now()) : const Value.absent(),
      updatedAt: Value(DateTime.now()),
      syncStatus: Value(doc.syncStatus),
    );
  }

  String? _nullableTrim(String? value) {
    final trimmed = value?.trim();
    return trimmed == null || trimmed.isEmpty ? null : trimmed;
  }

  @override
  Future<DocumentRecord> createDocument(DocumentRecord draft) async {
    await ensureSeeded();
    final name = draft.name.trim();
    if (name.isEmpty) throw ArgumentError('Nama dokumen wajib diisi');
    if (draft.vehicleId.isEmpty) {
      throw ArgumentError('Kendaraan wajib dipilih');
    }
    final vehicleExists = await (_db.select(
      _db.vehicles,
    )..where((row) => row.id.equals(draft.vehicleId))).getSingleOrNull();
    if (vehicleExists == null) throw ArgumentError('Kendaraan tidak ditemukan');
    final now = DateTime.now();
    final doc = draft.copyWith(
      id: draft.id.isEmpty ? _uuid.v4() : draft.id,
      name: name,
      createdAt: now,
      updatedAt: now,
      syncStatus: 'pending',
    );
    await _db
        .into(_db.vehicleDocumentRecords)
        .insert(
          _companion(doc, insert: true).copyWith(
            syncStatus: Value('pending'),
            deletedAt: const Value(null),
          ),
        );
    await _syncReminders(doc);
    return doc;
  }

  @override
  Future<DocumentRecord> updateDocument(DocumentRecord document) async {
    await ensureSeeded();
    final existing = await documentById(document.id);
    if (existing == null) throw ArgumentError('Dokumen tidak ditemukan');
    final name = document.name.trim();
    if (name.isEmpty) throw ArgumentError('Nama dokumen wajib diisi');
    final updated = document.copyWith(
      name: name,
      createdAt: existing.createdAt,
      updatedAt: DateTime.now(),
      syncStatus: 'pending',
    );
    await (_db.update(
      _db.vehicleDocumentRecords,
    )..where((row) => row.id.equals(updated.id))).write(
      _companion(updated, insert: false).copyWith(syncStatus: const Value('pending')),
    );
    await _syncReminders(updated);
    return updated;
  }

  @override
  Future<DocumentRecord> setExpirationDate(
    String documentId,
    String? expirationDate,
  ) async {
    final existing = await documentById(documentId);
    if (existing == null) throw ArgumentError('Dokumen tidak ditemukan');
    // Deliberately does not create renewal history.
    return updateDocument(
      existing.copyWith(
        expirationDate: normalizeDateString(expirationDate),
        clearExpirationDate: expirationDate == null,
      ),
    );
  }

  @override
  Future<void> syncLegacyExpirations(
    String vehicleId,
    Map<String, String?> expirationsByTypeId,
  ) async {
    await ensureSeeded();
    final types = {for (final type in await documentTypes()) type.id: type};
    final existing = await documents(vehicleId: vehicleId);
    for (final entry in expirationsByTypeId.entries) {
      final date = normalizeDateString(entry.value);
      if (date == null) continue;
      final type = types[entry.key];
      final match = existing
          .where((doc) => doc.typeId == entry.key)
          .firstOrNull;
      if (match != null) {
        if (match.expirationDate != date) {
          await setExpirationDate(match.id, date);
        }
      } else {
        await createDocument(
          DocumentRecord(
            id: '',
            vehicleId: vehicleId,
            typeId: entry.key,
            name: type?.name ?? entry.key,
            expirationDate: date,
            reminderLeadMonths: type?.defaultLeadMonths ?? 3,
            reminderRepeatMonths: type?.defaultRepeatMonths ?? 1,
          ),
        );
      }
    }
  }

  @override
  Future<DocumentRecord> renewDocument({
    required String documentId,
    required String newExpirationDate,
    required String renewalDate,
    String? note,
  }) async {
    final existing = await documentById(documentId);
    if (existing == null) throw ArgumentError('Dokumen tidak ditemukan');
    final normalizedNew = normalizeDateString(newExpirationDate);
    if (normalizedNew == null) {
      throw ArgumentError('Tanggal berlaku baru tidak valid');
    }
    final normalizedRenewal = normalizeDateString(renewalDate);
    if (normalizedRenewal == null) {
      throw ArgumentError('Tanggal perpanjangan tidak valid');
    }
    final previous = normalizeDateString(existing.expirationDate);
    final updated = await updateDocument(
      existing.copyWith(
        expirationDate: normalizedNew,
        lastRenewalDate: normalizedRenewal,
      ),
    );
    if (previous != null) {
      await _db
          .into(_db.documentRenewalHistory)
          .insert(
            DocumentRenewalHistoryCompanion.insert(
              id: _uuid.v4(),
              documentId: documentId,
              renewalDate: normalizedRenewal,
              previousExpirationDate: Value(previous),
              newExpirationDate: normalizedNew,
              note: Value(_nullableTrim(note)),
              createdAt: Value(DateTime.now()),
            ),
          );
    }
    return updated;
  }

  @override
  Future<void> setDocumentActive(String documentId, bool active) async {
    final existing = await documentById(documentId);
    if (existing == null) return;
    await updateDocument(existing.copyWith(isActive: active));
  }

  @override
  Future<void> deleteDocument(String documentId) async {
    final existing = await documentById(documentId);
    if (existing == null) return;
    await (_db.update(
      _db.vehicleDocumentRecords,
    )..where((row) => row.id.equals(documentId))).write(
      VehicleDocumentRecordsCompanion(
        deletedAt: Value(DateTime.now()),
        updatedAt: Value(DateTime.now()),
        syncStatus: const Value('pending'),
      ),
    );
    await _syncReminders(existing.copyWith(reminderEnabled: false));
  }

  @override
  Stream<List<DocumentRenewalHistoryEntry>> watchHistory(String documentId) {
    return (_db.select(_db.documentRenewalHistory)
          ..where((row) => row.documentId.equals(documentId))
          ..orderBy([
            (row) => OrderingTerm.desc(row.renewalDate),
            (row) => OrderingTerm.desc(row.createdAt),
          ]))
        .watch()
        .map(
          (rows) => rows
              .map(
                (row) => DocumentRenewalHistoryEntry(
                  id: row.id,
                  documentId: row.documentId,
                  renewalDate: row.renewalDate,
                  previousExpirationDate: row.previousExpirationDate,
                  newExpirationDate: row.newExpirationDate,
                  note: row.note,
                  createdAt: row.createdAt,
                ),
              )
              .toList(),
        );
  }

  @override
  Future<List<DocumentReminder>> remindersFor(String documentId) async {
    final rows = await (_db.select(_db.documentReminders)
          ..where((row) => row.documentId.equals(documentId))
          ..orderBy([(row) => OrderingTerm.asc(row.dueDate)]))
        .get();
    return rows
        .map(
          (row) => DocumentReminder(
            id: row.id,
            documentId: row.documentId,
            dueDate: row.dueDate,
            kind: ReminderKind.values.firstWhere(
              (kind) => kind.name == row.kind,
              orElse: () => ReminderKind.lead,
            ),
            notificationId: row.notificationId,
          ),
        )
        .toList();
  }

  Future<void> _syncReminders(DocumentRecord doc) async {
    final existingRows = await (_db.select(
      _db.documentReminders,
    )..where((row) => row.documentId.equals(doc.id))).get();
    final occurrences = computeDocumentReminders(doc);
    final now = DateTime.now();
    final today = dateOnly(now);
    final time = parseReminderTime(doc.reminderTime);

    await _db.transaction(() async {
      await (_db.delete(
        _db.documentReminders,
      )..where((row) => row.documentId.equals(doc.id))).go();
      for (final occurrence in occurrences) {
        await _db
            .into(_db.documentReminders)
            .insert(
              DocumentRemindersCompanion.insert(
                id: '${doc.id}|${occurrence.dueDate}',
                documentId: doc.id,
                dueDate: occurrence.dueDate,
                kind: occurrence.kind.name,
                notificationId: reminderNotificationId(
                  doc.id,
                  occurrence.dueDate,
                ),
                createdAt: Value(now),
              ),
            );
      }
    });

    try {
      await _scheduler.cancelMany(existingRows.map((row) => row.notificationId));
    } catch (_) {
      // Notification platform failures must not block data mutations.
    }

    for (final occurrence in occurrences) {
      if (occurrence.date.isBefore(today)) continue;
      final when = DateTime(
        occurrence.date.year,
        occurrence.date.month,
        occurrence.date.day,
        time.hour,
        time.minute,
      );
      if (!when.isAfter(now)) continue;
      try {
        await _scheduler.schedule(
          id: reminderNotificationId(doc.id, occurrence.dueDate),
          when: when,
          title: 'Pengingat ${doc.name}',
          body: occurrence.kind == ReminderKind.afterExpiration
              ? '${doc.name} sudah kedaluwarsa sejak ${doc.expirationDate}'
              : '${doc.name} berlaku sampai ${doc.expirationDate}',
          payload: doc.id,
        );
      } catch (_) {
        // Notification platform failures must not block data mutations.
      }
    }
  }

  @override
  Future<DocumentRecord> addAttachment({
    required String documentId,
    required String sourcePath,
    required String fileName,
    required String mime,
  }) async {
    final existing = await documentById(documentId);
    if (existing == null) throw ArgumentError('Dokumen tidak ditemukan');
    final source = File(sourcePath);
    if (!await source.exists()) {
      throw ArgumentError('File lampiran tidak ditemukan');
    }
    final safeName = fileName.replaceAll(RegExp(r'[^A-Za-z0-9._-]'), '_');
    final relativePath = 'documents/$documentId/${_uuid.v4()}_$safeName';
    final docsDir = await _documentsDirectory();
    final target = File('${docsDir.path}/$relativePath');
    await target.parent.create(recursive: true);
    await source.copy(target.path);
    final attachment = DocumentAttachment(
      id: _uuid.v4(),
      name: fileName,
      relativePath: relativePath,
      mime: mime,
    );
    return updateDocument(
      existing.copyWith(attachments: [...existing.attachments, attachment]),
    );
  }

  @override
  Future<DocumentRecord> removeAttachment({
    required String documentId,
    required String attachmentId,
  }) async {
    final existing = await documentById(documentId);
    if (existing == null) throw ArgumentError('Dokumen tidak ditemukan');
    final target = existing.attachments
        .where((item) => item.id == attachmentId)
        .firstOrNull;
    if (target == null) return existing;
    try {
      final docsDir = await _documentsDirectory();
      final file = File('${docsDir.path}/${target.relativePath}');
      if (await file.exists()) await file.delete();
    } catch (_) {
      // Missing file on disk is fine; metadata still gets removed.
    }
    return updateDocument(
      existing.copyWith(
        attachments: existing.attachments
            .where((item) => item.id != attachmentId)
            .toList(),
      ),
    );
  }

  @override
  Future<String> resolveAttachmentPath(DocumentAttachment attachment) async {
    final docsDir = await _documentsDirectory();
    return '${docsDir.path}/${attachment.relativePath}';
  }
}
