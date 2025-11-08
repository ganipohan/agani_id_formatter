class PhoneValidator {
  static final List _validPrefixes = [
    '811', '812', '813', '814', '815', '816', '817', '818', '819', // Telkomsel
    '821', '822', '823', '852', '853', // Telkomsel
    '838', // Axis
    '831', '832', '833', // Axis
    '851', '855', '856', '857', '858', // Indosat
    '895', '896', '897', '898', '899', // Three
    '881', '882', '883', '884', '885', '886', '887', '888', '889', // Smartfren
    '828', '831', '832', '838', // XL
    '877', '878', // XL
  ];

  static bool validate(String phone) {
    String cleaned = phone.replaceAll(RegExp(r'[^0-9]'), '');

    if (cleaned.startsWith('0')) {
      cleaned = '62${cleaned.substring(1)}';
    } else if (!cleaned.startsWith('62')) {
      cleaned = '62$cleaned';
    }

    if (cleaned.length < 12 || cleaned.length > 15) return false;

    String prefix = cleaned.substring(2, 5);
    return _validPrefixes.contains(prefix);
  }

  static String? getErrorMessage(String phone) {
    String cleaned = phone.replaceAll(RegExp(r'[^0-9]'), '');

    if (cleaned.isEmpty) return 'Nomor telepon tidak boleh kosong';

    if (cleaned.startsWith('0')) {
      cleaned = '62${cleaned.substring(1)}';
    } else if (!cleaned.startsWith('62')) {
      cleaned = '62$cleaned';
    }

    if (cleaned.length < 12) return 'Nomor telepon terlalu pendek';
    if (cleaned.length > 15) return 'Nomor telepon terlalu panjang';

    String prefix = cleaned.length >= 5 ? cleaned.substring(2, 5) : '';
    if (!_validPrefixes.contains(prefix)) {
      return 'Prefix operator tidak valid';
    }

    return null;
  }

  static String? getOperator(String phone) {
    String cleaned = phone.replaceAll(RegExp(r'[^0-9]'), '');

    if (cleaned.startsWith('0')) {
      cleaned = cleaned.substring(1);
    } else if (cleaned.startsWith('62')) {
      cleaned = cleaned.substring(2);
    }

    if (cleaned.length < 3) return null;

    String prefix = cleaned.substring(0, 3);

    if ([
      '811',
      '812',
      '813',
      '821',
      '822',
      '823',
      '852',
      '853',
    ].contains(prefix)) {
      return 'Telkomsel';
    } else if ([
      '814',
      '815',
      '816',
      '855',
      '856',
      '857',
      '858',
    ].contains(prefix)) {
      return 'Indosat';
    } else if (['817', '818', '819', '859', '877', '878'].contains(prefix)) {
      return 'XL Axiata';
    } else if (['838', '831', '832', '833'].contains(prefix)) {
      return 'Axis';
    } else if (['895', '896', '897', '898', '899'].contains(prefix)) {
      return 'Three';
    } else if ([
      '881',
      '882',
      '883',
      '884',
      '885',
      '886',
      '887',
      '888',
      '889',
    ].contains(prefix)) {
      return 'Smartfren';
    }

    return null;
  }
}
