import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../core/database/app_database.dart';
import '../domain/component_catalog_seed.dart';
import '../domain/component_models.dart';
import '../domain/component_repository.dart';

const _uuid = Uuid();

class DriftComponentRepository implements ComponentRepository {
  DriftComponentRepository(this._db);

  final AppDatabase _db;
  Future<void>? _seedFuture;

  @override
  Future<void> ensureSeeded() => _seedFuture ??= _seed();

  Future<void> _seed() async {
    final now = DateTime.now();
    for (final item in builtInComponentCatalog) {
      await _db
          .into(_db.componentCatalog)
          .insert(
            ComponentCatalogCompanion.insert(
              id: item.id,
              name: item.name,
              category: item.category,
              description: Value(item.description),
              iconKey: Value(item.iconKey),
              imagePath: Value(item.imagePath),
              defaultIntervalKm: Value(item.defaultIntervalKm),
              defaultIntervalMonths: Value(item.defaultIntervalMonths),
              isCustom: const Value(false),
              isActive: const Value(true),
              createdAt: Value(now),
              updatedAt: Value(now),
            ),
            mode: InsertMode.insertOrIgnore,
          );
      await _db
          .into(_db.componentCompatibilities)
          .insert(
            ComponentCompatibilitiesCompanion.insert(
              id: item.id,
              componentId: item.id,
              vehicleTypesJson: Value(
                jsonEncode(item.compatibility.vehicleTypes),
              ),
              transmissionTypesJson: Value(
                jsonEncode(item.compatibility.transmissionTypes),
              ),
              modelKeywordsJson: Value(
                jsonEncode(item.compatibility.modelKeywords),
              ),
              excludeModelKeywordsJson: Value(
                jsonEncode(item.compatibility.excludeModelKeywords),
              ),
              requiresLiquidCooling: Value(
                item.compatibility.requiresLiquidCooling,
              ),
              createdAt: Value(now),
              updatedAt: Value(now),
            ),
            mode: InsertMode.insertOrIgnore,
          );
    }
  }

  List<String> _stringList(String raw) {
    final decoded = jsonDecode(raw);
    if (decoded is! List) return const [];
    return decoded.map((item) => '$item').toList();
  }

  ComponentCatalogItem _toCatalog(
    ComponentCatalogRow row,
    ComponentCompatibilityRow? compat,
  ) => ComponentCatalogItem(
    id: row.id,
    name: row.name,
    category: row.category,
    description: row.description,
    iconKey: row.iconKey,
    imagePath: row.imagePath,
    defaultIntervalKm: row.defaultIntervalKm,
    defaultIntervalMonths: row.defaultIntervalMonths,
    isCustom: row.isCustom,
    ownerVehicleId: row.ownerVehicleId,
    compatibility: compat == null
        ? const ComponentCompatibility()
        : ComponentCompatibility(
            vehicleTypes: _stringList(compat.vehicleTypesJson),
            transmissionTypes: _stringList(compat.transmissionTypesJson),
            modelKeywords: _stringList(compat.modelKeywordsJson),
            excludeModelKeywords: _stringList(compat.excludeModelKeywordsJson),
            requiresLiquidCooling: compat.requiresLiquidCooling,
          ),
  );

  Future<List<ComponentCatalogItem>> _catalog() async {
    await ensureSeeded();
    final rows =
        await (_db.select(_db.componentCatalog)
              ..where((row) => row.deletedAt.isNull() & row.isActive.equals(true))
              ..orderBy([
                (row) => OrderingTerm.asc(row.name),
              ]))
            .get();
    final compatRows = await _db.select(_db.componentCompatibilities).get();
    final compatById = {for (final row in compatRows) row.componentId: row};
    return [
      for (final row in rows) _toCatalog(row, compatById[row.id]),
    ];
  }

  @override
  Stream<List<ComponentCatalogItem>> watchCatalog() {
    return (_db.select(_db.componentCatalog)
          ..where((row) => row.deletedAt.isNull() & row.isActive.equals(true)))
        .watch()
        .asyncMap((_) => _catalog());
  }

