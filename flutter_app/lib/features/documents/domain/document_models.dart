/// Domain models for Module A — Vehicle Document Management.
library;

import 'month_calendar.dart';

enum DocumentFieldType { text, multiline, number, date, select }

class DocumentFieldDef {
  const DocumentFieldDef({
    required this.key,
    required this.label,
    this.type = DocumentFieldType.text,
    this.required = false,
    this.options = const [],
    this.hint,
  });

  final String key;
  final String label;
  final DocumentFieldType type;
  final bool required;
  final List<String> options;
  final String? hint;

  Map<String, dynamic> toJson() => {
    'key': key,
    'label': label,
    'type': type.name,
    'required': required,
    'options': options,
    if (hint != null) 'hint': hint,
  };

  factory DocumentFieldDef.fromJson(Map<String, dynamic> json) =>
      DocumentFieldDef(
        key: json['key'] as String? ?? '',
        label: json['label'] as String? ?? '',
        type: DocumentFieldType.values.firstWhere(
          (item) => item.name == json['type'],
          orElse: () => DocumentFieldType.text,
        ),
        required: json['required'] == true,
        options: ((json['options'] as List?) ?? const [])
            .map((item) => '$item')
            .toList(),
        hint: json['hint'] as String?,
      );
}

class DocumentType {
  const DocumentType({
    required this.id,
    required this.name,
    this.iconKey = 'document',
    this.isBuiltIn = false,
    this.allowsExpiration = true,
    this.fields = const [],
    this.defaultLeadMonths = 3,
    this.defaultRepeatMonths = 1,
    this.sortOrder = 100,
  });

  final String id;
  final String name;
  final String iconKey;
  final bool isBuiltIn;
  final bool allowsExpiration;
  final List<DocumentFieldDef> fields;
  final int defaultLeadMonths;
  final int defaultRepeatMonths;
  final int sortOrder;

  DocumentType copyWith({
    String? name,
    String? iconKey,
    bool? allowsExpiration,
    List<DocumentFieldDef>? fields,
    int? defaultLeadMonths,
    int? defaultRepeatMonths,
    int? sortOrder,
  }) => DocumentType(
    id: id,
    name: name ?? this.name,
    iconKey: iconKey ?? this.iconKey,
    isBuiltIn: isBuiltIn,
    allowsExpiration: allowsExpiration ?? this.allowsExpiration,
    fields: fields ?? this.fields,
    defaultLeadMonths: defaultLeadMonths ?? this.defaultLeadMonths,
    defaultRepeatMonths: defaultRepeatMonths ?? this.defaultRepeatMonths,
    sortOrder: sortOrder ?? this.sortOrder,
  );
}

class DocumentAttachment {
  const DocumentAttachment({
    required this.id,
    required this.name,
    required this.relativePath,
    required this.mime,
  });

  final String id;
  final String name;

  /// Path relative to the app documents directory so iOS container moves
  /// don't break stored references.
  final String relativePath;
  final String mime;

  bool get isImage =>
      mime.startsWith('image/') ||
      RegExp(r'\.(png|jpe?g|heic|webp)$', caseSensitive: false).hasMatch(name);

  bool get isPdf =>
      mime == 'application/pdf' ||
      RegExp(r'\.pdf$', caseSensitive: false).hasMatch(name);

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'relativePath': relativePath,
    'mime': mime,
  };

  factory DocumentAttachment.fromJson(Map<String, dynamic> json) =>
      DocumentAttachment(
        id: json['id'] as String? ?? '',
        name: json['name'] as String? ?? 'Lampiran',
        relativePath: json['relativePath'] as String? ?? '',
        mime: json['mime'] as String? ?? 'application/octet-stream',
      );
}

class DocumentRecord {
  const DocumentRecord({
    required this.id,
    required this.vehicleId,
    required this.name,
    this.typeId,
    this.documentNumber,
    this.issueDate,
    this.validFrom,
    this.expirationDate,
    this.lastRenewalDate,
    this.reminderEnabled = true,
    this.reminderLeadMonths = 3,
    this.reminderRepeatMonths = 1,
    this.additionalReminderDays = const [7, 1],
    this.afterExpirationDays = const [],
    this.reminderTime = '09:00',
    this.nextReminderOverride,
    this.notes,
    this.customFields = const {},
    this.attachments = const [],
    this.isActive = true,
    this.createdAt,
    this.updatedAt,
    this.syncStatus = 'synced',
  });

