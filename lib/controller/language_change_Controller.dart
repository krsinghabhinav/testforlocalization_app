import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageChangeController extends ChangeNotifier {
  Locale? _appLocale;
  Locale? get appLocale => _appLocale;

  void changeLanguage(Locale type) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    _appLocale = type;

    if (type == Locale("en")) {
      await prefs.setString("language_code", "en");
    } else {
      await prefs.setString("language_code", "hi");
    }
    notifyListeners();
  }
}
    