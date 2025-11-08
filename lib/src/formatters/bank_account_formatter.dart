class BankAccountFormatter {
  static String format(String accountNumber, {int groupSize = 4}) {
    String cleaned = accountNumber.replaceAll(RegExp(r'[^0-9]'), '');

    if (cleaned.isEmpty) return accountNumber;

    String formatted = '';
    for (int i = 0; i < cleaned.length; i++) {
      if (i > 0 && i % groupSize == 0) {
        formatted += ' ';
      }
      formatted += cleaned[i];
    }

    return formatted;
  }

  static String parse(String formattedAccount) {
    return formattedAccount.replaceAll(RegExp(r'[^0-9]'), '');
  }
}
