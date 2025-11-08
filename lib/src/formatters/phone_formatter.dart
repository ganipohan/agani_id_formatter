class PhoneFormatter {
  static String format(String phone, {String format = 'local'}) {
    String cleaned = phone.replaceAll(RegExp(r'[^0-9]'), '');

    if (cleaned.startsWith('0')) {
      cleaned = '62${cleaned.substring(1)}';
    } else if (!cleaned.startsWith('62')) {
      cleaned = '62$cleaned';
    }

    if (cleaned.length < 11 || cleaned.length > 15) {
      return phone;
    }

    String formatted = '';
    String number = cleaned.substring(2);

    if (number.length >= 3) {
      formatted = number.substring(0, 3);
      if (number.length > 3) {
        formatted +=
            '-${number.substring(3, number.length > 7 ? 7 : number.length)}';
      }
      if (number.length > 7) {
        formatted += '-${number.substring(7)}';
      }
    }

    switch (format) {
      case 'international':
        return '+62 $formatted';
      case 'clean':
        return '62$number';
      case 'local':
      default:
        return '0$formatted';
    }
  }

  static String parse(String phone) {
    String cleaned = phone.replaceAll(RegExp(r'[^0-9]'), '');

    if (cleaned.startsWith('0')) {
      return '62${cleaned.substring(1)}';
    } else if (!cleaned.startsWith('62')) {
      return '62$cleaned';
    }

    return cleaned;
  }
}
