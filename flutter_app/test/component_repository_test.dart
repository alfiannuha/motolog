import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:motolog/core/database/app_database.dart';
import 'package:motolog/features/components/data/component_repository_impl.dart';
import 'package:motolog/features/components/domain/component_catalog_seed.dart';
import 'package:motolog/features/components/domain/component_compatibility.dart';
import 'package:motolog/features/components/domain/component_due.dart';
import 'package:motolog/features/components/domain/component_models.dart';

VehicleSnapshot _vehicle({
  String name = 'Vario',
  String type = 'motorcycle',
  String? transmission = 'matic',
  bool liquidCooling = false,
}) => VehicleSnapshot(
  id: 'v1',
  name: name,
  vehicleType: type,
  transmissionType: transmission,
  hasLiquidCooling: liquidCooling,
);

VehicleComponent _component({
  String? installDate,
  int? installOdometer,
  int? intervalKm,
  int? intervalMonths,
}) => VehicleComponent(
  id: 'c1',
  vehicleId: 'v1',
  name: 'Oli Mesin',
  category: 'Pelumas',
  installationDate: installDate,
  installationOdometer: installOdometer,
  replacementIntervalKm: intervalKm,
  replacementIntervalMonths: intervalMonths,
);

void main() {
  group('component compatibility', () {
    final catalog = builtInComponentCatalog;
    Set<String> idsFor(VehicleSnapshot vehicle) =>
        compatibleCatalogFor(catalog, vehicle).map((item) => item.id).toSet();

    test('motorcycle matic vs manual transmission rules', () {
      final matic = idsFor(_vehicle());
      final manual = idsFor(_vehicle(transmission: 'manual'));
      expect(matic, containsAll(['cat_moto_cvt_belt', 'cat_moto_cvt_roller', 'cat_moto_gear_oil']));
      expect(matic, isNot(contains('cat_moto_drive_chain')));
      expect(matic, isNot(contains('cat_moto_sprocket')));
      expect(matic, isNot(contains('cat_moto_clutch')));
      expect(manual, containsAll(['cat_moto_drive_chain', 'cat_moto_sprocket', 'cat_moto_clutch']));
      expect(manual, isNot(contains('cat_moto_cvt_belt')));
      expect(manual, isNot(contains('cat_moto_gear_oil')));
    });

    test('cars never receive motorcycle parts and vice versa', () {
      final car = idsFor(_vehicle(type: 'car', transmission: null, name: 'Avanza'));
      final moto = idsFor(_vehicle());
      expect(car.where((id) => id.startsWith('cat_moto_')), isEmpty);
      expect(moto.where((id) => id.startsWith('cat_car_')), isEmpty);
      expect(car, contains('cat_car_engine_oil'));
    });

    test('coolant requires confirmed liquid cooling', () {
      expect(idsFor(_vehicle(name: 'Vario 160', liquidCooling: false)),
          isNot(contains('cat_moto_coolant')));
      expect(idsFor(_vehicle(name: 'Vario 160', liquidCooling: true)),
          contains('cat_moto_coolant'));
      final car = idsFor(_vehicle(type: 'car', transmission: null, liquidCooling: true));
      expect(car, contains('cat_car_coolant'));
    });

    test('timing belt is scoped to belt-driven model keywords', () {
      final avanza = idsFor(_vehicle(type: 'car', transmission: null, name: 'Toyota Avanza'));
      final brio = idsFor(_vehicle(type: 'car', transmission: null, name: 'Honda Brio'));
      expect(avanza, contains('cat_car_timing_belt'));
      expect(brio, isNot(contains('cat_car_timing_belt')));
    });

    test('custom catalog items are scoped to their owner vehicle', () {
      const custom = ComponentCatalogItem(
        id: 'cat_custom_1',
        name: 'Earphone Holder',
        category: 'Aksesori',
        isCustom: true,
        ownerVehicleId: 'v1',
      );
      expect(compatibleCatalogFor([custom], _vehicle()).single.id, 'cat_custom_1');
      final other = VehicleSnapshot(
        id: 'v2',
        name: 'NMAX',
        vehicleType: 'motorcycle',
        transmissionType: 'matic',
      );
      expect(compatibleCatalogFor([custom], other), isEmpty);
    });

    test('exclude keywords filter models out', () {
      const item = ComponentCatalogItem(
        id: 'x',
        name: 'Part',
        category: 'Umum',
        compatibility: ComponentCompatibility(
          vehicleTypes: ['motorcycle'],
          excludeModelKeywords: ['vario'],
        ),
      );
      expect(isComponentCompatible(item, _vehicle(name: 'Vario 125')), isFalse);
      expect(isComponentCompatible(item, _vehicle(name: 'NMAX')), isTrue);
    });
  });

  group('component due', () {
    final now = DateTime.utc(2026, 12, 28);

    test('time interval due and overdue use calendar months', () {
      final due = computeComponentDue(
        _component(installDate: '2026-11-28', intervalMonths: 1),
        currentOdometer: null,
        now: now,
      );
      expect(due.status, 'overdue');
      expect(due.nextDate, '2026-12-28');
      expect(due.remainingDays, 0);

      final soon = computeComponentDue(
        _component(installDate: '2026-12-01', intervalMonths: 1),
        currentOdometer: null,
        now: now,
      );
      expect(soon.status, 'dueSoon');
      expect(soon.nextDate, '2027-01-01');
    });

    test('mileage interval computes next odometer or skips with message state', () {
      final ok = computeComponentDue(
        _component(installOdometer: 1000, intervalKm: 3000),
        currentOdometer: 2500,
        now: now,
      );
      expect(ok.status, 'ok');
      expect(ok.nextOdometer, 4000);
      expect(ok.remainingKm, 1500);

      final dueSoon = computeComponentDue(
        _component(installOdometer: 1000, intervalKm: 3000),
        currentOdometer: 3800,
        now: now,
      );
      expect(dueSoon.status, 'dueSoon');

      final missing = computeComponentDue(
        _component(installOdometer: 1000, intervalKm: 3000),
        currentOdometer: null,
        now: now,
      );
      expect(missing.status, 'missingOdometer');
      expect(missing.nextOdometer, isNull);
      expect(missing.odometerAvailable, isFalse);
    });

    test('either threshold wins when both are configured', () {
      final kmFirst = computeComponentDue(
        _component(
          installDate: '2026-12-01',
          installOdometer: 1000,
          intervalKm: 3000,
          intervalMonths: 12,
        ),
        currentOdometer: 4000,
        now: now,
      );
      expect(kmFirst.status, 'overdue');
      expect(kmFirst.nextDate, '2027-12-01');

      final timeFirst = computeComponentDue(
        _component(
          installDate: '2025-12-01',
          installOdometer: 1000,
          intervalKm: 30000,
          intervalMonths: 12,
        ),
        currentOdometer: 2000,
        now: now,
      );
      expect(timeFirst.status, 'overdue');
    });

    test('unconfigured when no usable schedule exists', () {
      final none = computeComponentDue(
        _component(),
        currentOdometer: 1000,
        now: now,
      );
      expect(none.status, 'unconfigured');
      final noInstallDate = computeComponentDue(
        _component(intervalMonths: 6),
        currentOdometer: 1000,
        now: now,
      );
      expect(noInstallDate.status, 'unconfigured');
    });

    test('urgency sort orders overdue, dueSoon, missing, unconfigured, ok', () {
      final states = [
        computeComponentDue(_component(installDate: '2026-12-01', intervalMonths: 12), currentOdometer: null, now: now),
        computeComponentDue(_component(installOdometer: 1000, intervalKm: 3000), currentOdometer: null, now: now),
        computeComponentDue(_component(), currentOdometer: null, now: now),
        computeComponentDue(_component(installDate: '2026-12-01', installOdometer: 1000, intervalKm: 100, intervalMonths: 1), currentOdometer: 5000, now: now),
        computeComponentDue(_component(installDate: '2026-12-10', intervalMonths: 1), currentOdometer: null, now: now),
        computeComponentDue(_component(installDate: '2026-12-28', intervalMonths: 12), currentOdometer: null, now: now),
      ];
      final sorted = [...states]..sort(compareComponentUrgency);
      expect(sorted.map((d) => d.status).toList(), [
        'overdue',
        'dueSoon',
        'missingOdometer',
        'unconfigured',
        'ok',
        'ok',
      ]);
    });
  });

  group('component repository', () {
    late AppDatabase db;
    late DriftComponentRepository repo;

    setUp(() async {
      db = AppDatabase(NativeDatabase.memory());
      repo = DriftComponentRepository(db);
      await db
          .into(db.vehicles)
          .insert(
            VehiclesCompanion.insert(
              id: 'v1',
              name: 'Vario',
              licensePlate: 'B 1',
            ),
          );
      await db
          .into(db.vehicles)
          .insert(
            VehiclesCompanion.insert(
              id: 'v2',
              name: 'Avanza',
              licensePlate: 'B 2',
              vehicleType: const Value('car'),
            ),
          );
    });

    tearDown(() => db.close());

    test('seeds catalog with compatibility metadata', () async {
      final catalog = await repo.watchCatalog().first;
      expect(catalog.length, builtInComponentCatalog.length);
      final cvt = catalog.firstWhere((item) => item.id == 'cat_moto_cvt_belt');
      expect(cvt.compatibility.transmissionTypes, ['matic']);
      final timingBelt = catalog.firstWhere(
        (item) => item.id == 'cat_car_timing_belt',
      );
      expect(timingBelt.compatibility.modelKeywords, isNotEmpty);
      final coolant = catalog.firstWhere((item) => item.id == 'cat_moto_coolant');
      expect(coolant.compatibility.requiresLiquidCooling, isTrue);
    });

    test('adds catalog part, custom component scoped to vehicle, updates and deletes', () async {
      await repo.ensureSeeded();
      final catalog = await repo.watchCatalog().first;
      final oil = catalog.firstWhere((item) => item.id == 'cat_moto_engine_oil');
      final added = await repo.addFromCatalog(vehicleId: 'v1', item: oil);
      expect(added.name, 'Oli Mesin');
      expect(added.replacementIntervalKm, 3000);
      expect(added.replacementIntervalMonths, 3);
      expect(added.syncStatus, 'pending');

      final custom = await repo.createCustomComponent(
        vehicleId: 'v1',
        name: 'Holder HP',
        category: 'Aksesori',
        iconKey: 'part',
        vehicleType: 'motorcycle',
        transmissionType: 'matic',
        replacementIntervalMonths: 12,
        purchasePrice: 85000,
      );
      expect(custom.catalogId, startsWith('cat_custom_'));
      final updatedCatalog = await repo.watchCatalog().first;
      final customItem = updatedCatalog.firstWhere((item) => item.id == custom.catalogId);
      expect(customItem.isCustom, isTrue);
      expect(customItem.ownerVehicleId, 'v1');
      expect(
        compatibleCatalogFor(updatedCatalog, _vehicle(name: 'Avanza', type: 'car', transmission: null))
            .where((item) => item.id == custom.catalogId),
        isEmpty,
      );
      expect(
        compatibleCatalogFor(updatedCatalog, _vehicle())
            .where((item) => item.id == custom.catalogId),
        hasLength(1),
      );

      await expectLater(
        repo.addFromCatalog(vehicleId: 'v2', item: customItem),
        throwsA(isA<ArgumentError>()),
      );

      final edited = await repo.updateComponent(
        added.copyWith(brand: 'Yamalube', partNumber: 'YAM-1'),
      );
      expect(edited.brand, 'Yamalube');
      final stored = await repo.componentById(added.id);
      expect(stored!.brand, 'Yamalube');
      expect(stored.partNumber, 'YAM-1');

      await repo.deleteComponent(custom.id);
      expect(await repo.componentById(custom.id), isNull);
      final catalogAfterDelete = await repo.watchCatalog().first;
      expect(catalogAfterDelete.any((item) => item.id == custom.catalogId), isFalse);
    });

    test('replacement history keeps immutable previous component snapshot', () async {
      await repo.ensureSeeded();
      final catalog = await repo.watchCatalog().first;
      final oil = catalog.firstWhere((item) => item.id == 'cat_moto_engine_oil');
      final component = await repo.addFromCatalog(
        vehicleId: 'v1',
        item: oil,
        brand: 'Yamalube',
        model: 'Silver',
      );
      final updated = await repo.updateComponent(
        component.copyWith(installationDate: '2026-09-01', installationOdometer: 1000),
      );

      final first = await repo.logReplacement(
        componentId: updated.id,
        replacementDate: '2026-12-28',
        odometer: 4200,
        cost: 55000,
        brand: 'Shell',
        model: 'Advance',
        partNumber: 'SH-1',
        supplier: 'Bengkel Jaya',
        notes: 'Ganti rutin',
      );
      expect(first.previousComponent, 'Oli Mesin (Yamalube Silver)');

      final afterFirst = await repo.componentById(updated.id);
      expect(afterFirst!.brand, 'Shell');
      expect(afterFirst.installationDate, '2026-12-28');
      expect(afterFirst.installationOdometer, 4200);
      expect(afterFirst.purchasePrice, 55000);

      // Editing the component afterwards must not rewrite the snapshot.
      await repo.updateComponent(afterFirst.copyWith(name: 'Oli Mesin Baru'));
      final second = await repo.logReplacement(
        componentId: updated.id,
        replacementDate: '2027-03-28',
        odometer: 9000,
      );
      expect(second.previousComponent, 'Oli Mesin Baru (Shell Advance)');

      final history = await repo.watchReplacementHistory(updated.id).first;
      expect(history.length, 2);
      expect(history.first.id, second.id);
      final older = history.firstWhere((entry) => entry.id == first.id);
      expect(older.previousComponent, 'Oli Mesin (Yamalube Silver)');
      expect(older.replacementDate, '2026-12-28');
      expect(older.odometerAtReplacement, 4200);
      expect(older.cost, 55000);
      expect(older.notes, 'Ganti rutin');
      expect(older.supplier, 'Bengkel Jaya');

      await expectLater(
        repo.logReplacement(componentId: updated.id, replacementDate: '28/12/2026'),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('respects isActive and removes custom compatibility on delete', () async {
      await repo.ensureSeeded();
      final catalog = await repo.watchCatalog().first;
      final oil = catalog.firstWhere((item) => item.id == 'cat_moto_engine_oil');
      final component = await repo.addFromCatalog(vehicleId: 'v1', item: oil);
      final custom = await repo.createCustomComponent(
        vehicleId: 'v1',
        name: 'Holder HP',
        category: 'Aksesori',
        iconKey: 'part',
        vehicleType: 'motorcycle',
      );

      await (db.update(db.componentCatalog)
            ..where((row) => row.id.equals(oil.id)))
          .write(const ComponentCatalogCompanion(isActive: Value(false)));
      await (db.update(db.vehicleComponents)
            ..where((row) => row.id.equals(component.id)))
          .write(const VehicleComponentsCompanion(isActive: Value(false)));

      final activeCatalog = await repo.watchCatalog().first;
      expect(activeCatalog.any((item) => item.id == oil.id), isFalse);
      expect(activeCatalog.any((item) => item.id == custom.catalogId), isTrue);
      expect(
        (await repo.watchVehicleComponents('v1').first).map((c) => c.id),
        isNot(contains(component.id)),
      );

      await repo.deleteComponent(custom.id);
      final compatRows = await (db.select(db.componentCompatibilities)
            ..where((row) => row.componentId.equals(custom.catalogId!)))
          .get();
      expect(compatRows, isEmpty);
    });
  });
}