  VehicleComponent _toComponent(VehicleComponentRow row) => VehicleComponent(
    id: row.id,
    vehicleId: row.vehicleId,
    catalogId: row.catalogId,
    name: row.name,
    category: row.category,
    iconKey: row.iconKey,
    imagePath: row.imagePath,
    brand: row.brand,
    model: row.model,
    partNumber: row.partNumber,
    installationDate: row.installationDate,
    installationOdometer: row.installationOdometer,
    condition: row.condition,
    replacementIntervalKm: row.replacementIntervalKm,
    replacementIntervalMonths: row.replacementIntervalMonths,
    purchasePrice: row.purchasePrice,
    supplier: row.supplier,
    notes: row.notes,
    isActive: row.isActive,
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
    syncStatus: row.syncStatus,
  );

  @override
  Stream<List<VehicleComponent>> watchVehicleComponents(String vehicleId) {
    return (_db.select(_db.vehicleComponents)
          ..where(
            (row) => row.vehicleId.equals(vehicleId) &
                row.deletedAt.isNull() &
                row.isActive.equals(true),
          )
          ..orderBy([(row) => OrderingTerm.asc(row.name)]))
        .watch()
        .map((rows) => rows.map(_toComponent).toList());
  }

  @override
  Stream<VehicleComponent?> watchComponent(String id) {
    return (_db.select(
      _db.vehicleComponents,
    )..where((row) => row.id.equals(id))).watchSingleOrNull().asyncMap((row) {
      if (row == null || row.deletedAt != null) return null;
      return _toComponent(row);
    });
  }

  @override
  Future<VehicleComponent?> componentById(String id) async {
    final row = await (_db.select(
      _db.vehicleComponents,
    )..where((row) => row.id.equals(id))).getSingleOrNull();
    if (row == null || row.deletedAt != null) return null;
    return _toComponent(row);
  }

  Future<void> _requireVehicle(String vehicleId) async {
    final exists = await (_db.select(
      _db.vehicles,
    )..where((row) => row.id.equals(vehicleId))).getSingleOrNull();
    if (exists == null) throw ArgumentError('Kendaraan tidak ditemukan');
  }

  @override
  Future<VehicleComponent> addFromCatalog({
    required String vehicleId,
    required ComponentCatalogItem item,
    String? brand,
    String? model,
    String? partNumber,
  }) async {
    await ensureSeeded();
    await _requireVehicle(vehicleId);
    if (item.isCustom && item.ownerVehicleId != vehicleId) {
      throw ArgumentError('Komponen custom tidak sesuai kendaraan ini');
    }
    final now = DateTime.now();
    final component = VehicleComponent(
      id: _uuid.v4(),
      vehicleId: vehicleId,
      catalogId: item.id,
      name: item.name,
      category: item.category,
      iconKey: item.iconKey,
      imagePath: item.imagePath,
      brand: _clean(brand),
      model: _clean(model),
      partNumber: _clean(partNumber),
      replacementIntervalKm: item.defaultIntervalKm,
      replacementIntervalMonths: item.defaultIntervalMonths,
      createdAt: now,
      updatedAt: now,
      syncStatus: 'pending',
    );
    await _db
        .into(_db.vehicleComponents)
        .insert(_componentCompanion(component, insert: true));
    return component;
  }

  String? _clean(String? value) {
    final trimmed = value?.trim();
    return trimmed == null || trimmed.isEmpty ? null : trimmed;
  }

  VehicleComponentsCompanion _componentCompanion(
    VehicleComponent component, {
    required bool insert,
  }) => VehicleComponentsCompanion(
    id: Value(component.id),
    vehicleId: Value(component.vehicleId),
    catalogId: Value(component.catalogId),
    name: Value(component.name),
    category: Value(component.category),
    iconKey: Value(component.iconKey),
    imagePath: Value(component.imagePath),
    brand: Value(_clean(component.brand)),
    model: Value(_clean(component.model)),
    partNumber: Value(_clean(component.partNumber)),
    installationDate: Value(component.installationDate),
    installationOdometer: Value(component.installationOdometer),
    condition: Value(component.condition),
    replacementIntervalKm: Value(component.replacementIntervalKm),
    replacementIntervalMonths: Value(component.replacementIntervalMonths),
    purchasePrice: Value(component.purchasePrice),
    supplier: Value(_clean(component.supplier)),
    notes: Value(_clean(component.notes)),
    isActive: Value(component.isActive),
    createdAt: insert
        ? Value(component.createdAt ?? DateTime.now())
        : const Value.absent(),
    updatedAt: Value(DateTime.now()),
    syncStatus: const Value('pending'),
  );

