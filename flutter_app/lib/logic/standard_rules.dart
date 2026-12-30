class StandardRule {
  const StandardRule({
    required this.partName,
    required this.intervalKm,
    required this.intervalMonths,
  });

  final String partName;
  final int? intervalKm;
  final int? intervalMonths;
}

const _motorcycleMatic = [
  StandardRule(
    partName: 'Oli Mesin (JASO MB)',
    intervalKm: 2000,
    intervalMonths: 2,
  ),
  StandardRule(
    partName: 'Oli Gardan / Gear Oil',
    intervalKm: 8000,
    intervalMonths: 8,
  ),
  StandardRule(
    partName: 'V-Belt & Roller (CVT)',
    intervalKm: 24000,
    intervalMonths: 24,
  ),
  StandardRule(partName: 'Busi', intervalKm: 8000, intervalMonths: 8),
  StandardRule(partName: 'Filter Udara', intervalKm: 12000, intervalMonths: 12),
  StandardRule(partName: 'Kampas Rem', intervalKm: 10000, intervalMonths: 12),
  StandardRule(
    partName: 'Air Radiator / Coolant',
    intervalKm: 12000,
    intervalMonths: 12,
  ),
];

const _motorcycleManual = [
  StandardRule(
    partName: 'Oli Mesin (JASO MA)',
    intervalKm: 3000,
    intervalMonths: 3,
  ),
  StandardRule(
    partName: 'Rantai & Gear Set (Drive Chain)',
    intervalKm: 15000,
    intervalMonths: 18,
  ),
  StandardRule(partName: 'Busi', intervalKm: 8000, intervalMonths: 8),
  StandardRule(partName: 'Filter Udara', intervalKm: 12000, intervalMonths: 12),
  StandardRule(
    partName: 'Kampas Rem & Minyak Rem',
    intervalKm: 12000,
    intervalMonths: 12,
  ),
];

const _car = [
  StandardRule(
    partName: 'Oli Mesin & Filter Oli',
    intervalKm: 10000,
    intervalMonths: 6,
  ),
  StandardRule(
    partName: 'Filter Udara & Filter Kabin AC',
    intervalKm: 20000,
    intervalMonths: 12,
  ),
  StandardRule(partName: 'Busi', intervalKm: 20000, intervalMonths: 24),
  StandardRule(partName: 'Minyak Rem', intervalKm: 40000, intervalMonths: 24),
  StandardRule(
    partName: 'Rotasi Ban & Balancing',
    intervalKm: 10000,
    intervalMonths: 6,
  ),
];

List<StandardRule> getStandardRules(String vehicleType, String? transmission) {
  if (vehicleType == 'car') return _car;
  return transmission == 'manual' ? _motorcycleManual : _motorcycleMatic;
}
