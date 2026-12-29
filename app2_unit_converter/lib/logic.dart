class UnitCategory {
  final String name;
  final List<String> units;
  const UnitCategory(this.name, this.units);
}

const categories = [
  UnitCategory('Temperature', ['°C', '°F', 'K']),
  UnitCategory('Length', ['m', 'cm', 'ft']),
  UnitCategory('Weight', ['kg', 'g', 'lb']),
];

const _lengthToMetres = {'m': 1.0, 'cm': 0.01, 'ft': 0.3048};
const _weightToKg = {'kg': 1.0, 'g': 0.001, 'lb': 0.45359237};

double convert(String category, String from, String to, double value) {
  if (from == to) return value;
  switch (category) {
    case 'Temperature':
      return _convertTemperature(from, to, value);
    case 'Length':
      return value * _lengthToMetres[from]! / _lengthToMetres[to]!;
    case 'Weight':
      return value * _weightToKg[from]! / _weightToKg[to]!;
    default:
      throw ArgumentError('Unknown category: $category');
  }
}

double _convertTemperature(String from, String to, double value) {
  double celsius;
  switch (from) {
    case '°F':
      celsius = (value - 32) * 5 / 9;
      break;
    case 'K':
      celsius = value - 273.15;
      break;
    default:
      celsius = value;
  }
  switch (to) {
    case '°F':
      return celsius * 9 / 5 + 32;
    case 'K':
      return celsius + 273.15;
    default:
      return celsius;
  }
}