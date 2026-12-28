import 'package:flutter/material.dart';

import 'api.dart';
import 'models.dart';
import 'screens/garage_screen.dart';
import 'screens/home_screen.dart';
import 'screens/insights_screen.dart';
import 'screens/pin_screen.dart';
import 'screens/service_screen.dart';
import 'screens/trips_screen.dart';
import 'ui.dart';

const kHomeTab = 0;
const kGarageTab = 1;
const kRidesTab = 2;
const kServiceTab = 3;
const kInsightsTab = 4;

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MotoLogApp());
}

class MotoLogApp extends StatelessWidget {
  const MotoLogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MotoLog',
      debugShowCheckedModeBanner: false,
      theme: buildMotoLogTheme(Brightness.light),
      darkTheme: buildMotoLogTheme(Brightness.dark),
      themeMode: ThemeMode.system,
      home: const _Gate(),
    );
  }
}

class _Gate extends StatefulWidget {
  const _Gate();

  @override
  State<_Gate> createState() => _GateState();
}

class _GateState extends State<_Gate> {
  bool? _unlocked;

  @override
  void initState() {
    super.initState();
    _check();
  }

  Future<void> _check() async {
    final token = await api.readToken();
    if (!mounted) return;
    setState(() => _unlocked = token != null && token.isNotEmpty);
  }

  @override
  Widget build(BuildContext context) {
    if (_unlocked == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    return _unlocked! ? const RootShell() : const PinScreen();
  }
}

class RootShell extends StatefulWidget {
  const RootShell({super.key});

  @override
  State<RootShell> createState() => _RootShellState();
}

class _RootShellState extends State<RootShell> {
  int _index = kHomeTab;
  List<Vehicle>? _vehicles;
  String? _vehiclesError;
  String? _activeVehicleId;

  @override
  void initState() {
    super.initState();
    _loadVehicles();
  }

  Future<void> _loadVehicles() async {
    setState(() => _vehiclesError = null);
    try {
      final data = await api.call('vehicles.list');
      if (!mounted) return;
      final vehicles = ((data as List?) ?? const [])
          .whereType<Map<String, dynamic>>()
          .map(Vehicle.fromJson)
          .toList();
      setState(() {
        _vehicles = vehicles;
        if (vehicles.isEmpty) {
          _activeVehicleId = null;
        } else if (!vehicles.any((vehicle) => vehicle.id == _activeVehicleId)) {
          _activeVehicleId = vehicles.first.id;
        }
      });
    } on ApiException catch (error) {
      if (!mounted) return;
      if (error.unauthorized) {
        pushLocked(context);
        return;
      }
      setState(() => _vehiclesError = error.message);
    }
  }

  void _selectVehicle(String id) => setState(() => _activeVehicleId = id);

  void _openTab(int index) => setState(() => _index = index);

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: [
          HomeScreen(
            vehicles: _vehicles,
            vehiclesError: _vehiclesError,
            activeVehicleId: _activeVehicleId,
            onSelectVehicle: _selectVehicle,
            onOpenTab: _openTab,
            onReloadVehicles: _loadVehicles,
          ),
          GarageScreen(
            vehicles: _vehicles,
            error: _vehiclesError,
            activeVehicleId: _activeVehicleId,
            onRefresh: _loadVehicles,
            onOpenVehicle: (id) {
              _selectVehicle(id);
              _openTab(kServiceTab);
            },
          ),
          const TripsScreen(),
          ServiceScreen(
            vehicleId: _activeVehicleId,
            vehicles: _vehicles,
            onSelectVehicle: _selectVehicle,
            onOpenGarage: () => _openTab(kGarageTab),
          ),
          InsightsScreen(
            vehicleId: _activeVehicleId,
            vehicles: _vehicles,
            onOpenGarage: () => _openTab(kGarageTab),
          ),
        ],
      ),
      bottomNavigationBar: DecoratedBox(
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: tokens.outline)),
        ),
        child: NavigationBar(
          selectedIndex: _index,
          onDestinationSelected: _openTab,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home_rounded),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.garage_outlined),
              selectedIcon: Icon(Icons.garage_rounded),
              label: 'Garasi',
            ),
            NavigationDestination(
              icon: Icon(Icons.route_outlined),
              selectedIcon: Icon(Icons.route_rounded),
              label: 'Rides',
            ),
            NavigationDestination(
              icon: Icon(Icons.build_outlined),
              selectedIcon: Icon(Icons.build_rounded),
              label: 'Service',
            ),
            NavigationDestination(
              icon: Icon(Icons.insights_outlined),
              selectedIcon: Icon(Icons.insights_rounded),
              label: 'Insights',
            ),
          ],
        ),
      ),
    );
  }
}

void pushLocked(BuildContext context) {
  Navigator.of(context).pushAndRemoveUntil(
    MaterialPageRoute(builder: (_) => const PinScreen()),
    (_) => false,
  );
}
