import 'nearby.dart';

class TroubleStep {
  const TroubleStep({
    required this.title,
    required this.detail,
    this.hazardPrompt,
  });

  final String title;
  final String detail;

  /// When set, the user is asked this yes/no hazard question before this step.
  /// "Ya" ends the flow with the hazard safety state.
  final String? hazardPrompt;
}

class TroubleshootingFlow {
  const TroubleshootingFlow({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.causes,
    required this.safety,
    required this.steps,
    required this.recommended,
  });

  final String id;
  final String title;
  final String subtitle;
  final String description;
  final List<String> causes;
  final List<String> safety;
  final List<TroubleStep> steps;
  final NearbyCategory? recommended;
}

const hazardTitle = 'Menjauh dari motor';
const hazardMessage =
    'Jauhi motor dan jangan mencoba memperbaikinya sendiri. Asap, api, atau '
    'kebocoran bahan bakar bisa sangat berbahaya. Menepilah ke tempat aman, '
    'jauhkan orang lain, lalu hubungi layanan darurat setempat atau kontak '
    'daruratmu.';

/// General guidance only — not model-specific workshop instructions.
List<TroubleshootingFlow> buildTroubleshootingFlows({String? transmission}) {
  final isManual = transmission == 'manual';
  final startDetail = isManual
      ? 'Pastikan kunci kontak ON, kill switch di posisi RUN, transmisi di gigi '
          'netral, dan kopling ditarik saat menekan starter.'
      : 'Pastikan kunci kontak ON, kill switch di posisi RUN, stand samping '
          'sudah naik, dan tuas rem ditekan saat menekan starter.';

  return [
    TroubleshootingFlow(
      id: 'wont_start',
      title: 'Motor tidak mau menyala',
      subtitle: 'Starter tidak bereaksi atau mesin tidak hidup',
      description:
          'Mesin tidak mau menyala saat kunci kontak dan tombol starter ditekan.',
      causes: const [
        'Kill switch atau kunci kontak belum ON',
        'Stand samping masih turun (motor matic) atau gigi belum netral',
        'Aki lemah atau terminal kendor',
        'Bahan bakar habis atau kran tertutup',
        'Busi basah, kotor, atau sekring putus',
      ],
      safety: const [
        'Menepilah ke tempat aman dan jauh dari lalu lintas.',
        'Jangan merokok atau menyalakan api di dekat motor.',
        'Jangan menyentuh knalpot atau mesin yang panas.',
      ],
      steps: [
        const TroubleStep(
          title: 'Periksa tanda bahaya',
          detail:
              'Sebelum memeriksa apa pun, pastikan tidak ada bau bahan bakar '
              'yang kuat, asap, atau api di sekitar motor.',
          hazardPrompt: 'Ada bau bahan bakar, asap, atau api?',
        ),
        const TroubleStep(
          title: 'Cek saklar dasar',
          detail:
              'Pastikan kunci kontak ON dan kill switch di posisi RUN.',
        ),
        TroubleStep(
          title: 'Cek posisi starter',
          detail: startDetail,
        ),
        const TroubleStep(
          title: 'Dengar suara starter',
          detail:
              'Jika terdengar "klik" atau starter terasa lemah, kemungkinan aki '
              'lemah. Jangan mendorong motor di jalan ramai.',
        ),
        const TroubleStep(
          title: 'Cek bahan bakar',
          detail:
              'Pastikan tangki berisi bahan bakar dan kran (jika ada) terbuka. '
              'Jangan mengisi bahan bakar saat mesin menyala atau dekat api.',
        ),
        const TroubleStep(
          title: 'Jangan paksa starter',
          detail:
              'Hentikan percobaan jika muncul bau bahan bakar. Jika tetap tidak '
              'menyala, cari bengkel terdekat.',
        ),
      ],
      recommended: NearbyCategory.workshop,
    ),
    TroubleshootingFlow(
      id: 'battery',
      title: 'Masalah aki',
      subtitle: 'Starter lemah, lampu redup, atau klakson lemah',
      description:
          'Starter terasa lemah, lampu/klakson redup, atau lampu indikator mati.',
      causes: const [
        'Aki lemah atau sudah tua',
        'Terminal aki kendor atau berkarat',
        'Sekring putus',
        'Sistem pengisian bermasalah',
      ],
      safety: const [
        'Jangan membuka aki atau menyentuh cairan aki.',
        'Jangan mencoba jumper kabel sendiri di pinggir jalan jika tidak yakin.',
        'Jauhkan aki dari api dan bahan bakar.',
      ],
      steps: [
        const TroubleStep(
          title: 'Periksa tanda bahaya',
          detail:
              'Pastikan tidak ada bau asam menyengat, aki menggembung, atau '
              'cairan bocor.',
          hazardPrompt: 'Ada bau menyengat, aki menggembung, atau cairan bocor?',
        ),
        const TroubleStep(
          title: 'Cek lampu dan klakson',
          detail:
              'Nyalakan kunci kontak. Jika lampu sangat redup atau klakson '
              'tidak berbunyi, aki kemungkinan lemah.',
        ),
        const TroubleStep(
          title: 'Lihat terminal aki dari luar',
          detail:
              'Periksa secara visual apakah ada kabel longgar atau kerak putih. '
              'Jangan menyetel atau membersihkan terminal di pinggir jalan.',
        ),
        const TroubleStep(
          title: 'Jangan paksa starter berulang',
          detail:
              'Batasi percobaan starter agar aki tidak makin lemah. Cari bengkel '
              'terdekat untuk pemeriksaan.',
        ),
      ],
      recommended: NearbyCategory.workshop,
    ),
    TroubleshootingFlow(
      id: 'flat_tire',
      title: 'Ban bocor',
      subtitle: 'Ban kempis, motor tidak stabil, atau terasa berat',
      description:
          'Ban terasa kosong, motor tidak stabil, atau terlihat kempis.',
      causes: const [
        'Tertancap paku atau benda tajam',
        'Katup (pentil) bocor',
        'Ban tubeless tidak menempel sempurna',
        'Ban dalam bocor atau sobek',
      ],
      safety: const [
        'Jangan menambal ban di bahu jalan yang ramai.',
        'Jangan mengendarai ban kempis dengan kecepatan tinggi.',
        'Jangan mencabut benda tajam yang menancap sebelum sampai di tambal ban.',
      ],
      steps: [
        const TroubleStep(
          title: 'Menepi ke tempat aman',
          detail:
              'Kurangi kecepatan perlahan, nyalakan lampu sein/hazard bila ada, '
              'dan berhenti di tempat aman yang jauh dari lalu lintas.',
        ),
        const TroubleStep(
          title: 'Kenali jenis ban',
          detail:
              'Ban tubeless dapat ditambal khusus tanpa membongkar ban luar. '
              'Ban dalam perlu dibuka untuk ditambal. Jangan memaksa membongkar '
              'ban sendiri di pinggir jalan.',
        ),
        const TroubleStep(
          title: 'Biarkan benda tajam menancap',
          detail:
              'Jika ada paku atau benda tajam menancap, jangan dicabut di '
              'tempat—ban bisa kempis total.',
        ),
        const TroubleStep(
          title: 'Ke tambal ban terdekat',
          detail:
              'Jika terpaksa berkendara sangat pelan ke tambal ban terdekat, '
              'jaga kecepatan rendah, tanpa penumpang, dan hindari lubang.',
        ),
      ],
      recommended: NearbyCategory.tireShop,
    ),
    TroubleshootingFlow(
      id: 'overheating',
      title: 'Mesin overheating',
      subtitle: 'Suhu mesin tinggi, panas berlebih, atau keluar uap',
      description:
          'Indikator suhu tinggi, mesin terasa sangat panas, atau keluar uap.',
      causes: const [
        'Oli mesin kurang',
        'Cairan pendingin (coolant) habis, khusus motor berpendingin cairan',
        'Radiator atau kipas kotor/bermasalah',
        'Mesin dipaksa bekerja di kemacetan panjang',
        'Rem atau kopling nyangkut',
      ],
      safety: const [
        'Jangan membuka tutup radiator saat mesin panas—uap panas bisa menyembur.',
        'Jangan menyentuh mesin atau knalpot yang panas.',
        'Jangan menyiram air ke mesin panas karena bisa meretakkan komponen.',
      ],
      steps: [
        const TroubleStep(
          title: 'Periksa tanda bahaya',
          detail:
              'Pastikan tidak ada asap tebal, api, atau cairan panas yang bocor '
              'deras di sekitar motor.',
          hazardPrompt: 'Ada asap tebal, api, atau cairan panas bocor?',
        ),
        const TroubleStep(
          title: 'Matikan mesin dan menepi',
          detail:
              'Matikan mesin dan berhenti di tempat aman. Biarkan mesin dingin '
              'minimal 30–60 menit sebelum memeriksa apa pun.',
        ),
        const TroubleStep(
          title: 'Jangan buka tutup radiator',
          detail:
              'Tutup radiator hanya boleh dibuka saat mesin benar-benar dingin, '
              'dan sebaiknya oleh teknisi. Tunggu di tempat teduh.',
        ),
        const TroubleStep(
          title: 'Periksa tetesan dari luar',
          detail:
              'Saat mesin sudah dingin, lihat dari luar apakah ada tetesan oli '
              'atau coolant di bawah mesin tanpa menyentuh komponen.',
        ),
      ],
      recommended: NearbyCategory.workshop,
    ),
    TroubleshootingFlow(
      id: 'out_of_fuel',
      title: 'Kehabisan bahan bakar',
      subtitle: 'Mesin tersendat lalu mati, tangki terlihat kosong',
      description:
          'Mesin mati perlahan atau tersendat, dan tangki bahan bakar kosong.',
      causes: const [
        'Tangki bahan bakar kosong',
        'Kran bahan bakar tertutup (jika ada)',
        'Indikator bahan bakar tidak akurat',
      ],
      safety: const [
        'Jangan mengisi bahan bakar saat mesin menyala atau dekat api/rokok.',
        'Jangan memakai botol plastik tipis untuk mengangkut bahan bakar.',
        'Jangan menyalakan korek atau api untuk memeriksa kebocoran.',
      ],
      steps: [
        const TroubleStep(
          title: 'Periksa tanda bahaya',
          detail:
              'Pastikan tidak ada bau bensin kuat atau genangan bahan bakar di '
              'sekitar motor.',
          hazardPrompt: 'Ada bau bensin kuat atau kebocoran bahan bakar?',
        ),
        const TroubleStep(
          title: 'Menepi dengan aman',
          detail:
              'Matikan mesin dan letakkan motor di tempat aman dan datar, jauh '
              'dari lalu lintas.',
        ),
        const TroubleStep(
          title: 'Pastikan benar-benar kehabisan',
          detail:
              'Cek kran bahan bakar jika ada, dan nyalakan kunci kontak. Jangan '
              'menekan starter berulang-ulang.',
        ),
        const TroubleStep(
          title: 'Cari SPBU terdekat',
          detail:
              'Gunakan tombol SPBU terdekat di bawah. Jika SPBU jauh, gunakan '
              'wadah bahan bakar yang sesuai atau minta bantuan.',
        ),
        const TroubleStep(
          title: 'Isi bahan bakar lalu coba nyalakan',
          detail:
              'Setelah terisi, coba starter beberapa kali. Jika tetap tidak '
              'menyala, cari bengkel terdekat.',
        ),
      ],
      recommended: NearbyCategory.fuelStation,
    ),
    TroubleshootingFlow(
      id: 'engine_stops',
      title: 'Mesin tiba-tiba mati',
      subtitle: 'Mesin mati saat berjalan tanpa gejala jelas',
      description:
          'Mesin mati tiba-tiba saat berkendara tanpa penyebab yang jelas.',
      causes: const [
        'Bahan bakar habis atau kran tertutup',
        'Masalah kelistrikan atau sekring',
        'Sensor stand samping (motor matic)',
        'Mesin terlalu panas',
      ],
      safety: const [
        'Nyalakan lampu sein/hazard bila ada dan menepilah menjauh dari lalu lintas.',
        'Jangan menyalakan ulang mesin di tengah jalan.',
        'Jangan menyentuh komponen mesin yang panas.',
      ],
      steps: [
        const TroubleStep(
          title: 'Periksa tanda bahaya',
          detail:
              'Pastikan tidak ada asap, api, atau bau bahan bakar yang kuat.',
          hazardPrompt: 'Ada asap, api, atau bau bahan bakar?',
        ),
        const TroubleStep(
          title: 'Menepi ke tempat aman',
          detail:
              'Kurangi kecepatan dan berhenti di tempat aman yang tidak '
              'mengganggu lalu lintas.',
        ),
        const TroubleStep(
          title: 'Istirahatkan mesin',
          detail:
              'Tunggu 2–3 menit. Jangan langsung menekan starter berulang kali.',
        ),
        const TroubleStep(
          title: 'Cek bahan bakar dan saklar',
          detail:
              'Pastikan tangki berisi, kill switch di RUN, dan stand samping '
              'sudah naik.',
        ),
        const TroubleStep(
          title: 'Coba nyalakan ulang',
          detail:
              'Jika mesin mati lagi dalam jarak dekat, berhenti dan cari bengkel '
              'terdekat. Jangan lanjutkan perjalanan jauh.',
        ),
      ],
      recommended: NearbyCategory.workshop,
    ),
    TroubleshootingFlow(
      id: 'unusual_noise',
      title: 'Suara mesin tidak wajar',
      subtitle: 'Berdecit, bergetar, atau terdengar kasar',
      description:
          'Terdengar suara berdecit, bergetar, atau kasar dari mesin atau CVT.',
      causes: const [
        'Oli mesin kurang atau sudah waktunya ganti',
        'CVT kotor atau aus (motor matic)',
        'Rantai kendor (motor manual)',
        'Bearing atau komponen pelumas bermasalah',
        'Baut atau pengikat kendor',
      ],
      safety: const [
        'Jauhkan tangan dan pakaian dari bagian yang bergerak atau panas.',
        'Jangan membongkar CVT, rantai, atau mesin di pinggir jalan.',
        'Jangan lanjutkan perjalanan jika suara disertai getaran kuat.',
      ],
      steps: [
        const TroubleStep(
          title: 'Menepi dan matikan mesin',
          detail:
              'Berhenti di tempat aman, matikan mesin, dan tunggu komponen '
              'bergerak berhenti.',
        ),
        const TroubleStep(
          title: 'Catat kapan suara muncul',
          detail:
              'Perhatikan apakah suara muncul saat mesin idle, saat akselerasi, '
              'atau saat kecepatan tinggi. Informasi ini membantu teknisi.',
        ),
        const TroubleStep(
          title: 'Cek level oli sesuai manual',
          detail:
              'Lihat level oli melalui kaca atau stik sesuai buku manual saat '
              'mesin dingin. Jangan membuka komponen mesin.',
        ),
        const TroubleStep(
          title: 'Jangan bongkar sendiri',
          detail:
              'Jika suara tidak hilang atau disertai getaran kuat, cari bengkel '
              'terdekat dan berkendara dengan hati-hati.',
        ),
      ],
      recommended: NearbyCategory.workshop,
    ),
    TroubleshootingFlow(
      id: 'other',
      title: 'Masalah lain',
      subtitle: 'Keluhan lain di luar daftar',
      description: 'Keluhan lain yang belum tercantum di panduan ini.',
      causes: const [
        'Kelistrikan, ban, mesin, atau komponen lain',
        'Perlu pemeriksaan langsung oleh teknisi',
      ],
      safety: const [
        'Utamakan keselamatan: menepilah ke tempat aman terlebih dahulu.',
        'Jangan melakukan perbaikan yang berisiko di pinggir jalan.',
        'Jika ada asap, api, atau kebocoran bahan bakar, jauhi motor dan cari bantuan darurat.',
      ],
      steps: [
        const TroubleStep(
          title: 'Periksa tanda bahaya',
          detail:
              'Pastikan tidak ada asap, api, atau kebocoran bahan bakar sebelum '
              'tindakan lain.',
          hazardPrompt: 'Ada asap, api, atau kebocoran bahan bakar?',
        ),
        const TroubleStep(
          title: 'Menepi ke tempat aman',
          detail:
              'Berhenti di lokasi aman yang jauh dari lalu lintas dan bukan di '
              'tikungan atau tanjakan.',
        ),
        const TroubleStep(
          title: 'Catat gejala',
          detail:
              'Tulis atau ingat kapan masalah muncul, suara/aroma yang terasa, '
              'dan apakah lampu indikator menyala.',
        ),
        const TroubleStep(
          title: 'Pilih bantuan',
          detail:
              'Gunakan tombol di bawah untuk mencari bengkel terdekat atau '
              'menghubungi kontak darurat jika situasi tidak aman.',
        ),
      ],
      recommended: NearbyCategory.workshop,
    ),
  ];
}
