import 'dart:math';

class RupiahFormatter {
  static String format(
    num amount, {
    String symbol = 'Rp',
    int decimal = 0,
    String separator = '.',
    String decimalSeparator = ',',
  }) {
    String sign = amount < 0 ? '-' : '';
    amount = amount.abs();

    String integerPart = amount.floor().toString();
    String formattedInteger = '';

    for (int i = 0; i < integerPart.length; i++) {
      if (i > 0 && (integerPart.length - i) % 3 == 0) {
        formattedInteger += separator;
      }
      formattedInteger += integerPart[i];
    }

    String result = '$sign$symbol$formattedInteger';

    if (decimal > 0) {
      num decimalPart = amount - amount.floor();
      String decimalStr = (decimalPart * pow(10, decimal)).round().toString();
      decimalStr = decimalStr.padLeft(decimal, '0');
      result += '$decimalSeparator$decimalStr';
    }

    return result;
  }

  static double parse(String rupiah) {
    String cleaned = rupiah
        .replaceAll('Rp', '')
        .replaceAll(' ', '')
        .replaceAll('.', '')
        .replaceAll(',', '.');

    return double.tryParse(cleaned) ?? 0.0;
  }
}
