class CountryOption {
  const CountryOption({
    required this.code,
    required this.nameFr,
    required this.flag,
  });

  final String code;
  final String nameFr;
  final String flag;

  String get displayLabel => '$flag  $nameFr';

  static CountryOption? findByCode(String code) {
    final normalized = code.trim().toUpperCase();
    for (final country in kCountriesFr) {
      if (country.code == normalized) {
        return country;
      }
    }
    return null;
  }
}

class CitySuggestion {
  const CitySuggestion({
    required this.name,
    required this.countryCode,
    this.region,
    this.latitude,
    this.longitude,
  });

  final String name;
  final String countryCode;
  final String? region;
  final double? latitude;
  final double? longitude;
}

const List<CountryOption> kCountriesFr = <CountryOption>[
  CountryOption(code: 'FR', nameFr: 'France', flag: '🇫🇷'),
  CountryOption(code: 'BE', nameFr: 'Belgique', flag: '🇧🇪'),
  CountryOption(code: 'CH', nameFr: 'Suisse', flag: '🇨🇭'),
  CountryOption(code: 'CA', nameFr: 'Canada', flag: '🇨🇦'),
  CountryOption(code: 'LU', nameFr: 'Luxembourg', flag: '🇱🇺'),
  CountryOption(code: 'MC', nameFr: 'Monaco', flag: '🇲🇨'),
  CountryOption(code: 'CI', nameFr: "Côte d'Ivoire", flag: '🇨🇮'),
  CountryOption(code: 'SN', nameFr: 'Sénégal', flag: '🇸🇳'),
  CountryOption(code: 'CM', nameFr: 'Cameroun', flag: '🇨🇲'),
  CountryOption(code: 'MA', nameFr: 'Maroc', flag: '🇲🇦'),
  CountryOption(code: 'TN', nameFr: 'Tunisie', flag: '🇹🇳'),
  CountryOption(code: 'DZ', nameFr: 'Algérie', flag: '🇩🇿'),
  CountryOption(code: 'CD', nameFr: 'RD Congo', flag: '🇨🇩'),
  CountryOption(code: 'CG', nameFr: 'Congo', flag: '🇨🇬'),
  CountryOption(code: 'BJ', nameFr: 'Bénin', flag: '🇧🇯'),
  CountryOption(code: 'TG', nameFr: 'Togo', flag: '🇹🇬'),
  CountryOption(code: 'BF', nameFr: 'Burkina Faso', flag: '🇧🇫'),
  CountryOption(code: 'ML', nameFr: 'Mali', flag: '🇲🇱'),
  CountryOption(code: 'NE', nameFr: 'Niger', flag: '🇳🇪'),
  CountryOption(code: 'GA', nameFr: 'Gabon', flag: '🇬🇦'),
  CountryOption(code: 'GN', nameFr: 'Guinée', flag: '🇬🇳'),
  CountryOption(code: 'MG', nameFr: 'Madagascar', flag: '🇲🇬'),
  CountryOption(code: 'MU', nameFr: 'Maurice', flag: '🇲🇺'),
  CountryOption(code: 'HT', nameFr: 'Haïti', flag: '🇭🇹'),
  CountryOption(code: 'DE', nameFr: 'Allemagne', flag: '🇩🇪'),
  CountryOption(code: 'ES', nameFr: 'Espagne', flag: '🇪🇸'),
  CountryOption(code: 'IT', nameFr: 'Italie', flag: '🇮🇹'),
  CountryOption(code: 'PT', nameFr: 'Portugal', flag: '🇵🇹'),
  CountryOption(code: 'GB', nameFr: 'Royaume-Uni', flag: '🇬🇧'),
  CountryOption(code: 'NL', nameFr: 'Pays-Bas', flag: '🇳🇱'),
  CountryOption(code: 'US', nameFr: 'États-Unis', flag: '🇺🇸'),
  CountryOption(code: 'BR', nameFr: 'Brésil', flag: '🇧🇷'),
  CountryOption(code: 'AE', nameFr: 'Émirats arabes unis', flag: '🇦🇪'),
  CountryOption(code: 'AU', nameFr: 'Australie', flag: '🇦🇺'),
  CountryOption(code: 'JP', nameFr: 'Japon', flag: '🇯🇵'),
  CountryOption(code: 'AF', nameFr: 'Afghanistan', flag: '🇦🇫'),
  CountryOption(code: 'ZA', nameFr: 'Afrique du Sud', flag: '🇿🇦'),
  CountryOption(code: 'AL', nameFr: 'Albanie', flag: '🇦🇱'),
  CountryOption(code: 'AO', nameFr: 'Angola', flag: '🇦🇴'),
  CountryOption(code: 'SA', nameFr: 'Arabie saoudite', flag: '🇸🇦'),
  CountryOption(code: 'AR', nameFr: 'Argentine', flag: '🇦🇷'),
  CountryOption(code: 'AM', nameFr: 'Arménie', flag: '🇦🇲'),
  CountryOption(code: 'AT', nameFr: 'Autriche', flag: '🇦🇹'),
  CountryOption(code: 'BG', nameFr: 'Bulgarie', flag: '🇧🇬'),
  CountryOption(code: 'BI', nameFr: 'Burundi', flag: '🇧🇮'),
  CountryOption(code: 'CV', nameFr: 'Cap-Vert', flag: '🇨🇻'),
  CountryOption(code: 'CL', nameFr: 'Chili', flag: '🇨🇱'),
  CountryOption(code: 'CN', nameFr: 'Chine', flag: '🇨🇳'),
  CountryOption(code: 'CO', nameFr: 'Colombie', flag: '🇨🇴'),
  CountryOption(code: 'KM', nameFr: 'Comores', flag: '🇰🇲'),
  CountryOption(code: 'KR', nameFr: 'Corée du Sud', flag: '🇰🇷'),
  CountryOption(code: 'CR', nameFr: 'Costa Rica', flag: '🇨🇷'),
  CountryOption(code: 'HR', nameFr: 'Croatie', flag: '🇭🇷'),
  CountryOption(code: 'DK', nameFr: 'Danemark', flag: '🇩🇰'),
  CountryOption(code: 'DJ', nameFr: 'Djibouti', flag: '🇩🇯'),
  CountryOption(code: 'EG', nameFr: 'Égypte', flag: '🇪🇬'),
  CountryOption(code: 'EC', nameFr: 'Équateur', flag: '🇪🇨'),
  CountryOption(code: 'ET', nameFr: 'Éthiopie', flag: '🇪🇹'),
  CountryOption(code: 'FI', nameFr: 'Finlande', flag: '🇫🇮'),
  CountryOption(code: 'GE', nameFr: 'Géorgie', flag: '🇬🇪'),
  CountryOption(code: 'GH', nameFr: 'Ghana', flag: '🇬🇭'),
  CountryOption(code: 'GR', nameFr: 'Grèce', flag: '🇬🇷'),
  CountryOption(code: 'GQ', nameFr: 'Guinée équatoriale', flag: '🇬🇶'),
  CountryOption(code: 'HU', nameFr: 'Hongrie', flag: '🇭🇺'),
  CountryOption(code: 'IN', nameFr: 'Inde', flag: '🇮🇳'),
  CountryOption(code: 'ID', nameFr: 'Indonésie', flag: '🇮🇩'),
  CountryOption(code: 'IE', nameFr: 'Irlande', flag: '🇮🇪'),
  CountryOption(code: 'IS', nameFr: 'Islande', flag: '🇮🇸'),
  CountryOption(code: 'IL', nameFr: 'Israël', flag: '🇮🇱'),
  CountryOption(code: 'KE', nameFr: 'Kenya', flag: '🇰🇪'),
  CountryOption(code: 'LB', nameFr: 'Liban', flag: '🇱🇧'),
  CountryOption(code: 'MR', nameFr: 'Mauritanie', flag: '🇲🇷'),
  CountryOption(code: 'MX', nameFr: 'Mexique', flag: '🇲🇽'),
  CountryOption(code: 'NG', nameFr: 'Nigeria', flag: '🇳🇬'),
  CountryOption(code: 'NO', nameFr: 'Norvège', flag: '🇳🇴'),
  CountryOption(code: 'NZ', nameFr: 'Nouvelle-Zélande', flag: '🇳🇿'),
  CountryOption(code: 'UG', nameFr: 'Ouganda', flag: '🇺🇬'),
  CountryOption(code: 'PK', nameFr: 'Pakistan', flag: '🇵🇰'),
  CountryOption(code: 'PE', nameFr: 'Pérou', flag: '🇵🇪'),
  CountryOption(code: 'PH', nameFr: 'Philippines', flag: '🇵🇭'),
  CountryOption(code: 'PL', nameFr: 'Pologne', flag: '🇵🇱'),
  CountryOption(code: 'QA', nameFr: 'Qatar', flag: '🇶🇦'),
  CountryOption(code: 'CF', nameFr: 'République centrafricaine', flag: '🇨🇫'),
  CountryOption(code: 'DO', nameFr: 'République dominicaine', flag: '🇩🇴'),
  CountryOption(code: 'CZ', nameFr: 'République tchèque', flag: '🇨🇿'),
  CountryOption(code: 'RO', nameFr: 'Roumanie', flag: '🇷🇴'),
  CountryOption(code: 'RW', nameFr: 'Rwanda', flag: '🇷🇼'),
  CountryOption(code: 'SE', nameFr: 'Suède', flag: '🇸🇪'),
  CountryOption(code: 'TZ', nameFr: 'Tanzanie', flag: '🇹🇿'),
  CountryOption(code: 'TD', nameFr: 'Tchad', flag: '🇹🇩'),
  CountryOption(code: 'TH', nameFr: 'Thaïlande', flag: '🇹🇭'),
  CountryOption(code: 'TR', nameFr: 'Turquie', flag: '🇹🇷'),
  CountryOption(code: 'UA', nameFr: 'Ukraine', flag: '🇺🇦'),
  CountryOption(code: 'VN', nameFr: 'Vietnam', flag: '🇻🇳'),
];
