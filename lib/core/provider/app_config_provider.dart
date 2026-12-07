import 'package:flutter/material.dart';

class AppConfigProvider extends ChangeNotifier{
  ThemeMode _themeMode=ThemeMode.system;
  ThemeMode get themeMode => _themeMode;
  void changeTheme(ThemeMode mode){
    if(_themeMode==mode)return;
    _themeMode=mode;
    notifyListeners();
  }
  bool get isDarkMode=>_themeMode==ThemeMode.dark;
String _appLanguage = 'ar';
String get appLanguage => _appLanguage;

void changeLanguage(String newLang) {
  if (_appLanguage == newLang) return;
  _appLanguage = newLang;
  notifyListeners();
}
}