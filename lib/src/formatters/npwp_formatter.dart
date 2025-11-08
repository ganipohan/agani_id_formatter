class NPWPFormatter {
  static String format(String npwp) {
    String cleaned = npwp.replaceAll(RegExp(r'[^0-9]'), '');

    if (cleaned.length != 15) {
      return npwp;
    }

    return '${cleaned.substring(0, 2)}.${cleaned.substring(2, 5)}.${cleaned.substring(5, 8)}.${cleaned.substring(8, 9)}-${cleaned.substring(9, 12)}.${cleaned.substring(12)}';
  }

  static String parse(String formattedNPWP) {
    return formattedNPWP.replaceAll(RegExp(r'[^0-9]'), '');
  }
}
