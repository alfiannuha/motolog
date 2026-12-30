import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/app_providers.dart';
import '../domain/document_models.dart';
import '../domain/document_status.dart';

final documentTypesProvider = StreamProvider<List<DocumentType>>(
  (ref) => ref.watch(documentRepositoryProvider).watchDocumentTypes(),
);

final documentsProvider = StreamProvider.family<List<DocumentRecord>, String?>(
  (ref, vehicleId) =>
      ref.watch(documentRepositoryProvider).watchDocuments(vehicleId: vehicleId),
);

final documentProvider = StreamProvider.family<DocumentRecord?, String>(
  (ref, id) => ref.watch(documentRepositoryProvider).watchDocument(id),
);

final documentHistoryProvider =
    StreamProvider.family<List<DocumentRenewalHistoryEntry>, String>(
      (ref, id) => ref.watch(documentRepositoryProvider).watchHistory(id),
    );

final documentRemindersProvider =
    FutureProvider.family<List<DocumentReminder>, String>(
      (ref, id) =>
          ref.watch(documentRepositoryProvider).remindersFor(id),
    );

final documentSummariesProvider =
    Provider.family<AsyncValue<List<DocumentSummary>>, String?>((ref, vehicleId) {
      final docs = ref.watch(documentsProvider(vehicleId));
      return docs.whenData(
        (items) => sortDocumentSummaries([
          for (final document in items)
            if (document.isActive) summarizeDocument(document, now: DateTime.now()),
        ]),
      );
    });
