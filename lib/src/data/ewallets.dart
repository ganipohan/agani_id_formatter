class IndonesiaEWallets {
  static const List<Map> ewallets = [
    {
      'name': 'OVO',
      'code': 'OVO',
      'type': 'phone',
      'prefix': ['08'],
      'description': 'OVO - Phone number based',
    },
    {
      'name': 'DANA',
      'code': 'DANA',
      'type': 'phone',
      'prefix': ['08'],
      'description': 'DANA - Phone number based',
    },
    {
      'name': 'ShopeePay',
      'code': 'SHOPEEPAY',
      'type': 'phone',
      'prefix': ['08'],
      'description': 'ShopeePay - Phone number based',
    },
    {
      'name': 'GoPay',
      'code': 'GOPAY',
      'type': 'phone',
      'prefix': ['08'],
      'description': 'GoPay - Phone number based',
    },
    {
      'name': 'LinkAja',
      'code': 'LINKAJA',
      'type': 'phone',
      'prefix': ['08'],
      'description': 'LinkAja - Phone number based',
    },
    {
      'name': 'i.saku',
      'code': 'ISAKU',
      'type': 'card',
      'prefix': [],
      'description': 'i.saku by Indomaret',
    },
  ];

  static Map? getEWalletByCode(String code) {
    try {
      return ewallets.firstWhere(
        (e) => e['code'].toString().toLowerCase() == code.toLowerCase(),
      );
    } catch (e) {
      return null;
    }
  }

  static Map? getEWalletByName(String name) {
    try {
      return ewallets.firstWhere(
        (e) => e['name'].toString().toLowerCase() == name.toLowerCase(),
      );
    } catch (e) {
      return null;
    }
  }

  static List getAllEWalletNames() {
    return ewallets.map((e) => e['name'].toString()).toList();
  }

  static bool validateEWalletNumber(String ewalletCode, String number) {
    Map? ewallet = getEWalletByCode(ewalletCode);

    if (ewallet == null) return false;

    String type = ewallet['type'];

    if (type == 'phone') {
      String cleaned = number.replaceAll(RegExp(r'[^0-9]'), '');
      return cleaned.startsWith('08') &&
          cleaned.length >= 10 &&
          cleaned.length <= 13;
    } else if (type == 'card') {
      String cleaned = number.replaceAll(RegExp(r'[^0-9]'), '');
      return cleaned.length >= 10;
    }

    return false;
  }
}
