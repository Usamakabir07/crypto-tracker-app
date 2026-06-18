import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  static const _boxKey = 'theme_mode';
  final Box _box;

  ThemeCubit(this._box) : super(_readTheme(_box));

  static ThemeMode _readTheme(Box box) {
    final saved = box.get(_boxKey);
    return switch (saved) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  void toggleTheme() {
    final next = state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    _box.put(_boxKey, next == ThemeMode.dark ? 'dark' : 'light');
    emit(next);
  }
}
