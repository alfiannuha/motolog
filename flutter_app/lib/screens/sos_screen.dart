import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../components.dart';
import '../logic/emergency_contacts.dart';
import '../logic/nearby.dart';
import '../ui.dart';
import 'nearby_screen.dart';
import 'troubleshooting_screen.dart';

class SosScreen extends StatefulWidget {
  const SosScreen({super.key, this.transmission});

  final String? transmission;

  @override
  State<SosScreen> createState() => _SosScreenState();
}

class _SosScreenState extends State<SosScreen> {
  bool _locating = false;
  bool _serviceEnabled = true;
  LocationPermission _permission = LocationPermission.denied;
  Position? _position;
  List<EmergencyContact> _contacts = const [];
  bool _loadingContacts = true;

  @override
  void initState() {
    super.initState();
    _checkLocation();
    _loadContacts();
  }

  Future<void> _loadContacts() async {
    final contacts = await emergencyContactsStore.load();
    if (!mounted) return;
    setState(() {
      _contacts = contacts;
      _loadingContacts = false;
    });
  }

  /// Checks current permission without prompting so SOS screen never nags.
  Future<void> _checkLocation() async {
    final enabled = await Geolocator.isLocationServiceEnabled();
    final permission = await Geolocator.checkPermission();
    if (!mounted) return;
    setState(() {
      _serviceEnabled = enabled;
      _permission = permission;
    });
    if (enabled &&
        (permission == LocationPermission.whileInUse ||
            permission == LocationPermission.always)) {
      final last = await Geolocator.getLastKnownPosition();
      if (!mounted) return;
      if (last != null) setState(() => _position = last);
    }
  }

