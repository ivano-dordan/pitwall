import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Holds the current [ThemeMode] (dark or light) and saves it to
/// SharedPreferences, so the choice survives an app restart.
class ThemeModeNotifier extends Notifier<ThemeMode> {
  ThemeModeNotifier(this._prefs);

  final SharedPreferences _prefs;

  static const String storageKey = 'theme_mode';

  /// Called once when the provider is first used: returns the start value.
  /// Dark is the default when nothing has been saved yet.
  @override
  ThemeMode build() {
    final saved = _prefs.getString(storageKey);
    return saved == 'light' ? ThemeMode.light : ThemeMode.dark;
  }

  /// Switches the theme and saves the choice.
  Future<void> setDarkMode(bool isDark) async {
    state = isDark ? ThemeMode.dark : ThemeMode.light; // rebuilds listeners
    await _prefs.setString(storageKey, isDark ? 'dark' : 'light');
  }
}

/// The only provider in v1.
///
/// SharedPreferences has to be loaded asynchronously, so main.dart loads it
/// first and then overrides this provider with a notifier that already has
/// the prefs. Using it without that override is a programming error.
final themeModeProvider = NotifierProvider<ThemeModeNotifier, ThemeMode>(
  () => throw UnimplementedError('Override themeModeProvider in main.dart'),
);
