/// Platform notification boundary. Business logic stays testable behind this.
abstract class DocumentNotificationScheduler {
  Future<void> schedule({
    required int id,
    required DateTime when,
    required String title,
    required String body,
    required String payload,
  });

  Future<void> cancelMany(Iterable<int> ids);
}

class NoopDocumentNotificationScheduler
    implements DocumentNotificationScheduler {
  const NoopDocumentNotificationScheduler();

  @override
  Future<void> schedule({
    required int id,
    required DateTime when,
    required String title,
    required String body,
    required String payload,
  }) async {}

  @override
  Future<void> cancelMany(Iterable<int> ids) async {}
}
