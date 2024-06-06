import 'package:flutter/material.dart';
import 'package:nb_utils/nb_utils.dart';

class AppLanguageProvider extends ChangeNotifier {
  Locale _appLocale = const Locale("mn");

  Locale get appLocal => _appLocale;
  fetchLocale() {
    String languageCode = getStringAsync('language_code');
    if (languageCode == '') {
      _appLocale = const Locale('mn');
      return Null;
    }

    _appLocale = Locale(languageCode);
    notifyListeners();
    return Null;
  }

  void changeLanguage(Locale type) {
    if (_appLocale == type) {
      return;
    }

    if (type == const Locale("mn")) {
      _appLocale = const Locale("mn");
      setValue('language_code', 'mn');
      setValue('countryCode', 'MN');
    } else if (type == const Locale("ko")) {
      _appLocale = const Locale("ko");
      setValue('language_code', 'ko');
      setValue('countryCode', 'KO');
    } else if (type == const Locale("en")) {
      _appLocale = const Locale("en");
      setValue('language_code', 'en');
      setValue('countryCode', 'en');
    } else {
      _appLocale = const Locale("mn");
      setValue('language_code', 'mn');
      setValue('countryCode', 'MN');
    }
    notifyListeners();
  }
}
