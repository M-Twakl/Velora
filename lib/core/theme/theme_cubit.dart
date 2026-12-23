import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'app_theme.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  final ThemeStorage _storage;

  ThemeCubit(this._storage)
    : super(_storage.isDarkMode() ? ThemeMode.dark : ThemeMode.light);

  bool get isDark => state == ThemeMode.dark;

  Future<void> toggleTheme() async {
    final nextDark = !isDark;
    await _storage.setDarkMode(nextDark);
    emit(nextDark ? ThemeMode.dark : ThemeMode.light);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    await _storage.setDarkMode(mode == ThemeMode.dark);
    emit(mode);
  }
}
