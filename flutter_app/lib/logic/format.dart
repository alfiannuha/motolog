class Format {
  static const _months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun',
    'Jul', 'Agu', 'Sep', 'Okt', 'Nov', 'Des',
  ];

  static String rupiah(num value) {
    final digits = value.round().toString();
    return 'Rp${_group(digits)}';
  }

  static String km(num value) {
    final isInt = value == value.roundToDouble();
    final text = isInt
        ? value.round().toString()
        : value.toStringAsFixed(1).replaceAll('.', ',');
    return '${_groupIntOrDecimal(text)} km';
  }

  static String number(num value, {int decimals = 0}) {
    return value
        .toStringAsFixed(decimals)
        .replaceAll('.', ',')
        .replaceAllMapped(
          RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
          (match) => '${match[1]}.',
        );
  }

  static String date(String? iso) {
    if (iso == null || iso.length < 10) return '-';
    final parsed = DateTime.tryParse(iso.substring(0, 10));
    if (parsed == null) return '-';
    return '${parsed.day} ${_months[parsed.month - 1]} ${parsed.year}';
  }

  static String dateTime(String? iso) {
    if (iso == null) return '-';
    final parsed = DateTime.tryParse(iso)?.toLocal();
    if (parsed == null) return '-';
    final hour = parsed.hour.toString().padLeft(2, '0');
    final minute = parsed.minute.toString().padLeft(2, '0');
    return '${date(iso)} $hour:$minute';
  }

  static const _days = [
    'Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat', 'Sabtu', 'Minggu',
  ];
  static const _monthsLong = [
    'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni',
    'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember',
  ];

  static String fullDate(DateTime date) =>
      '${_days[date.weekday - 1]}, ${date.day} ${_monthsLong[date.month - 1]} ${date.year}';

  static String today() {
    final now = DateTime.now();
    return '${now.year.toString().padLeft(4, '0')}-'
        '${now.month.toString().padLeft(2, '0')}-'
        '${now.day.toString().padLeft(2, '0')}';
  }

  static String _group(String digits) {
    final negative = digits.startsWith('-');
    final raw = negative ? digits.substring(1) : digits;
    final grouped = raw.replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
      (match) => '${match[1]}.',
    );
    return negative ? '-$grouped' : grouped;
  }

  static String _groupIntOrDecimal(String text) {
    final parts = text.split(',');
    return parts.length == 2
        ? '${_group(parts[0])},${parts[1]}'
        : _group(text);
  }
}
