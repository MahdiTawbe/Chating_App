// ignore_for_file: public_member_api_docs, sort_constructors_first
class CountryModel {
  String name;
  String code;
  String flag;
  CountryModel({required this.name, required this.code, required this.flag});
}

List<CountryModel> countries = [
  CountryModel(name: 'Lebanon', code: '+961', flag: '🇱🇧'),
  CountryModel(name: 'Pakistn', code: '+92', flag: '🇵🇰'),
  CountryModel(name: 'United States', code: '+1', flag: '🇺🇸'),
  CountryModel(name: 'South Africa', code: '+27', flag: '🇿🇦'),
  CountryModel(name: 'Afghanistan', code: '+93', flag: '🇦🇫'),
  CountryModel(name: 'Italy', code: '+39', flag: '🇮🇹'),
  CountryModel(name: 'United Kingdom', code: '+44', flag: '🇬🇧'),
];
