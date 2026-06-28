import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../repository/theme_repository.dart';
import 'theme_event.dart';
import 'theme_state.dart';

class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  final ThemeRepository repository;

  ThemeBloc({
    required this.repository,
  }) : super(const ThemeState(themeMode: ThemeMode.light)) {
    on<LoadThemeEvent>(_onLoadTheme);

    on<ToggleThemeEvent>(_onToggleTheme);
  }

  Future<void> _onLoadTheme(
      LoadThemeEvent event,
      Emitter<ThemeState> emit,
      ) async {
    final theme = await repository.getTheme();

    emit(state.copyWith(themeMode: theme,),);
  }

  Future<void> _onToggleTheme(ToggleThemeEvent event, Emitter<ThemeState> emit,) async {
    await repository.saveTheme(event.themeMode);

    emit(state.copyWith(themeMode: event.themeMode,),
    );
  }
}