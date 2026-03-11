// app_provider.dart
import 'package:flutter/material.dart';
import '../constants/app_constants.dart';

class AppProvider extends ChangeNotifier {
  String _selectedLanguage = 'Hindi';
  bool _onboardingComplete = false;
  ThemeMode _themeMode = ThemeMode.light;

  String get selectedLanguage => _selectedLanguage;
  bool get onboardingComplete => _onboardingComplete;
  ThemeMode get themeMode => _themeMode;

  void setLanguage(String lang) {
    if (AppConstants.languages.contains(lang)) {
      _selectedLanguage = lang;
      notifyListeners();
    }
  }

  void completeOnboarding() {
    _onboardingComplete = true;
    notifyListeners();
  }
}
