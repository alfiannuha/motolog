import 'document_models.dart';

abstract class DocumentRepository {
  Future<void> ensureSeeded();

  /// Recomputes + reschedules local notifications for every active document.
  Future<void> rescheduleAll();

  Stream<List<DocumentType>> watchDocumentTypes();
  Future<List<DocumentType>> documentTypes();
  Future<DocumentType> saveDocumentType(DocumentType type);
  Future<void> deleteDocumentType(String id);

  Stream<List<DocumentRecord>> watchDocuments({String? vehicleId});
  Future<List<DocumentRecord>> documents({String? vehicleId});
  Stream<DocumentRecord?> watchDocument(String id);
  Future<DocumentRecord?> documentById(String id);

  Future<DocumentRecord> createDocument(DocumentRecord draft);
  Future<DocumentRecord> updateDocument(DocumentRecord document);

  /// Explicit expiration-date edit. Never writes renewal history.
  Future<DocumentRecord> setExpirationDate(
    String documentId,
    String? expirationDate,
  );

  /// One-way bridge from legacy vehicle document date fields. Creates missing
  /// documents or updates expirations without renewal history; null dates never
  /// delete existing records.
  Future<void> syncLegacyExpirations(
    String vehicleId,
    Map<String, String?> expirationsByTypeId,
  );

  /// Explicit renewal: records history and updates lastRenewalDate.
  Future<DocumentRecord> renewDocument({
    required String documentId,
    required String newExpirationDate,
    required String renewalDate,
    String? note,
  });

  Future<void> setDocumentActive(String documentId, bool active);
  Future<void> deleteDocument(String documentId);

  Stream<List<DocumentRenewalHistoryEntry>> watchHistory(String documentId);
  Future<List<DocumentReminder>> remindersFor(String documentId);

  Future<DocumentRecord> addAttachment({
    required String documentId,
    required String sourcePath,
    required String fileName,
    required String mime,
  });
  Future<DocumentRecord> removeAttachment({
    required String documentId,
    required String attachmentId,
  });
  Future<String> resolveAttachmentPath(DocumentAttachment attachment);
}
