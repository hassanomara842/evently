import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppPrefs {
  static const String _themeKey = 'theme_mode';
  static const String _langKey = 'language_code';
  static const String _onboardingKey = 'is_onboarding_shown';

  static late SharedPreferences _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static Future<void> setThemeMode(ThemeMode mode) async {
    await _prefs.setString(_themeKey, mode.name);
  }

  static ThemeMode getThemeMode() {
    String? modeName = _prefs.getString(_themeKey);
    if (modeName == ThemeMode.dark.name) {
      return ThemeMode.dark;
    }
    return ThemeMode.light;
  }

  static Future<void> setLanguage(String langCode) async {
    await _prefs.setString(_langKey, langCode);
  }

  static String getLanguage() {
    return _prefs.getString(_langKey) ?? 'en';
  }

  static Future<void> setOnboardingShown(bool value) async {
    await _prefs.setBool(_onboardingKey, value);
  }

  static bool isOnboardingShown() {
    return _prefs.getBool(_onboardingKey) ?? false;
  }
}
