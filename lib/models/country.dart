class Country {
  final String name;
  final String capital;
  final String region;
  final String subregion;
  final int population;
  final double area;
  final String flag;
  final String code;
  final List<String> languages;
  final List<String> timezones;
  final Map<String, dynamic> currencies;

  const Country({
    required this.name,
    required this.capital,
    required this.region,
    required this.subregion,
    required this.population,
    required this.area,
    required this.flag,
    required this.code,
    required this.languages,
    required this.timezones,
    required this.currencies,
  });

  factory Country.fromJson(Map<String, dynamic> json) {
    return Country(
      name: json['name']['common'] ?? 'Inconnu',
      capital: (json['capital'] as List?)?.first ?? 'Inconnue',
      region: json['region'] ?? 'Inconnue',
      subregion: json['subregion'] ?? 'Inconnue',
      population: json['population'] ?? 0,
      area: (json['area'] ?? 0).toDouble(),
      flag: json['flags']['png'] ?? '',
      code: json['cca2'] ?? '',
      languages: (json['languages'] as Map<String, dynamic>?)?.values.cast<String>().toList() ?? [],
      timezones: (json['timezones'] as List?)?.cast<String>() ?? [],
      currencies: (json['currencies'] as Map<String, dynamic>?) ?? {},
    );
  }
}