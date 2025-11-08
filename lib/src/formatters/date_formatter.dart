class IndonesianDateFormatter {
  static const List _monthNames = [
    'Januari',
    'Februari',
    'Maret',
    'April',
    'Mei',
    'Juni',
    'Juli',
    'Agustus',
    'September',
    'Oktober',
    'November',
    'Desember',
  ];

  static const List _dayNames = [
    'Senin',
    'Selasa',
    'Rabu',
    'Kamis',
    'Jumat',
    'Sabtu',
    'Minggu',
  ];

  static String format(DateTime date, {String format = 'long'}) {
    String day = date.day.toString();
    String month = _monthNames[date.month - 1];
    String year = date.year.toString();
    String dayName = _dayNames[date.weekday - 1];

    switch (format) {
      case 'full':
        return '$dayName, $day $month $year';
      case 'medium':
        return '$day ${month.substring(0, 3)} $year';
      case 'short':
        return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/$year';
      case 'long':
      default:
        return '$day $month $year';
    }
  }

  static DateTime? parse(String dateString) {
    try {
      String cleaned = dateString.split(',').last.trim();
      List parts = cleaned.split(' ');

      if (parts.length != 3) return null;

      int day = int.parse(parts[0]);
      int month = _monthNames.indexOf(parts[1]) + 1;
      int year = int.parse(parts[2]);

      return DateTime(year, month, day);
    } catch (e) {
      return null;
    }
  }
}
