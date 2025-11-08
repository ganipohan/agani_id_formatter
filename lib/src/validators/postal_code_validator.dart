class PostalCodeValidator {
  static bool validate(String postalCode) {
    String cleaned = postalCode.replaceAll(RegExp(r'[^0-9]'), '');
    return cleaned.length == 5;
  }

  static String? getErrorMessage(String postalCode) {
    String cleaned = postalCode.replaceAll(RegExp(r'[^0-9]'), '');

    if (cleaned.isEmpty) return 'Kode pos tidak boleh kosong';
    if (cleaned.length != 5) return 'Kode pos harus 5 digit';

    return null;
  }
}
