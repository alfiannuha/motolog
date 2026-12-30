enum RideVideoTemplate {
  cinematic(
    id: 'cinematic',
    label: 'Cinematic Ride',
    description: 'Pembuka sinematik, rute animasi, statistik, penutup MotoLog.',
    durationSeconds: 9,
  ),
  animatedRoute(
    id: 'animated_route',
    label: 'Animated Route',
    description: 'Rute menjadi fokus utama dengan judul dan statistik ringkas.',
    durationSeconds: 8,
  ),
  socialMedia(
    id: 'social_media',
    label: 'Social Media',
    description:
        'Teks besar dan kontras tinggi untuk dibagikan ke media sosial.',
    durationSeconds: 7,
  ),
  minimalStatistics(
    id: 'minimal_statistics',
    label: 'Minimal Statistics',
    description: 'Tipografi bersih, fokus pada angka perjalanan.',
    durationSeconds: 7,
  );

  const RideVideoTemplate({
    required this.id,
    required this.label,
    required this.description,
    required this.durationSeconds,
  });

  final String id;
  final String label;
  final String description;
  final int durationSeconds;

  static RideVideoTemplate fromId(String? id) =>
      values.where((item) => item.id == id).firstOrNull ?? cinematic;
}

enum RideVideoFormat {
  portrait('portrait', '9:16', 1080, 1920),
  landscape('landscape', '16:9', 1920, 1080),
  square('square', '1:1', 1080, 1080);

  const RideVideoFormat(this.id, this.label, this.baseWidth, this.baseHeight);

  final String id;
  final String label;
  final int baseWidth;
  final int baseHeight;

  static RideVideoFormat fromId(String? id) =>
      values.where((item) => item.id == id).firstOrNull ?? portrait;

  int scaledWidth(int maxHeight) {
    final targetHeight = baseHeight > maxHeight ? maxHeight : baseHeight;
    final scale = targetHeight / baseHeight;
    return (baseWidth * scale).round() ~/ 2 * 2;
  }

  int scaledHeight(int maxHeight) {
    final targetHeight = baseHeight > maxHeight ? maxHeight : baseHeight;
    return targetHeight ~/ 2 * 2;
  }
}

enum RideVideoMusic {
  none('none', 'Tanpa Musik', null),
  loFi('lo_fi', 'Lo-fi Ride', 'assets/audio/ride_lo_fi.m4a'),
  nightDrive('night_drive', 'Night Drive', 'assets/audio/ride_night_drive.m4a'),
  weekend('weekend', 'Weekend Ride', 'assets/audio/ride_weekend.m4a');

  const RideVideoMusic(this.id, this.label, this.asset);

  final String id;
  final String label;
  final String? asset;

  static RideVideoMusic fromId(String? id) =>
      values.where((item) => item.id == id).firstOrNull ?? loFi;
}