  final String id;
  final String vehicleId;
  final String? typeId;
  final String name;
  final String? documentNumber;
  final String? issueDate;
  final String? validFrom;
  final String? expirationDate;
  final String? lastRenewalDate;
  final bool reminderEnabled;
  final int reminderLeadMonths;
  final int reminderRepeatMonths;
  final List<int> additionalReminderDays;
  final List<int> afterExpirationDays;
  final String reminderTime;
  final String? nextReminderOverride;
  final String? notes;
  final Map<String, String> customFields;
  final List<DocumentAttachment> attachments;
  final bool isActive;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String syncStatus;

  DocumentRecord copyWith({
    String? id,
    String? vehicleId,
    String? typeId,
    bool clearTypeId = false,
    String? name,
    String? documentNumber,
    bool clearDocumentNumber = false,
    String? issueDate,
    bool clearIssueDate = false,
    String? validFrom,
    bool clearValidFrom = false,
    String? expirationDate,
    bool clearExpirationDate = false,
    String? lastRenewalDate,
    bool clearLastRenewalDate = false,
    bool? reminderEnabled,
    int? reminderLeadMonths,
    int? reminderRepeatMonths,
    List<int>? additionalReminderDays,
    List<int>? afterExpirationDays,
    String? reminderTime,
    String? nextReminderOverride,
    bool clearNextReminderOverride = false,
    String? notes,
    bool clearNotes = false,
    Map<String, String>? customFields,
    List<DocumentAttachment>? attachments,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? syncStatus,
  }) => DocumentRecord(
    id: id ?? this.id,
    vehicleId: vehicleId ?? this.vehicleId,
    typeId: clearTypeId ? null : (typeId ?? this.typeId),
    name: name ?? this.name,
    documentNumber: clearDocumentNumber
        ? null
        : (documentNumber ?? this.documentNumber),
    issueDate: clearIssueDate ? null : (issueDate ?? this.issueDate),
    validFrom: clearValidFrom ? null : (validFrom ?? this.validFrom),
    expirationDate: clearExpirationDate
        ? null
        : (expirationDate ?? this.expirationDate),
    lastRenewalDate: clearLastRenewalDate
        ? null
        : (lastRenewalDate ?? this.lastRenewalDate),
    reminderEnabled: reminderEnabled ?? this.reminderEnabled,
    reminderLeadMonths: reminderLeadMonths ?? this.reminderLeadMonths,
    reminderRepeatMonths: reminderRepeatMonths ?? this.reminderRepeatMonths,
    additionalReminderDays:
        additionalReminderDays ?? this.additionalReminderDays,
    afterExpirationDays: afterExpirationDays ?? this.afterExpirationDays,
    reminderTime: reminderTime ?? this.reminderTime,
    nextReminderOverride: clearNextReminderOverride
        ? null
        : (nextReminderOverride ?? this.nextReminderOverride),
    notes: clearNotes ? null : (notes ?? this.notes),
    customFields: customFields ?? this.customFields,
    attachments: attachments ?? this.attachments,
    isActive: isActive ?? this.isActive,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    syncStatus: syncStatus ?? this.syncStatus,
  );
}

class DocumentRenewalHistoryEntry {
  const DocumentRenewalHistoryEntry({
    required this.id,
    required this.documentId,
    required this.renewalDate,
    required this.previousExpirationDate,
    required this.newExpirationDate,
    this.note,
    this.createdAt,
  });

  final String id;
  final String documentId;
  final String renewalDate;
  final String? previousExpirationDate;
  final String newExpirationDate;
  final String? note;
  final DateTime? createdAt;
}

enum ReminderKind { lead, additional, afterExpiration, override }

class DocumentReminderOccurrence {
  const DocumentReminderOccurrence({
    required this.date,
    required this.kind,
  });

  final DateTime date;
  final ReminderKind kind;

  String get dueDate => formatDateOnly(date);
}

class DocumentReminder {
  const DocumentReminder({
    required this.id,
    required this.documentId,
    required this.dueDate,
    required this.kind,
    required this.notificationId,
  });

  final String id;
  final String documentId;
  final String dueDate;
  final ReminderKind kind;
  final int notificationId;
}
