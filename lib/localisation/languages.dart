import 'package:flutter/material.dart';
import 'package:kisan_lite/apis/apis.dart';
import 'package:kisan_lite/helpers/prefs_util.dart';

import '../constants.dart';
import '../helpers/logger.dart';
import '../model/local.dart';

enum Language {
  english,
  marathi,
  hindi,
  kannada,
  gujarati,
  telugu,
  punjabi,
  tamil,
}

final languageSequence = Language.values
    .map((e) => getLanguageNameFromKey(getKeyFromLanguage(e)))
    .toList();

Language getLanguageFromKey(String key) {
  switch (key) {
    case 'en':
      return Language.english;
    case 'mr':
      return Language.marathi;
    case 'hi':
      return Language.hindi;
    case 'kn':
      return Language.kannada;
    case 'gu':
      return Language.gujarati;
    case 'te':
      return Language.telugu;
    case 'pa':
      return Language.punjabi;
    case 'ta':
      return Language.tamil;
    default:
      return Language.english;
  }
}

LanguageName getLanguageNameFromKey(String key) {
  switch (key) {
    case 'en':
      return LanguageName(
          englishName: 'English',
          nativeName: 'English',
          icon:
              'https://kisan-oauth-common.s3.ap-south-1.amazonaws.com/languages/app_icons/english_green.png');
    case 'mr':
      return LanguageName(
          englishName: 'Marathi',
          nativeName: 'मराठी',
          icon:
              'https://kisan-oauth-common.s3.ap-south-1.amazonaws.com/languages/app_icons/marathi_green.png');

    case 'hi':
      return LanguageName(
          englishName: 'Hindi',
          nativeName: 'हिंदी',
          icon:
              'https://kisan-oauth-common.s3.ap-south-1.amazonaws.com/languages/app_icons/hindi_green.png');

    case 'te':
      return LanguageName(
          englishName: 'Telugu',
          nativeName: 'తెలుగు',
          icon:
              'https://kisan-oauth-common.s3.ap-south-1.amazonaws.com/languages/app_icons/telugu_green.png');

    case 'ta':
      return LanguageName(
          englishName: 'Tamil',
          nativeName: 'தமிழ்',
          icon:
              'https://kisan-oauth-common.s3.ap-south-1.amazonaws.com/languages/app_icons/tamil_green.png');

    case 'kn':
      return LanguageName(
          englishName: 'Kannada',
          nativeName: 'ಕನ್ನಡ',
          icon:
              'https://kisan-oauth-common.s3.ap-south-1.amazonaws.com/languages/app_icons/kannada_green.png');

    case 'pa':
      return LanguageName(
          englishName: 'Punjabi',
          nativeName: 'ਪੰਜਾਬੀ',
          icon:
              'https://kisan-oauth-common.s3.ap-south-1.amazonaws.com/languages/app_icons/punjabi_green.png');

    case 'gu':
      return LanguageName(
          englishName: 'Gujarati',
          nativeName: 'ગુજરાતિ',
          icon:
              'https://kisan-oauth-common.s3.ap-south-1.amazonaws.com/languages/app_icons/gujarati_green.png');
    default:
      throw 'Undefined Key $key';
  }
}

String getKeyFromLanguage(Language lang) {
  switch (lang) {
    case Language.english:
      return 'en';
    case Language.marathi:
      return 'mr';
    case Language.hindi:
      return 'hi';
    case Language.punjabi:
      return 'pa';
    case Language.tamil:
      return 'ta';
    case Language.telugu:
      return 'te';
    case Language.kannada:
      return 'kn';
    case Language.gujarati:
      return 'gu';
  }
}

class LanguageProvider extends ChangeNotifier {
  /// Singleton Class
  static final LanguageProvider _singleton = LanguageProvider._internal();

  factory LanguageProvider() {
    return _singleton;
  }

  bool initialized = false;

  LanguageProvider._internal();

  late Language selectedLanguage;

  late List<Local> locales;

  String get selectedLanguageKey {
    return getKeyFromLanguage(selectedLanguage);
  }

  Future<void> setLanguage(Language l) async {
    selectedLanguage = l;
    await PrefsUtil.prefs.setString('lang', getKeyFromLanguage(l));
    initialized = true;
    languageSelected =
        getLanguageNameFromKey(getKeyFromLanguage(l)).englishName;
    notifyListeners();
  }

  Future fetchLanguageKeys() async {
    locales = await ApiService().getLanguageKeys();
    logger.i('Localisation keys fetched');
  }
}


String translate(String key) {
  final lp = LanguageProvider();
  final Local l =
      lp.locales.firstWhere((element) => element.key == key, orElse: () {
    return Local();
  });

  if (l.key == null) {
    return key;
  }

  switch (lp.selectedLanguage) {
    case Language.english:
      return l.en ?? key;
    case Language.marathi:
      return l.mr ?? key;
    case Language.hindi:
      return l.hi ?? key;
    case Language.gujarati:
      return l.gu ?? key;
    case Language.tamil:
      return l.ta ?? key;
    case Language.telugu:
      return l.te ?? key;
    case Language.kannada:
      return l.kn ?? key;
    case Language.punjabi:
      return l.pa ?? key;
  }
}

class LanguageName {
  final String englishName;
  final String nativeName;
  final String icon;

  LanguageName({
    required this.englishName,
    required this.nativeName,
    required this.icon,
  });
}

extension Translate on String {
  String tr() {
    final lp = LanguageProvider();
    final Local l =
        lp.locales.firstWhere((element) => element.key == this, orElse: () {
      return Local();
    });

    if (l.key == null) {
      return this;
    }

    switch (lp.selectedLanguage) {
      case Language.english:
        return (l.en ?? this);
      case Language.marathi:
        return l.mr ?? this;
      case Language.hindi:
        return l.hi ?? this;
      case Language.gujarati:
        return l.gu ?? this;
      case Language.tamil:
        return l.ta ?? this;
      case Language.telugu:
        return l.te ?? this;
      case Language.kannada:
        return l.kn ?? this;
      case Language.punjabi:
        return l.pa ?? this;
    }
  }
}
