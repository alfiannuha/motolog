import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';

import '../components.dart';
import '../logic/nearby.dart';
import '../ui.dart';

const _radiusOptions = [1, 3, 5, 10];

class NearbyPlacesScreen extends StatefulWidget {
  const NearbyPlacesScreen({super.key, required this.category});

  final NearbyCategory category;

  @override
  State<NearbyPlacesScreen> createState() => _NearbyPlacesScreenState();
}

enum _LocationProblem {
  serviceDisabled,
  denied,
  permanentlyDenied,
  unavailable,
}

class _NearbyPlacesScreenState extends State<NearbyPlacesScreen> {
  final _client = NearbyClient();
  final _mapController = MapController();

  LatLng? _userPosition;
  LatLng? _searchCenter;
  double? _accuracy;
  bool _manualCenter = false;
  bool _locating = true;
  _LocationProblem? _locationProblem;

  List<NearbyPlace>? _places;
  String? _error;
  bool _mapView = false;
  int _radiusKm = 5;
  bool _onlyOpen = false;
  NearbyPlace? _selected;

  @override
  void initState() {
    super.initState();
    _locate();
  }

  Future<void> _locate() async {
    setState(() {
      _locating = true;
      _locationProblem = null;
      _error = null;
    });
    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        if (!mounted) return;
        setState(() {
          _locating = false;
          _locationProblem = _LocationProblem.serviceDisabled;
        });
        return;
      }
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.deniedForever) {
        if (!mounted) return;
        setState(() {
          _locating = false;
          _locationProblem = _LocationProblem.permanentlyDenied;
        });
        return;
      }
      if (permission == LocationPermission.denied) {
        if (!mounted) return;
        setState(() {
          _locating = false;
          _locationProblem = _LocationProblem.denied;
        });
        return;
      }
      Position? position;
      try {
        position = await Geolocator.getCurrentPosition(
          locationSettings: const LocationSettings(
            accuracy: LocationAccuracy.medium,
            timeLimit: Duration(seconds: 15),
          ),
        );
      } catch (_) {
        position = await Geolocator.getLastKnownPosition();
      }
      if (position == null) {
        if (!mounted) return;
        setState(() {
          _locating = false;
          _locationProblem = _LocationProblem.unavailable;
        });
        return;
      }
      if (!mounted) return;
      final fix = position;
      final point = LatLng(fix.latitude, fix.longitude);
      setState(() {
        _locating = false;
        _userPosition = point;
        _searchCenter = point;
        _manualCenter = false;
        _accuracy = fix.accuracy.isFinite ? fix.accuracy : null;
      });
      await _fetch();
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _locating = false;
        _locationProblem = _LocationProblem.unavailable;
      });
    }
  }

  Future<void> _fetch() async {
    final center = _searchCenter;
    if (center == null) return;
    setState(() {
      _places = null;
      _error = null;
      _selected = null;
    });
    try {
      final result = await _client.search(
        category: widget.category,
        lat: center.latitude,
        lon: center.longitude,
        radiusMeters: 10000,
        originLat: center.latitude,
        originLon: center.longitude,
      );
      if (!mounted) return;
      setState(() => _places = result);
    } on NearbyException catch (error) {
      if (!mounted) return;
      setState(() => _error = error.message);
    }
  }

  List<NearbyPlace> get _visiblePlaces {
    final center = _searchCenter;
    final all = _places ?? const <NearbyPlace>[];
    if (center == null) return all;
    final now = DateTime.now();
    return all.where((place) {
      final distance = haversineKm(
        center.latitude,
        center.longitude,
        place.lat,
        place.lon,
      );
      if (distance > _radiusKm) return false;
      if (_onlyOpen && isOpenAt(place.openingHours, now) != true) return false;
      return true;
    }).toList();
  }

  Future<void> _call(NearbyPlace place) async {
    final phone = place.phone;
    if (phone == null) return;
    final digits = phone.replaceAll(RegExp(r'[^\d+]'), '');
    if (digits.isEmpty) {
      showSnack(context, 'Nomor telepon tidak valid.');
      return;
    }
    final ok = await launchUrl(Uri(scheme: 'tel', path: digits));
    if (!ok && mounted) {
      showSnack(context, 'Tidak bisa membuka aplikasi telepon.');
    }
  }

  Future<void> _navigate(NearbyPlace place) async {
    final destination = '${place.lat},${place.lon}';
    final uri = defaultTargetPlatform == TargetPlatform.iOS
        ? Uri.parse('https://maps.apple.com/?daddr=$destination&dirflg=d')
        : Uri.parse(
            'https://www.google.com/maps/dir/?api=1&destination=$destination',
          );
    final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!ok && mounted) showSnack(context, 'Tidak bisa membuka aplikasi peta.');
  }

  Future<void> _pickCenterOnMap(LatLng point) async {
    setState(() {
      _searchCenter = point;
      _manualCenter = true;
    });
    if (_mapView) _mapController.move(point, _mapController.camera.zoom);
    await _fetch();
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Scaffold(
      appBar: AppBar(title: Text(widget.category.title)),
      body: _locating ? const ListSkeleton(count: 3) : _buildContent(tokens),
    );
  }

  Widget _buildContent(MotoLogTokens tokens) {
    if (_locationProblem != null) return _buildLocationProblem(tokens);
    final visible = _visiblePlaces;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            MotoSpacing.screen,
            MotoSpacing.xs,
            MotoSpacing.screen,
            MotoSpacing.sm,
          ),
          child: Row(
            children: [
              Expanded(
                child: MotoSegmentedControl(
                  labels: const ['Daftar', 'Peta'],
                  selectedIndex: _mapView ? 1 : 0,
                  onChanged: (index) => setState(() {
                    _mapView = index == 1;
                  }),
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 40,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: MotoSpacing.screen),
            children: [
              for (final radius in _radiusOptions)
                Padding(
                  padding: const EdgeInsets.only(right: MotoSpacing.sm),
                  child: ChoiceChip(
                    label: Text('$radius km'),
                    selected: _radiusKm == radius,
                    onSelected: (_) => setState(() => _radiusKm = radius),
                  ),
                ),
              FilterChip(
                label: const Text('Buka sekarang'),
                selected: _onlyOpen,
                onSelected: (value) => setState(() => _onlyOpen = value),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(
            MotoSpacing.screen,
            MotoSpacing.sm,
            MotoSpacing.screen,
            0,
          ),
          child: Row(
            children: [
              Icon(Icons.my_location_rounded, size: 14, color: tokens.accent),
              const SizedBox(width: MotoSpacing.xs),
              Expanded(
                child: Text(
                  _manualCenter
                      ? 'Mencari di titik pilihan di peta'
                      : _accuracy == null
                      ? 'Lokasi saat ini'
                      : 'Lokasi saat ini · akurasi ±${_accuracy!.round()} m',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: MotoType.captionStyle.copyWith(
                    color: tokens.textSecondary,
                  ),
                ),
              ),
              if (_manualCenter)
                TextButton(
                  onPressed: () {
                    final user = _userPosition;
                    if (user == null) return;
                    setState(() {
                      _searchCenter = user;
                      _manualCenter = false;
                    });
                    _fetch();
                  },
                  style: TextButton.styleFrom(
                    visualDensity: VisualDensity.compact,
                    padding: const EdgeInsets.symmetric(
                      horizontal: MotoSpacing.sm,
                    ),
                    minimumSize: const Size(0, 32),
                  ),
                  child: const Text('Lokasi saya'),
                ),
            ],
          ),
        ),
        Expanded(child: _buildResults(tokens, visible)),
      ],
    );
  }

  Widget _buildLocationProblem(MotoLogTokens tokens) {
    final (
      icon,
      title,
      message,
      actionLabel,
      action,
    ) = switch (_locationProblem!) {
      _LocationProblem.serviceDisabled => (
        Icons.location_off_rounded,
        'GPS tidak aktif',
        'Aktifkan layanan lokasi agar MotoLog bisa mencari tempat terdekat di sekitarmu.',
        'Buka pengaturan lokasi',
        () => Geolocator.openLocationSettings(),
      ),
      _LocationProblem.denied => (
        Icons.location_disabled_rounded,
        'Izin lokasi diperlukan',
        'MotoLog memakai lokasi hanya untuk mencari bengkel, tambal ban, SPBU, atau rest area di sekitarmu. Lokasi tidak dibagikan tanpa izinmu.',
        'Izinkan lokasi',
        _locate,
      ),
      _LocationProblem.permanentlyDenied => (
        Icons.location_disabled_rounded,
        'Izin lokasi ditolak',
        'Izinkan akses lokasi untuk MotoLog di Pengaturan iOS agar tempat terdekat bisa ditampilkan.',
        'Buka Pengaturan',
        () => Geolocator.openAppSettings(),
      ),
      _LocationProblem.unavailable => (
        Icons.location_searching_rounded,
        'Lokasi belum tersedia',
        'Sinyal lokasi belum didapat. Coba di area terbuka atau periksa pengaturan lokasi.',
        'Coba lagi',
        _locate,
      ),
    };
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: MotoSpacing.screen),
      children: [
        const SizedBox(height: 32),
        EmptyState(
          icon: icon,
          title: title,
          message: message,
          actionLabel: actionLabel,
          onAction: action,
        ),
        if (_locationProblem != _LocationProblem.serviceDisabled &&
            _locationProblem != _LocationProblem.permanentlyDenied)
          Center(
            child: TextButton(
              onPressed: _locate,
              child: const Text('Coba lagi'),
            ),
          ),
      ],
    );
  }

  Widget _buildResults(MotoLogTokens tokens, List<NearbyPlace> visible) {
    if (_error != null) {
      return ListView(
        padding: const EdgeInsets.all(MotoSpacing.screen),
        children: [ErrorBox(message: _error!, onRetry: _fetch)],
      );
    }
    if (_places == null) return const ListSkeleton(count: 2);
    if (visible.isEmpty) {
      return RefreshIndicator(
        onRefresh: _fetch,
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: MotoSpacing.screen),
          children: [
            const SizedBox(height: 16),
            EmptyState(
              icon: Icons.location_searching_rounded,
              title: 'Tidak ditemukan dalam $_radiusKm km',
              message: _onlyOpen
                  ? 'Coba matikan filter "Buka sekarang" atau perbesar radius pencarian.'
                  : 'Data peta mungkin belum lengkap di area ini. Coba perbesar radius atau geser titik pencarian di peta.',
              actionLabel: _radiusKm < 10 ? 'Perluas ke 10 km' : 'Muat ulang',
              onAction: _radiusKm < 10
                  ? () => setState(() => _radiusKm = 10)
                  : _fetch,
            ),
          ],
        ),
      );
    }
    final listView = RefreshIndicator(
      onRefresh: _fetch,
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(
          MotoSpacing.screen,
          MotoSpacing.md,
          MotoSpacing.screen,
          MotoSpacing.xxxl,
        ),
        itemCount: visible.length + 1,
        separatorBuilder: (_, _) => const SizedBox(height: MotoSpacing.md),
        itemBuilder: (context, index) {
          if (index == visible.length) return const _SourceNote();
          return _PlaceCard(
            place: visible[index],
            center: _searchCenter!,
            onCall: () => _call(visible[index]),
            onNavigate: () => _navigate(visible[index]),
          );
        },
      ),
    );
    return AnimatedSwitcher(
      duration: context.motionStandard,
      switchInCurve: MotoMotion.standardCurve,
      switchOutCurve: Curves.easeInCubic,
      child: _mapView
          ? KeyedSubtree(
              key: const ValueKey('map'),
              child: _buildMap(tokens, visible),
            )
          : KeyedSubtree(key: const ValueKey('list'), child: listView),
    );
  }

  Widget _buildMap(MotoLogTokens tokens, List<NearbyPlace> visible) {
    final center = _searchCenter!;
    final selected = visible.contains(_selected) ? _selected : null;
    return Column(
      children: [
        Expanded(
          child: FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: center,
              initialZoom: 13,
              onLongPress: (_, point) => _pickCenterOnMap(point),
              onTap: (_, _) {
                if (_selected != null) setState(() => _selected = null);
              },
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'app.motolog.nuha',
              ),
              MarkerLayer(
                markers: [
                  if (_userPosition != null)
                    Marker(
                      point: _userPosition!,
                      width: 22,
                      height: 22,
                      child: _Dot(color: tokens.statusInfo),
                    ),
                  if (_manualCenter)
                    Marker(
                      point: center,
                      width: 26,
                      height: 26,
                      child: Icon(
                        Icons.search_rounded,
                        color: tokens.accent,
                        semanticLabel: 'Titik pencarian',
                      ),
                    ),
                  for (final place in visible)
                    Marker(
                      point: LatLng(place.lat, place.lon),
                      width: 40,
                      height: 40,
                      child: GestureDetector(
                        onTap: () => setState(() => _selected = place),
                        child: _PlaceMarker(
                          selected: place == selected,
                          color: tokens.accent,
                        ),
                      ),
                    ),
                ],
              ),
              SimpleAttributionLayer.singleLink(
                text: '© OpenStreetMap contributors',
              ),
            ],
          ),
        ),
        if (selected != null)
          Padding(
            padding: const EdgeInsets.all(MotoSpacing.md),
            child: _PlaceCard(
              place: selected,
              center: center,
              onCall: () => _call(selected),
              onNavigate: () => _navigate(selected),
            ),
          )
        else
          Padding(
            padding: const EdgeInsets.all(MotoSpacing.md),
            child: Text(
              'Ketuk penanda untuk detail · tekan lama peta untuk mencari di titik itu',
              textAlign: TextAlign.center,
              style: MotoType.captionStyle.copyWith(
                color: tokens.textSecondary,
              ),
            ),
          ),
      ],
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({required this.color});
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
        border: Border.all(color: Colors.white, width: 3),
        boxShadow: const [BoxShadow(color: Colors.black38, blurRadius: 4)],
      ),
    );
  }
}

