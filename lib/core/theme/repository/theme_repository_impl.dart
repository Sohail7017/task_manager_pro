import 'package:flutter/material.dart';

import '../data/theme_local_data_source.dart';
import 'theme_repository.dart';

class ThemeRepositoryImpl implements ThemeRepository {
  final ThemeLocalDataSource localDataSource;

  ThemeRepositoryImpl({
    required this.localDataSource,
  });

  @override
  Future<ThemeMode> getTheme() {
    return localDataSource.getTheme();
  }

  @override
  Future<void> saveTheme(ThemeMode themeMode) {
    return localDataSource.saveTheme(themeMode);
  }
}