import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';

abstract class ThemeLocalDataSource {
  Future<void> saveTheme(ThemeMode themeMode);
  Future<ThemeMode> getTheme();
}

class ThemeLocalDataSourceImpl implements ThemeLocalDataSource {
  static const String _themeKey = 'theme_mode';

  final GetStorage storage;

  ThemeLocalDataSourceImpl(this.storage);

  @override
  Future<void> saveTheme(ThemeMode themeMode) async {
    await storage.write(
      _themeKey,
      themeMode == ThemeMode.dark,
    );
  }

  @override
  Future<ThemeMode> getTheme() async {
    final bool? isDark = storage.read<bool>(_themeKey);

    if (isDark == null) {
      return ThemeMode.light;
    }

    return isDark ? ThemeMode.dark : ThemeMode.light;
  }
}