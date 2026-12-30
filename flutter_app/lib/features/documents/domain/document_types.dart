import 'document_models.dart';

/// Built-in document type definitions seeded into the local database.
const builtInDocumentTypes = <DocumentType>[
  DocumentType(
    id: 'doctype_stnk',
    name: 'STNK',
    iconKey: 'stnk',
    isBuiltIn: true,
    sortOrder: 1,
    defaultLeadMonths: 3,
    defaultRepeatMonths: 1,
    fields: [
      DocumentFieldDef(
        key: 'registration_number',
        label: 'Nomor registrasi kendaraan',
        required: true,
      ),
      DocumentFieldDef(key: 'owner_name', label: 'Nama pemilik'),
      DocumentFieldDef(key: 'plate_number', label: 'Nomor polisi'),
    ],
  ),
  DocumentType(
    id: 'doctype_plate',
    name: 'Plat Nomor',
    iconKey: 'plate',
    isBuiltIn: true,
    sortOrder: 2,
    defaultLeadMonths: 1,
    defaultRepeatMonths: 1,
    fields: [
      DocumentFieldDef(key: 'plate_number', label: 'Nomor polisi', required: true),
    ],
  ),
  DocumentType(
    id: 'doctype_sim',
    name: 'SIM',
    iconKey: 'sim',
    isBuiltIn: true,
    sortOrder: 3,
    defaultLeadMonths: 2,
    defaultRepeatMonths: 1,
    fields: [
      DocumentFieldDef(
        key: 'license_category',
        label: 'Golongan SIM',
        type: DocumentFieldType.select,
        required: true,
        options: ['A', 'A1', 'B1', 'B2', 'C', 'C1', 'D', 'SIM Umum'],
      ),
      DocumentFieldDef(key: 'holder_name', label: 'Nama pemegang'),
    ],
  ),
  DocumentType(
    id: 'doctype_insurance',
    name: 'Asuransi Kendaraan',
    iconKey: 'insurance',
    isBuiltIn: true,
    sortOrder: 4,
    defaultLeadMonths: 1,
    defaultRepeatMonths: 1,
    fields: [
      DocumentFieldDef(key: 'policy_number', label: 'Nomor polis'),
      DocumentFieldDef(key: 'insurer', label: 'Perusahaan asuransi'),
      DocumentFieldDef(key: 'coverage', label: 'Jenis pertanggungan'),
    ],
  ),
  DocumentType(
    id: 'doctype_emission',
    name: 'Sertifikat Uji Emisi',
    iconKey: 'emission',
    isBuiltIn: true,
    sortOrder: 5,
    defaultLeadMonths: 1,
    defaultRepeatMonths: 1,
    fields: [
      DocumentFieldDef(key: 'test_number', label: 'Nomor sertifikat'),
    ],
  ),
  DocumentType(
    id: 'doctype_bpkb',
    name: 'BPKB',
    iconKey: 'bpkb',
    isBuiltIn: true,
    sortOrder: 6,
    allowsExpiration: false,
    defaultLeadMonths: 0,
    defaultRepeatMonths: 0,
    fields: [
      DocumentFieldDef(key: 'bpkb_number', label: 'Nomor BPKB'),
      DocumentFieldDef(key: 'owner_name', label: 'Nama pemilik'),
    ],
  ),
  DocumentType(
    id: 'doctype_custom',
    name: 'Dokumen Lain',
    iconKey: 'document',
    isBuiltIn: true,
    sortOrder: 99,
    fields: [],
  ),
];

const documentIconKeys = <String>[
  'document',
  'stnk',
  'plate',
  'sim',
  'insurance',
  'emission',
  'bpkb',
  'tax',
  'receipt',
  'shield',
];

/// Stable notification id (31-bit FNV-1a) so re-scheduling the same occurrence
/// replaces instead of duplicating it.
int reminderNotificationId(String documentId, String dueDate) {
  final input = '$documentId|$dueDate';
  var hash = 0x811c9dc5;
  for (final unit in input.codeUnits) {
    hash ^= unit;
    hash = (hash * 0x01000193) & 0x7fffffff;
  }
  return hash == 0 ? 1 : hash;
}
