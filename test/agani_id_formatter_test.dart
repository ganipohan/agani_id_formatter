import 'package:flutter_test/flutter_test.dart';
import 'package:agani_id_formatter/agani_id_formatter.dart';

void main() {
  group('RupiahFormatter', () {
    test('format basic amount', () {
      expect(RupiahFormatter.format(1000000), 'Rp1.000.000');
    });

    test('format with decimal', () {
      expect(RupiahFormatter.format(1500.50, decimal: 2), 'Rp1.500,50');
    });

    test('format negative amount', () {
      expect(RupiahFormatter.format(-500000), '-Rp500.000');
    });

    test('parse rupiah string', () {
      expect(RupiahFormatter.parse('Rp1.000.000'), 1000000.0);
      expect(RupiahFormatter.parse('Rp1.500,50'), 1500.5);
    });
  });

  group('NIKFormatter', () {
    test('format NIK', () {
      expect(NIKFormatter.format('3201234567890123'), '320123.456789.0123');
    });

    test('parse NIK', () {
      expect(NIKFormatter.parse('320123.456789.0123'), '3201234567890123');
    });

    test('extract NIK information', () {
      var info = NIKFormatter.extract('3201230101900001');
      expect(info['provinceCode'], '32');
      expect(info['gender'], 'Laki-laki');
    });

    test('extract NIK information for female', () {
      var info = NIKFormatter.extract('3201234501900001');
      expect(info['gender'], 'Perempuan');
    });
  });

  group('NIKValidator', () {
    test('validate valid NIK', () {
      expect(NIKValidator.validate('3201230101900001'), true);
    });

    test('validate invalid NIK length', () {
      expect(NIKValidator.validate('123'), false);
    });
  });

  group('NPWPFormatter', () {
    test('format NPWP', () {
      expect(NPWPFormatter.format('123456789012345'), '12.345.678.9-012.345');
    });

    test('parse NPWP', () {
      expect(NPWPFormatter.parse('12.345.678.9-012.345'), '123456789012345');
    });
  });

  group('PhoneFormatter', () {
    test('format phone local', () {
      expect(PhoneFormatter.format('081234567890'), '0812-3456-7890');
    });

    test('format phone international', () {
      expect(
        PhoneFormatter.format('081234567890', format: 'international'),
        '+62 812-3456-7890',
      );
    });

    test('parse phone', () {
      expect(PhoneFormatter.parse('0812-3456-7890'), '6281234567890');
    });
  });

  group('PhoneValidator', () {
    test('validate valid phone', () {
      expect(PhoneValidator.validate('081234567890'), true);
    });

    test('detect operator', () {
      expect(PhoneValidator.getOperator('081234567890'), 'Telkomsel');
      expect(PhoneValidator.getOperator('085612345678'), 'Indosat');
    });
  });

  group('IndonesianDateFormatter', () {
    test('format date long', () {
      var date = DateTime(2024, 1, 1);
      expect(IndonesianDateFormatter.format(date), '1 Januari 2024');
    });

    test('format date full', () {
      var date = DateTime(2024, 1, 1);
      expect(
        IndonesianDateFormatter.format(date, format: 'full'),
        'Senin, 1 Januari 2024',
      );
    });

    test('parse date string', () {
      var date = IndonesianDateFormatter.parse('1 Januari 2024');
      expect(date, DateTime(2024, 1, 1));
    });
  });

  group('IndonesiaProvinces', () {
    test('get province name', () {
      expect(IndonesiaProvinces.getProvinceName('32'), 'Jawa Barat');
    });

    test('get province code', () {
      expect(IndonesiaProvinces.getProvinceCode('Jawa Barat'), '32');
    });
  });

  group('IndonesiaBanks', () {
    test('get bank name', () {
      expect(IndonesiaBanks.getBankName('014'), 'Bank BCA');
    });

    test('search banks', () {
      var results = IndonesiaBanks.searchBanks('BCA');
      expect(results.isNotEmpty, true);
      expect(results[0]['name'], contains('BCA'));
    });
  });

  group('IndonesiaEWallets', () {
    test('get ewallet by code', () {
      var ovo = IndonesiaEWallets.getEWalletByCode('OVO');
      expect(ovo?['name'], 'OVO');
    });

    test('validate ewallet number', () {
      expect(
        IndonesiaEWallets.validateEWalletNumber('OVO', '081234567890'),
        true,
      );
    });
  });
}
