class NIKFormatter {
  static String format(String nik) {
    String cleaned = nik.replaceAll(RegExp(r'[^0-9]'), '');

    if (cleaned.length != 16) {
      return nik;
    }

    return '${cleaned.substring(0, 6)}.${cleaned.substring(6, 12)}.${cleaned.substring(12)}';
  }

  static String parse(String formattedNIK) {
    return formattedNIK.replaceAll(RegExp(r'[^0-9]'), '');
  }

  static Map extract(String nik) {
    String cleaned = parse(nik);

    if (cleaned.length != 16) {
      return {};
    }

    String provinceCode = cleaned.substring(0, 2);
    String regencyCode = cleaned.substring(2, 4);
    String districtCode = cleaned.substring(4, 6);

    int day = int.parse(cleaned.substring(6, 8));
    int month = int.parse(cleaned.substring(8, 10));
    int year = int.parse(cleaned.substring(10, 12));

    String gender = day > 40 ? 'Perempuan' : 'Laki-laki';
    if (day > 40) day -= 40;

    year = year <= 25 ? 2000 + year : 1900 + year;

    String serialNumber = cleaned.substring(12, 16);

    return {
      'provinceCode': provinceCode,
      'regencyCode': regencyCode,
      'districtCode': districtCode,
      'birthDate':
          '$year-${month.toString().padLeft(2, '0')}-${day.toString().padLeft(2, '0')}',
      'gender': gender,
      'serialNumber': serialNumber,
    };
  }
}
