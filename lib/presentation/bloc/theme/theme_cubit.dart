import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';

import 'package:ethub/core/utils/my_shared_preferences.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit() : super(_readStoredThemeMode());

  static ThemeMode _readStoredThemeMode() {
    final storedValue = MySharedPreferences.getThemeMode();
    switch (storedValue) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      case 'system':
        return ThemeMode.system;
      default:
        return ThemeMode.system;
    }
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    emit(mode);
    await MySharedPreferences.setThemeMode(_themeModeToStorage(mode));
  }

  Future<void> toggleDarkMode(bool isDarkModeEnabled) async {
    await setThemeMode(isDarkModeEnabled ? ThemeMode.dark : ThemeMode.light);
  }

  static String _themeModeToStorage(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.light:
        return 'light';
      case ThemeMode.dark:
        return 'dark';
      case ThemeMode.system:
        return 'system';
    }
  }
}
