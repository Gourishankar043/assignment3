import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'theme_event.dart';
import 'theme_state.dart';

class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  ThemeBloc()
      : super(
    const ThemeState(
      themeMode: ThemeMode.light,
    ),
  ) {
    on<ToggleTheme>(_toggleTheme);
  }

  void _toggleTheme(
      ToggleTheme event,
      Emitter<ThemeState> emit,
      ) {
    emit(
      state.copyWith(
        themeMode: state.themeMode == ThemeMode.light
            ? ThemeMode.dark
            : ThemeMode.light,
      ),
    );
  }
}