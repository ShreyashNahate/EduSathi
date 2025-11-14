class Subject {
  final String id;
  final String name;
  final String nameMr;
  final String nameHi;
  final String icon;

  Subject({
    required this.id,
    required this.name,
    required this.nameMr,
    required this.nameHi,
    required this.icon,
  });

  String getLocalizedName(String languageCode) {
    switch (languageCode) {
      case 'mr':
        return nameMr;
      case 'hi':
        return nameHi;
      default:
        return name;
    }
  }
}
