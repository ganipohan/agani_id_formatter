class NPWPValidator {
  static bool validate(String npwp) {
    String cleaned = npwp.replaceAll(RegExp(r'[^0-9]'), '');
    return cleaned.length == 15;
  }

  static String? getErrorMessage(String npwp) {
    String cleaned = npwp.replaceAll(RegExp(r'[^0-9]'), '');

    if (cleaned.isEmpty) return 'NPWP tidak boleh kosong';
    if (cleaned.length != 15) return 'NPWP harus 15 digit';

    return null;
  }
}
