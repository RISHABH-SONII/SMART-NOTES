import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  static bool isLightMode = false;

  ThemeCubit() : super(ThemeMode.dark);

  void toggleTheme() {
    isLightMode = state == ThemeMode.dark;
    emit(isLightMode ? ThemeMode.light : ThemeMode.dark);
  }
}
