import 'package:flutter_test/flutter_test.dart';
import 'package:app2_unit_converter/logic.dart';

void main() {
  group('convert', () {
    test('100 C is 212 F', () {
      expect(convert('Temperature', '°C', '°F', 100), closeTo(212, 0.001));
    });

    test('0 C is 273.15 K', () {
      expect(convert('Temperature', '°C', 'K', 0), closeTo(273.15, 0.001));
    });

    test('1 m is 100 cm', () {
      expect(convert('Length', 'm', 'cm', 1), closeTo(100, 0.001));
    });

    test('1 kg is about 2.2046 lb', () {
      expect(convert('Weight', 'kg', 'lb', 1), closeTo(2.2046, 0.001));
    });
  });

  group('calculateGpa', () {
    test('mixed grades give 4.2', () {
      final courses = [
        const Course('CSC307', 3, 'A'),
        const Course('MTH201', 2, 'C'),
      ];
      expect(calculateGpa(courses), closeTo(4.2, 0.001));
    });

    test('empty list gives 0', () {
      expect(calculateGpa([]), 0);
    });
  });
}