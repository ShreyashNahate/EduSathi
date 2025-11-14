import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  // English translations
  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'appTitle': 'EduSathi - Notes & PYQs',
      'student': 'Student',
      'admin': 'Admin',
      'selectRole': 'Select Your Role',
      'selectLanguage': 'Select Language',
      'marathi': 'Marathi',
      'hindi': 'Hindi',
      'english': 'English',
      'welcome': 'Welcome',
      'notes': 'Notes',
      'pyq': 'Previous Year Questions',
      'favorites': 'Favorites',
      'about': 'About App',
      'home': 'Home',
      'login': 'Login',
      'email': 'Email',
      'password': 'Password',
      'uploadNotes': 'Upload Notes',
      'uploadPYQ': 'Upload PYQ',
      'manageUploads': 'Manage Uploads',
      'title': 'Title',
      'subject': 'Subject',
      'description': 'Description',
      'language': 'Language',
      'submit': 'Submit',
      'noteUploaded': 'Note Uploaded Successfully!',
      'aboutContent':
          'EduSathi helps Maharashtra State Board Class 12 students access Notes & Previous Year Papers in Marathi, Hindi, and English.',
      'physics': 'Physics',
      'chemistry': 'Chemistry',
      'mathematics': 'Mathematics',
      'biology': 'Biology',
      'englishSubject': 'English',
      'computerScience': 'Computer Science',
      'search': 'Search...',
      'logout': 'Logout',
    },
    'mr': {
      'appTitle': 'एडूसाथी - नोट्स आणि मागील वर्षाचे प्रश्न',
      'student': 'विद्यार्थी',
      'admin': 'प्रशासक',
      'selectRole': 'तुमची भूमिका निवडा',
      'selectLanguage': 'भाषा निवडा',
      'marathi': 'मराठी',
      'hindi': 'हिंदी',
      'english': 'इंग्रजी',
      'welcome': 'स्वागत आहे',
      'notes': 'नोट्स',
      'pyq': 'मागील वर्षाचे प्रश्न',
      'favorites': 'आवडते',
      'about': 'अॅप बद्दल',
      'home': 'मुख्यपृष्ठ',
      'login': 'लॉगिन',
      'email': 'ईमेल',
      'password': 'पासवर्ड',
      'uploadNotes': 'नोट्स अपलोड करा',
      'uploadPYQ': 'मागील प्रश्न अपलोड करा',
      'manageUploads': 'अपलोड्स व्यवस्थापित करा',
      'title': 'शीर्षक',
      'subject': 'विषय',
      'description': 'वर्णन',
      'language': 'भाषा',
      'submit': 'सबमिट करा',
      'noteUploaded': 'नोट यशस्वीरित्या अपलोड केला!',
      'aboutContent':
          'एडूसाथी महाराष्ट्र राज्य मंडळ इयत्ता 12 वीच्या विद्यार्थ्यांना मराठी, हिंदी आणि इंग्रजी भाषेत नोट्स आणि मागील वर्षाचे प्रश्नपत्रिका access करण्यास मदत करते.',
      'physics': 'भौतिकशास्त्र',
      'chemistry': 'रसायनशास्त्र',
      'mathematics': 'गणित',
      'biology': 'जीवशास्त्र',
      'englishSubject': 'इंग्रजी',
      'computerScience': 'संगणक विज्ञान',
      'search': 'शोधा...',
      'logout': 'लॉगआउट',
    },
    'hi': {
      'appTitle': 'एडूसाथी - नोट्स और पिछले साल के प्रश्न',
      'student': 'छात्र',
      'admin': 'प्रशासक',
      'selectRole': 'अपनी भूमिका चुनें',
      'selectLanguage': 'भाषा चुनें',
      'marathi': 'मराठी',
      'hindi': 'हिंदी',
      'english': 'अंग्रेज़ी',
      'welcome': 'स्वागत हे',
      'notes': 'नोट्स',
      'pyq': 'पिछले साल के प्रश्न',
      'favorites': 'पसंदीदा',
      'about': 'ऐप के बारे में',
      'home': 'होम',
      'login': 'लॉगिन',
      'email': 'ईमेल',
      'password': 'पासवर्ड',
      'uploadNotes': 'नोट्स अपलोड करें',
      'uploadPYQ': 'पिछले प्रश्न अपलोड करें',
      'manageUploads': 'अपलोड प्रबंधित करें',
      'title': 'शीर्षक',
      'subject': 'विषय',
      'description': 'विवरण',
      'language': 'भाषा',
      'submit': 'सबमिट करें',
      'noteUploaded': 'नोट सफलतापूर्वक अपलोड किया गया!',
      'aboutContent':
          'एडूसाथी महाराष्ट्र राज्य बोर्ड कक्षा 12 के छात्रों को मराठी, हिंदी और अंग्रेजी में नोट्स और पिछले साल के प्रश्नपत्र एक्सेस करने में मदत करता है।',
      'physics': 'भौतिक विज्ञान',
      'chemistry': 'रसायन विज्ञान',
      'mathematics': 'गणित',
      'biology': 'जीवविज्ञान',
      'englishSubject': 'अंग्रेज़ी',
      'computerScience': 'कंप्यूटर विज्ञान',
      'search': 'खोजें...',
      'logout': 'लॉगआउट',
    },
  };

  String? get appTitle => _localizedValues[locale.languageCode]!['appTitle'];
  String? get student => _localizedValues[locale.languageCode]!['student'];
  String? get admin => _localizedValues[locale.languageCode]!['admin'];
  String? get selectRole =>
      _localizedValues[locale.languageCode]!['selectRole'];
  String? get selectLanguage =>
      _localizedValues[locale.languageCode]!['selectLanguage'];
  String? get marathi => _localizedValues[locale.languageCode]!['marathi'];
  String? get hindi => _localizedValues[locale.languageCode]!['hindi'];
  String? get english => _localizedValues[locale.languageCode]!['english'];
  String? get welcome => _localizedValues[locale.languageCode]!['welcome'];
  String? get notes => _localizedValues[locale.languageCode]!['notes'];
  String? get pyq => _localizedValues[locale.languageCode]!['pyq'];
  String? get favorites => _localizedValues[locale.languageCode]!['favorites'];
  String? get about => _localizedValues[locale.languageCode]!['about'];
  String? get home => _localizedValues[locale.languageCode]!['home'];
  String? get login => _localizedValues[locale.languageCode]!['login'];
  String? get email => _localizedValues[locale.languageCode]!['email'];
  String? get password => _localizedValues[locale.languageCode]!['password'];
  String? get uploadNotes =>
      _localizedValues[locale.languageCode]!['uploadNotes'];
  String? get uploadPYQ => _localizedValues[locale.languageCode]!['uploadPYQ'];
  String? get manageUploads =>
      _localizedValues[locale.languageCode]!['manageUploads'];
  String? get title => _localizedValues[locale.languageCode]!['title'];
  String? get subject => _localizedValues[locale.languageCode]!['subject'];
  String? get description =>
      _localizedValues[locale.languageCode]!['description'];
  String? get language => _localizedValues[locale.languageCode]!['language'];
  String? get submit => _localizedValues[locale.languageCode]!['submit'];
  String? get noteUploaded =>
      _localizedValues[locale.languageCode]!['noteUploaded'];
  String? get aboutContent =>
      _localizedValues[locale.languageCode]!['aboutContent'];
  String? get physics => _localizedValues[locale.languageCode]!['physics'];
  String? get chemistry => _localizedValues[locale.languageCode]!['chemistry'];
  String? get mathematics =>
      _localizedValues[locale.languageCode]!['mathematics'];
  String? get biology => _localizedValues[locale.languageCode]!['biology'];
  String? get englishSubject =>
      _localizedValues[locale.languageCode]!['englishSubject'];
  String? get computerScience =>
      _localizedValues[locale.languageCode]!['computerScience'];
  String? get search => _localizedValues[locale.languageCode]!['search'];
  String? get logout => _localizedValues[locale.languageCode]!['logout'];
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      ['en', 'mr', 'hi'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(AppLocalizations(locale));
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
