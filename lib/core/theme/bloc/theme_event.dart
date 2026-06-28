import 'package:flutter/material.dart';

abstract class ThemeEvent {
  const ThemeEvent();
}

class LoadThemeEvent extends ThemeEvent {
  const LoadThemeEvent();
}

class ToggleThemeEvent extends ThemeEvent {
  final ThemeMode themeMode;

  const ToggleThemeEvent(this.themeMode);
}