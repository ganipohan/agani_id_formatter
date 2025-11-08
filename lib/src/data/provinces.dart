class IndonesiaProvinces {
  static const List<Map> provinces = [
    {'code': '11', 'name': 'Aceh'},
    {'code': '12', 'name': 'Sumatera Utara'},
    {'code': '13', 'name': 'Sumatera Barat'},
    {'code': '14', 'name': 'Riau'},
    {'code': '15', 'name': 'Jambi'},
    {'code': '16', 'name': 'Sumatera Selatan'},
    {'code': '17', 'name': 'Bengkulu'},
    {'code': '18', 'name': 'Lampung'},
    {'code': '19', 'name': 'Kepulauan Bangka Belitung'},
    {'code': '21', 'name': 'Kepulauan Riau'},
    {'code': '31', 'name': 'DKI Jakarta'},
    {'code': '32', 'name': 'Jawa Barat'},
    {'code': '33', 'name': 'Jawa Tengah'},
    {'code': '34', 'name': 'DI Yogyakarta'},
    {'code': '35', 'name': 'Jawa Timur'},
    {'code': '36', 'name': 'Banten'},
    {'code': '51', 'name': 'Bali'},
    {'code': '52', 'name': 'Nusa Tenggara Barat'},
    {'code': '53', 'name': 'Nusa Tenggara Timur'},
    {'code': '61', 'name': 'Kalimantan Barat'},
    {'code': '62', 'name': 'Kalimantan Tengah'},
    {'code': '63', 'name': 'Kalimantan Selatan'},
    {'code': '64', 'name': 'Kalimantan Timur'},
    {'code': '65', 'name': 'Kalimantan Utara'},
    {'code': '71', 'name': 'Sulawesi Utara'},
    {'code': '72', 'name': 'Sulawesi Tengah'},
    {'code': '73', 'name': 'Sulawesi Selatan'},
    {'code': '74', 'name': 'Sulawesi Tenggara'},
    {'code': '75', 'name': 'Gorontalo'},
    {'code': '76', 'name': 'Sulawesi Barat'},
    {'code': '81', 'name': 'Maluku'},
    {'code': '82', 'name': 'Maluku Utara'},
    {'code': '91', 'name': 'Papua Barat'},
    {'code': '94', 'name': 'Papua'},
  ];

  static String? getProvinceName(String code) {
    try {
      return provinces.firstWhere((p) => p['code'] == code)['name'];
    } catch (e) {
      return null;
    }
  }

  static String? getProvinceCode(String name) {
    try {
      return provinces.firstWhere(
        (p) => p['name']!.toLowerCase() == name.toLowerCase(),
      )['code'];
    } catch (e) {
      return null;
    }
  }

  static List getAllProvinceNames() {
    return provinces.map((p) => p['name']!).toList();
  }
}