  Future<void> _enableLocation() async {
    if (_locating) return;
    setState(() => _locating = true);
    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        if (!mounted) return;
        setState(() {
          _locating = false;
          _serviceEnabled = false;
        });
        return;
      }
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (!mounted) return;
      setState(() => _permission = permission);
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        setState(() => _locating = false);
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
      if (!mounted) return;
      setState(() {
        _position = position;
        _locating = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _locating = false);
    }
  }

  String get _locationStatus {
    if (!_serviceEnabled) return 'GPS tidak aktif';
    if (_permission == LocationPermission.deniedForever) {
      return 'Izin lokasi ditolak permanen';
    }
    if (_permission == LocationPermission.denied) {
      return 'Izin lokasi belum diberikan';
    }
    if (_position == null) return 'Mencari lokasi…';
    final accuracy = _position!.accuracy.isFinite
        ? _position!.accuracy.round()
        : null;
    return accuracy == null
        ? 'Lokasi tersedia'
        : 'Lokasi tersedia · akurasi ±$accuracy m';
  }

  bool get _hasUsableLocation =>
      _serviceEnabled &&
      _position != null &&
      (_permission == LocationPermission.whileInUse ||
          _permission == LocationPermission.always);

  String? get _accuracyNote {
    final accuracy = _position?.accuracy;
    if (accuracy == null || !accuracy.isFinite) return null;
    if (accuracy > 100) {
      return 'Akurasi rendah (±${accuracy.round()} m). Lokasi mungkin tidak tepat.';
    }
    return null;
  }

  Future<void> _activateSos() async {
    HapticFeedback.mediumImpact();
    final ok = await confirmAction(
      context,
      title: 'Aktifkan SOS?',
      message:
          'MotoLog akan menampilkan pilihan bantuan darurat dan lokasimu. Tidak ada yang dihubungi otomatis — semua tindakan butuh persetujuanmu.',
      confirmLabel: 'Buka bantuan',
    );
    if (!ok || !mounted) return;
    await _checkLocation();
    if (!mounted) return;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      useSafeArea: true,
      builder: (sheetContext) => _SosActionSheet(
        position: _hasUsableLocation ? _position : null,
        accuracyNote: _accuracyNote,
        contacts: _contacts,
        onShare: _shareLocation,
        onCall: _callNumber,
        onNearby: (category) {
          Navigator.pop(sheetContext);
          _openNearby(category);
        },
        onGuide: () {
          Navigator.pop(sheetContext);
          _openGuide();
        },
      ),
    );
  }

  Future<void> _shareLocation() async {
    final position = _position;
    if (position == null) return;
    final accuracy = position.accuracy.isFinite
        ? ' (akurasi ±${position.accuracy.round()} m)'
        : '';
    final mapsLink =
        'https://maps.apple.com/?ll=${position.latitude},${position.longitude}';
    await SharePlus.instance.share(
      ShareParams(text: 'Saya butuh bantuan di lokasi ini: $mapsLink$accuracy'),
    );
  }

  Future<void> _callNumber(String phone) async {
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

  void _openNearby(NearbyCategory category) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => NearbyPlacesScreen(category: category)),
    );
  }

  void _openGuide() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) =>
            TroubleshootingScreen(transmission: widget.transmission),
      ),
    );
  }

  Future<void> _editContact({EmergencyContact? contact, int? index}) async {
    final name = TextEditingController(text: contact?.name ?? '');
    final phone = TextEditingController(text: contact?.phone ?? '');
    String? error;
    final saved = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setDialogState) => AlertDialog(
          title: Text(
            contact == null ? 'Tambah kontak darurat' : 'Edit kontak',
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: name,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(labelText: 'Nama'),
              ),
              const SizedBox(height: MotoSpacing.sm),
              TextField(
                controller: phone,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(labelText: 'Nomor telepon'),
              ),
              if (error != null) ...[
                const SizedBox(height: MotoSpacing.sm),
                ErrorBox(message: error!),
              ],
              const SizedBox(height: MotoSpacing.md),
              Text(
                'Disimpan hanya di perangkat ini.',
                style: Theme.of(dialogContext).textTheme.bodySmall,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Batal'),
            ),
            FilledButton(
              onPressed: () {
                if (name.text.trim().isEmpty || phone.text.trim().isEmpty) {
                  setDialogState(() => error = 'Nama dan nomor wajib diisi.');
                  return;
                }
                Navigator.pop(dialogContext, true);
              },
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
    if (saved == true) {
      final updated = [..._contacts];
      final entry = EmergencyContact(
        name: name.text.trim(),
        phone: phone.text.trim(),
      );
      if (index == null) {
        updated.add(entry);
      } else {
        updated[index] = entry;
      }
      await emergencyContactsStore.save(updated);
      if (mounted) setState(() => _contacts = updated);
    }
    name.dispose();
    phone.dispose();
  }

  Future<void> _deleteContact(int index) async {
    final ok = await confirmAction(
      context,
      title: 'Hapus kontak',
      message: 'Hapus ${_contacts[index].name} dari kontak darurat?',
      confirmLabel: 'Hapus',
    );
    if (!ok || !mounted) return;
    final updated = [..._contacts]..removeAt(index);
    await emergencyContactsStore.save(updated);
    if (mounted) setState(() => _contacts = updated);
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final locationReady = _hasUsableLocation;
    return Scaffold(
      appBar: AppBar(title: const Text('SOS')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          MotoSpacing.screen,
          MotoSpacing.xs,
          MotoSpacing.screen,
          MotoSpacing.xxxl,
        ),
        children: [
          EntranceItem(
            index: 0,
            child: MotoCard(
              child: Padding(
                padding: const EdgeInsets.all(MotoSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        PulseRing(
                          color: tokens.statusOverdue,
                          child: Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: tokens.statusOverdue.withValues(
                                alpha: 0.16,
                              ),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.sos_rounded,
                              color: tokens.statusOverdue,
                            ),
                          ),
                        ),
                        const SizedBox(width: MotoSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Darurat di jalan?',
                                style: MotoType.sectionHeading.copyWith(
                                  color: tokens.textPrimary,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Cari bengkel, tambal ban, atau SPBU terdekat.',
                                style: MotoType.captionStyle.copyWith(
                                  color: tokens.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: MotoSpacing.lg),
                    Row(
                      children: [
                        Icon(
                          locationReady
                              ? Icons.my_location_rounded
                              : Icons.location_off_rounded,
                          size: 16,
                          color: locationReady
                              ? tokens.statusHealthy
                              : tokens.textSecondary,
                        ),
                        const SizedBox(width: MotoSpacing.xs),
                        Expanded(
                          child: Text(
                            _locating ? 'Mengambil lokasi…' : _locationStatus,
                            style: MotoType.captionStyle.copyWith(
                              color: tokens.textSecondary,
                            ),
                          ),
                        ),
                        if (!locationReady && !_locating)
                          TextButton(
                            onPressed:
                                _permission == LocationPermission.deniedForever
                                ? () => Geolocator.openAppSettings()
                                : _enableLocation,
                            style: TextButton.styleFrom(
                              visualDensity: VisualDensity.compact,
                              minimumSize: const Size(0, 36),
                            ),
                            child: Text(
                              _permission == LocationPermission.deniedForever
                                  ? 'Pengaturan'
                                  : 'Aktifkan',
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: MotoSpacing.md),
                    FilledButton.icon(
                      onPressed: _activateSos,
                      style: FilledButton.styleFrom(
                        backgroundColor: tokens.statusOverdue,
                        foregroundColor: Colors.white,
                      ),
                      icon: const Icon(Icons.warning_rounded),
                      label: const Text('Aktifkan SOS'),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: MotoSpacing.xxl),
          const SectionHeader(title: 'Bantuan terdekat'),
          const SizedBox(height: MotoSpacing.sm),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: MotoSpacing.md,
            crossAxisSpacing: MotoSpacing.md,
            childAspectRatio: 1.15,
            children: [
              _ServiceTile(
                icon: Icons.build_rounded,
                title: 'Bengkel',
                subtitle: 'Servis motor terdekat',
                onTap: () => _openNearby(NearbyCategory.workshop),
              ),
              _ServiceTile(
                icon: Icons.tire_repair_rounded,
                title: 'Tambal Ban',
                subtitle: 'Ban tubeless & dalam',
                onTap: () => _openNearby(NearbyCategory.tireShop),
              ),
              _ServiceTile(
                icon: Icons.local_gas_station_rounded,
                title: 'SPBU',
                subtitle: 'Isi bahan bakar',
                onTap: () => _openNearby(NearbyCategory.fuelStation),
              ),
              _ServiceTile(
                icon: Icons.deck_rounded,
                title: 'Rest Area',
                subtitle: 'Istirahat & fasilitas',
                onTap: () => _openNearby(NearbyCategory.restArea),
              ),
            ],
          ),
          const SizedBox(height: MotoSpacing.md),
          MotoCard(
            onTap: _openGuide,
            child: Padding(
              padding: const EdgeInsets.all(MotoSpacing.lg),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: tokens.surfaceAlt,
                      borderRadius: BorderRadius.circular(
                        MotoDims.controlRadius,
                      ),
                    ),
                    child: Icon(Icons.menu_book_rounded, color: tokens.accent),
                  ),
                  const SizedBox(width: MotoSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Panduan Darurat',
                          style: MotoType.cardTitle.copyWith(
                            color: tokens.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Langkah interaktif saat motor bermasalah',
                          style: MotoType.captionStyle.copyWith(
                            color: tokens.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.chevron_right_rounded, color: tokens.textMuted),
                ],
              ),
            ),
          ),
          const SizedBox(height: MotoSpacing.xxl),
          SectionHeader(
            title: 'Kontak darurat',
            actionLabel: 'Tambah',
            onAction: () => _editContact(),
          ),
          const SizedBox(height: MotoSpacing.sm),
          MotoCard(
            child: _loadingContacts
                ? const Padding(
                    padding: EdgeInsets.all(MotoSpacing.lg),
                    child: SkeletonBox(height: 20),
                  )
                : _contacts.isEmpty
                ? Padding(
                    padding: const EdgeInsets.all(MotoSpacing.lg),
                    child: Text(
                      'Belum ada kontak darurat. Tambahkan keluarga atau teman yang bisa dihubungi saat darurat.',
                      style: MotoType.bodyStyle.copyWith(
                        color: tokens.textSecondary,
                      ),
                    ),
                  )
                : Column(
                    children: [
                      for (var i = 0; i < _contacts.length; i++) ...[
                        if (i > 0) Divider(height: 1, color: tokens.outline),
                        ListTile(
                          title: Text(_contacts[i].name),
                          subtitle: Text(_contacts[i].phone),
                          onTap: () =>
                              _editContact(contact: _contacts[i], index: i),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                tooltip: 'Telepon ${_contacts[i].name}',
                                onPressed: () =>
                                    _callNumber(_contacts[i].phone),
                                icon: const Icon(Icons.call_rounded),
                              ),
                              IconButton(
                                tooltip: 'Hapus kontak',
                                onPressed: () => _deleteContact(i),
                                icon: const Icon(Icons.delete_outline_rounded),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
          ),
          const SizedBox(height: MotoSpacing.lg),
          Text(
            'MotoLog tidak menghubungi layanan darurat secara otomatis. Semua panggilan dan berbagi lokasi hanya berjalan setelah kamu menekan tombol.',
            style: MotoType.captionStyle.copyWith(color: tokens.textMuted),
          ),
        ],
      ),
    );
  }
}

class _ServiceTile extends StatelessWidget {
  const _ServiceTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return MotoCard(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(MotoSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: tokens.accent.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(MotoDims.controlRadius),
              ),
              child: Icon(icon, color: tokens.accent, size: 22),
            ),
            const Spacer(),
            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: MotoType.cardTitle.copyWith(color: tokens.textPrimary),
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: MotoType.captionStyle.copyWith(
                color: tokens.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SosActionSheet extends StatelessWidget {
  const _SosActionSheet({
    required this.position,
    required this.accuracyNote,
    required this.contacts,
    required this.onShare,
    required this.onCall,
    required this.onNearby,
    required this.onGuide,
  });

  final Position? position;
  final String? accuracyNote;
  final List<EmergencyContact> contacts;
  final Future<void> Function() onShare;
  final void Function(String phone) onCall;
  final ValueChanged<NearbyCategory> onNearby;
  final VoidCallback onGuide;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          MotoSpacing.screen,
          0,
          MotoSpacing.screen,
          MotoSpacing.xl,
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Bantuan darurat',
                style: MotoType.sectionHeading.copyWith(
                  color: tokens.textPrimary,
                ),
              ),
              const SizedBox(height: MotoSpacing.xs),
              Text(
                'Pilih tindakan dengan sengaja. Tidak ada yang dihubungi otomatis.',
                style: MotoType.captionStyle.copyWith(
                  color: tokens.textSecondary,
                ),
              ),
              const SizedBox(height: MotoSpacing.lg),
              Container(
                padding: const EdgeInsets.all(MotoSpacing.md),
                decoration: BoxDecoration(
                  color: tokens.surfaceAlt,
                  borderRadius: BorderRadius.circular(MotoDims.controlRadius),
                ),
                child: Row(
                  children: [
                    Icon(
                      position == null
                          ? Icons.location_off_rounded
                          : Icons.my_location_rounded,
                      size: 18,
                      color: position == null
                          ? tokens.textSecondary
                          : tokens.statusHealthy,
                    ),
                    const SizedBox(width: MotoSpacing.sm),
                    Expanded(
                      child: Text(
                        position == null
                            ? 'Lokasi tidak tersedia. Aktifkan lokasi di halaman SOS untuk membagikannya.'
                            : 'Lokasi: ${position!.latitude.toStringAsFixed(5)}, ${position!.longitude.toStringAsFixed(5)}',
                        style: MotoType.captionStyle.copyWith(
                          color: tokens.textPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (accuracyNote != null) ...[
                const SizedBox(height: MotoSpacing.sm),
                Text(
                  accuracyNote!,
                  style: MotoType.captionStyle.copyWith(
                    color: tokens.statusWarning,
                  ),
                ),
              ],
              const SizedBox(height: MotoSpacing.lg),
              FilledButton.icon(
                onPressed: position == null ? null : onShare,
                icon: const Icon(Icons.share_rounded),
                label: const Text('Bagikan lokasi saya'),
              ),
              const SizedBox(height: MotoSpacing.md),
              if (contacts.isEmpty)
                Text(
                  'Belum ada kontak darurat. Tambahkan dulu di halaman SOS.',
                  textAlign: TextAlign.center,
                  style: MotoType.captionStyle.copyWith(
                    color: tokens.textSecondary,
                  ),
                )
              else
                for (final contact in contacts)
                  Padding(
                    padding: const EdgeInsets.only(bottom: MotoSpacing.sm),
                    child: OutlinedButton.icon(
                      onPressed: () => onCall(contact.phone),
                      icon: const Icon(Icons.call_rounded),
                      label: Text('Telepon ${contact.name}'),
                    ),
                  ),
              const SizedBox(height: MotoSpacing.sm),
              OutlinedButton.icon(
                onPressed: () => onNearby(NearbyCategory.workshop),
                icon: const Icon(Icons.build_rounded),
                label: const Text('Cari bengkel terdekat'),
              ),
              const SizedBox(height: MotoSpacing.sm),
              OutlinedButton.icon(
                onPressed: () => onNearby(NearbyCategory.tireShop),
                icon: const Icon(Icons.tire_repair_rounded),
                label: const Text('Cari tambal ban terdekat'),
              ),
              const SizedBox(height: MotoSpacing.sm),
              OutlinedButton.icon(
                onPressed: () => onNearby(NearbyCategory.fuelStation),
                icon: const Icon(Icons.local_gas_station_rounded),
                label: const Text('Cari SPBU terdekat'),
              ),
              const SizedBox(height: MotoSpacing.sm),
              OutlinedButton.icon(
                onPressed: onGuide,
                icon: const Icon(Icons.menu_book_rounded),
                label: const Text('Panduan darurat'),
              ),
              const SizedBox(height: MotoSpacing.md),
              Text(
                'Jika ada api, asap, atau kebocoran bahan bakar, menjauhlah ke tempat aman dan hubungi layanan darurat setempat.',
                style: MotoType.captionStyle.copyWith(
                  color: tokens.statusWarning,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