  @override
  Future<VehicleComponent> createCustomComponent({
    required String vehicleId,
    required String name,
    required String category,
    required String iconKey,
    required String vehicleType,
    String? transmissionType,
    String? description,
    String? brand,
    String? model,
    String? partNumber,
    int? replacementIntervalKm,
    int? replacementIntervalMonths,
    double? purchasePrice,
    String? supplier,
    String? notes,
  }) async {
    await ensureSeeded();
    await _requireVehicle(vehicleId);
    final trimmedName = name.trim();
    if (trimmedName.isEmpty) throw ArgumentError('Nama komponen wajib diisi');
    final trimmedCategory = category.trim();
    if (trimmedCategory.isEmpty) {
      throw ArgumentError('Kategori komponen wajib diisi');
    }
    final now = DateTime.now();
    final catalogId = 'cat_custom_${_uuid.v4()}';
    await _db.transaction(() async {
      await _db
          .into(_db.componentCatalog)
          .insert(
            ComponentCatalogCompanion.insert(
              id: catalogId,
              name: trimmedName,
              category: trimmedCategory,
              description: Value(_clean(description)),
              iconKey: Value(iconKey),
              defaultIntervalKm: Value(replacementIntervalKm),
              defaultIntervalMonths: Value(replacementIntervalMonths),
              isCustom: const Value(true),
              ownerVehicleId: Value(vehicleId),
              createdAt: Value(now),
              updatedAt: Value(now),
            ),
          );
      await _db
          .into(_db.componentCompatibilities)
          .insert(
            ComponentCompatibilitiesCompanion.insert(
              id: catalogId,
              componentId: catalogId,
              vehicleTypesJson: Value(jsonEncode([vehicleType])),
              transmissionTypesJson: Value(
                jsonEncode(transmissionType == null
                    ? const <String>[]
                    : [transmissionType]),
              ),
              createdAt: Value(now),
              updatedAt: Value(now),
            ),
          );
      final component = VehicleComponent(
        id: _uuid.v4(),
        vehicleId: vehicleId,
        catalogId: catalogId,
        name: trimmedName,
        category: trimmedCategory,
        iconKey: iconKey,
        brand: _clean(brand),
        model: _clean(model),
        partNumber: _clean(partNumber),
        replacementIntervalKm: replacementIntervalKm,
        replacementIntervalMonths: replacementIntervalMonths,
        purchasePrice: purchasePrice,
        supplier: _clean(supplier),
        notes: _clean(notes),
        createdAt: now,
        updatedAt: now,
        syncStatus: 'pending',
      );
      await _db
          .into(_db.vehicleComponents)
          .insert(_componentCompanion(component, insert: true));
    });
    final row = await (_db.select(
      _db.vehicleComponents,
    )..where((row) => row.catalogId.equals(catalogId))).getSingle();
    return _toComponent(row);
  }

  @override
  Future<VehicleComponent> updateComponent(VehicleComponent component) async {
    final existing = await componentById(component.id);
    if (existing == null) throw ArgumentError('Komponen tidak ditemukan');
    if (component.name.trim().isEmpty) {
      throw ArgumentError('Nama komponen wajib diisi');
    }
    final updated = component.copyWith(
      name: component.name.trim(),
      category: component.category.trim().isEmpty
          ? existing.category
          : component.category.trim(),
      updatedAt: DateTime.now(),
      syncStatus: 'pending',
    );
    await (_db.update(
      _db.vehicleComponents,
    )..where((row) => row.id.equals(updated.id))).write(
      _componentCompanion(updated, insert: false),
    );
    return updated;
  }

