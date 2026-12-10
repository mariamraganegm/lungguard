import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class AppConfigProvider extends ChangeNotifier {
  String _appLanguage = 'ar';
  String get appLanguage => _appLanguage;

  void changeLanguage(BuildContext context, String newLang) {
    if (_appLanguage == newLang) return;
    _appLanguage = newLang;
    context.setLocale(Locale(newLang));
    notifyListeners();
  }
}
