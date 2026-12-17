import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pitwall/providers/theme_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Creates a ProviderContainer with the theme provider wired to [prefs],
/// the same way main.dart does it.
ProviderContainer _containerWith(SharedPreferences prefs) {
  final container = ProviderContainer(
    overrides: [themeModeProvider.overrideWith(() => ThemeModeNotifier(prefs))],
  );
  addTearDown(container.dispose);
  return container;
}

void main() {
  test('theme defaults to dark when nothing is saved', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    expect(_containerWith(prefs).read(themeModeProvider), ThemeMode.dark);
  });

  test('switching to light is saved and loaded again', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    await _containerWith(prefs)
        .read(themeModeProvider.notifier)
        .setDarkMode(false);
    expect(prefs.getString(ThemeModeNotifier.storageKey), 'light');

    // A fresh container simulates an app restart.
    expect(_containerWith(prefs).read(themeModeProvider), ThemeMode.light);
  });
}