  @override
  Future<void> deleteComponent(String componentId) async {
    final existing = await (_db.select(
      _db.vehicleComponents,
    )..where((row) => row.id.equals(componentId))).getSingleOrNull();
    if (existing == null) return;
    await (_db.update(
      _db.vehicleComponents,
    )..where((row) => row.id.equals(componentId))).write(
      VehicleComponentsCompanion(
        deletedAt: Value(DateTime.now()),
        updatedAt: Value(DateTime.now()),
        syncStatus: const Value('pending'),
      ),
    );
    if (existing.catalogId != null) {
      final catalogRow = await (_db.select(
        _db.componentCatalog,
      )..where((row) => row.id.equals(existing.catalogId!))).getSingleOrNull();
      if (catalogRow != null && catalogRow.isCustom) {
        await (_db.update(
          _db.componentCatalog,
        )..where((row) => row.id.equals(catalogRow.id))).write(
          ComponentCatalogCompanion(
            deletedAt: Value(DateTime.now()),
            updatedAt: Value(DateTime.now()),
          ),
        );
        await (_db.delete(
          _db.componentCompatibilities,
        )..where((row) => row.componentId.equals(catalogRow.id))).go();
      }
    }
  }

  @override
  Future<ComponentReplacementHistoryEntry> logReplacement({
    required String componentId,
    required String replacementDate,
    int? odometer,
    double? cost,
    String? brand,
    String? model,
    String? partNumber,
    String? supplier,
    String? notes,
  }) async {
    final existing = await componentById(componentId);
    if (existing == null) throw ArgumentError('Komponen tidak ditemukan');
    final date = replacementDate.trim();
    if (!RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(date)) {
      throw ArgumentError('Tanggal penggantian tidak valid');
    }
    final label = [
      if ((existing.brand ?? '').trim().isNotEmpty) existing.brand!.trim(),
      if ((existing.model ?? '').trim().isNotEmpty) existing.model!.trim(),
    ].join(' ');
    final previousComponent = label.isEmpty
        ? existing.name
        : '${existing.name} ($label)';
    final now = DateTime.now();
    final history = ComponentReplacementHistoryEntry(
      id: _uuid.v4(),
      componentId: componentId,
      previousComponent: previousComponent,
      replacementDate: date,
      odometerAtReplacement: odometer,
      cost: cost,
      brand: _clean(brand),
      model: _clean(model),
      partNumber: _clean(partNumber),
      supplier: _clean(supplier),
      notes: _clean(notes),
      createdAt: now,
    );
    final updatedComponent = existing.copyWith(
      brand: _clean(brand) ?? existing.brand,
      model: _clean(model) ?? existing.model,
      partNumber: _clean(partNumber) ?? existing.partNumber,
      purchasePrice: cost ?? existing.purchasePrice,
      supplier: _clean(supplier) ?? existing.supplier,
      installationDate: date,
      installationOdometer: odometer ?? existing.installationOdometer,
      updatedAt: now,
      syncStatus: 'pending',
    );
    await _db.transaction(() async {
      await _db
          .into(_db.componentReplacementHistory)
          .insert(
            ComponentReplacementHistoryCompanion.insert(
              id: history.id,
              componentId: componentId,
              previousComponent: previousComponent,
              replacementDate: date,
              odometerAtReplacement: Value(odometer),
              cost: Value(cost),
              brand: Value(_clean(brand)),
              model: Value(_clean(model)),
              partNumber: Value(_clean(partNumber)),
              supplier: Value(_clean(supplier)),
              notes: Value(_clean(notes)),
              createdAt: Value(now),
            ),
          );
      await (_db.update(
        _db.vehicleComponents,
      )..where((row) => row.id.equals(componentId))).write(
        _componentCompanion(updatedComponent, insert: false),
      );
    });
    return history;
  }

  @override
  Stream<List<ComponentReplacementHistoryEntry>> watchReplacementHistory(
    String componentId,
  ) {
    return (_db.select(_db.componentReplacementHistory)
          ..where((row) => row.componentId.equals(componentId))
          ..orderBy([
            (row) => OrderingTerm.desc(row.replacementDate),
            (row) => OrderingTerm.desc(row.createdAt),
          ]))
        .watch()
        .map(
          (rows) => rows
              .map(
                (row) => ComponentReplacementHistoryEntry(
                  id: row.id,
                  componentId: row.componentId,
                  previousComponent: row.previousComponent,
                  replacementDate: row.replacementDate,
                  odometerAtReplacement: row.odometerAtReplacement,
                  cost: row.cost,
                  brand: row.brand,
                  model: row.model,
                  partNumber: row.partNumber,
                  supplier: row.supplier,
                  notes: row.notes,
                  createdAt: row.createdAt,
                ),
              )
              .toList(),
        );
  }
}