class _PlaceMarker extends StatelessWidget {
  const _PlaceMarker({required this.selected, required this.color});
  final bool selected;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AnimatedScale(
        scale: selected ? 1.2 : 1,
        duration: context.motionFast,
        child: Icon(
          Icons.location_on_rounded,
          size: 34,
          color: selected ? color : color.withValues(alpha: 0.85),
          shadows: const [Shadow(color: Colors.black45, blurRadius: 4)],
        ),
      ),
    );
  }
}

class _SourceNote extends StatelessWidget {
  const _SourceNote();

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Padding(
      padding: const EdgeInsets.only(top: MotoSpacing.sm),
      child: Text(
        'Data peta © OpenStreetMap contributors. Informasi dapat belum lengkap; status buka/tutup bukan data real-time.',
        textAlign: TextAlign.center,
        style: MotoType.captionStyle.copyWith(
          color: tokens.textMuted,
          fontSize: 11,
        ),
      ),
    );
  }
}

class _PlaceCard extends StatelessWidget {
  const _PlaceCard({
    required this.place,
    required this.center,
    required this.onCall,
    required this.onNavigate,
  });

  final NearbyPlace place;
  final LatLng center;
  final VoidCallback onCall;
  final VoidCallback onNavigate;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final distance = haversineKm(
      center.latitude,
      center.longitude,
      place.lat,
      place.lon,
    );
    final openNow = isOpenAt(place.openingHours, DateTime.now());
    final hoursText = place.openingHours == null
        ? 'Jam buka tidak tersedia'
        : openNow == true
        ? 'Buka sekarang · ${place.openingHours}'
        : openNow == false
        ? 'Tutup · ${place.openingHours}'
        : place.openingHours!;
    final hoursColor = place.openingHours == null
        ? tokens.textMuted
        : openNow == true
        ? tokens.statusHealthy
        : openNow == false
        ? tokens.statusOverdue
        : tokens.textSecondary;
    return MotoCard(
      child: Padding(
        padding: const EdgeInsets.all(MotoSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    place.displayName,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: MotoType.cardTitle.copyWith(
                      color: tokens.textPrimary,
                      fontSize: MotoType.title,
                    ),
                  ),
                ),
                const SizedBox(width: MotoSpacing.sm),
                Text(
                  formatDistance(distance),
                  style: MotoType.captionStyle.copyWith(
                    color: tokens.accent,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: MotoSpacing.sm),
            _InfoLine(
              icon: Icons.place_outlined,
              text: place.address ?? 'Alamat tidak tersedia',
              muted: place.address == null,
            ),
            const SizedBox(height: MotoSpacing.xs),
            _InfoLine(
              icon: Icons.schedule_rounded,
              text: hoursText,
              color: hoursColor,
            ),
            if (place.fuelTypes.isNotEmpty) ...[
              const SizedBox(height: MotoSpacing.xs),
              _InfoLine(
                icon: Icons.local_gas_station_outlined,
                text: 'BBM: ${place.fuelTypes.join(', ')}',
              ),
            ],
            if (place.facilities.isNotEmpty) ...[
              const SizedBox(height: MotoSpacing.xs),
              _InfoLine(
                icon: Icons.chair_outlined,
                text: 'Fasilitas: ${place.facilities.join(', ')}',
              ),
            ],
            if (place.openingHours == null && place.phone == null) ...[
              const SizedBox(height: MotoSpacing.xs),
              Text(
                'Nomor telepon tidak tersedia',
                style: MotoType.captionStyle.copyWith(color: tokens.textMuted),
              ),
            ],
            const SizedBox(height: MotoSpacing.md),
            Row(
              children: [
                if (place.phone != null) ...[
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: onCall,
                      icon: const Icon(Icons.call_rounded, size: 18),
                      label: const Text('Telepon'),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(0, 44),
                      ),
                    ),
                  ),
                  const SizedBox(width: MotoSpacing.sm),
                ],
                Expanded(
                  child: FilledButton.icon(
                    onPressed: onNavigate,
                    icon: const Icon(Icons.navigation_rounded, size: 18),
                    label: const Text('Rute'),
                    style: FilledButton.styleFrom(
                      minimumSize: const Size(0, 44),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoLine extends StatelessWidget {
  const _InfoLine({
    required this.icon,
    required this.text,
    this.muted = false,
    this.color,
  });

  final IconData icon;
  final String text;
  final bool muted;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final resolved = color ?? (muted ? tokens.textMuted : tokens.textSecondary);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 14, color: resolved),
        const SizedBox(width: MotoSpacing.xs),
        Expanded(
          child: Text(
            text,
            style: MotoType.captionStyle.copyWith(color: resolved),
          ),
        ),
      ],
    );
  }
}
