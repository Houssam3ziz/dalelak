import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

const String _keyLocale = 'locale_language_code';
const String _keyThemeMode = 'theme_mode'; // 0=system, 1=light, 2=dark

class SettingsState {
  const SettingsState({
    this.locale,
    this.themeMode = ThemeMode.system,
  });

  final Locale? locale;
  final ThemeMode themeMode;
}

class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit(this._prefs)
      : super(const SettingsState()) {
    _load();
  }

  final SharedPreferences _prefs;

  void _load() {
    final code = _prefs.getString(_keyLocale);
    final modeIndex = _prefs.getInt(_keyThemeMode) ?? 0;
    emit(SettingsState(
      locale: code != null ? Locale(code) : null,
      themeMode: ThemeMode.values[modeIndex.clamp(0, 2)],
    ));
  }

  Future<void> setLocale(Locale? locale) async {
    if (locale != null) {
      await _prefs.setString(_keyLocale, locale.languageCode);
    } else {
      await _prefs.remove(_keyLocale);
    }
    emit(state.copyWith(locale: locale));
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    await _prefs.setInt(_keyThemeMode, mode.index);
    emit(state.copyWith(themeMode: mode));
  }

  /// Resolve effective locale: user override or platform.
  Locale resolveLocale() {
    if (state.locale != null) return state.locale!;
    final platformLocale = ui.PlatformDispatcher.instance.locale;
    if (platformLocale.languageCode == 'ar') return const Locale('ar');
    return const Locale('en');
  }
}

extension _SettingsStateX on SettingsState {
  SettingsState copyWith({Locale? locale, ThemeMode? themeMode}) {
    return SettingsState(
      locale: locale ?? this.locale,
      themeMode: themeMode ?? this.themeMode,
    );
  }
}
