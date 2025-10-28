import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@Singleton()
class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit(this._localStorage) : super(ThemeMode.system);

  final LocalStorage _localStorage;
  late ThemeMode currentMode;

  Future<void> getThemeMode() async {
    final mode = await _localStorage.get(StorageKeys.themeMode);

    if (mode == AppConstants.light) {
      currentMode = ThemeMode.light;
    } else if (mode == AppConstants.dark) {
      currentMode = ThemeMode.dark;
    } else {
      currentMode = ThemeMode.light;
    }
    emit(currentMode);
  }

  Future<void> saveThemeMode(ThemeMode mode) async {
    await _localStorage.save(StorageKeys.themeMode, mode.name);
    currentMode = mode;
    emit(currentMode);
    emit(mode);
  }
}
