import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../storage/app_storage.dart';

final themeProvider = StateNotifierProvider<ThemeNotifier, ThemeMode>(
      (ref) => ThemeNotifier(),
);

class ThemeNotifier extends StateNotifier<ThemeMode> {
  ThemeNotifier() : super(ThemeMode.system) {
    _loadTheme();
  }

  void _loadTheme() {
    final savedTheme = AppStorage.getTheme();
    if (savedTheme == 'light') state = ThemeMode.light;
    if (savedTheme == 'dark') state = ThemeMode.dark;
    if (savedTheme == 'system') state = ThemeMode.system;
  }

  void setLight() {
    AppStorage.setTheme('light');
    state = ThemeMode.light;
  }

  void setDark() {
    AppStorage.setTheme('dark');
    state = ThemeMode.dark;
  }

  void setSystem() {
    AppStorage.setTheme('system');
    state = ThemeMode.system;
  }
}
