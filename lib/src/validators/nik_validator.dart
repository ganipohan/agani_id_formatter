class NIKValidator {
  static bool validate(String nik) {
    String cleaned = nik.replaceAll(RegExp(r'[^0-9]'), '');

    if (cleaned.length != 16) return false;

    try {
      int day = int.parse(cleaned.substring(6, 8));
      int month = int.parse(cleaned.substring(8, 10));

      if (day > 40) day -= 40;

      if (day < 1 || day > 31) return false;
      if (month < 1 || month > 12) return false;

      return true;
    } catch (e) {
      return false;
    }
  }

  static String? getErrorMessage(String nik) {
    String cleaned = nik.replaceAll(RegExp(r'[^0-9]'), '');

    if (cleaned.isEmpty) return 'NIK tidak boleh kosong';
    if (cleaned.length != 16) return 'NIK harus 16 digit';

    try {
      int day = int.parse(cleaned.substring(6, 8));
      int month = int.parse(cleaned.substring(8, 10));

      if (day > 40) day -= 40;

      if (day < 1 || day > 31) return 'Tanggal lahir tidak valid';
      if (month < 1 || month > 12) return 'Bulan lahir tidak valid';

      return null; // Valid
    } catch (e) {
      return 'Format NIK tidak valid';
    }
  }
}
