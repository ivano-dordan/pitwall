import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'providers/theme_provider.dart';

Future<void> main() async {
  // Needed before using plugins (SharedPreferences) ahead of runApp.
  WidgetsFlutterBinding.ensureInitialized();

  // Load saved settings before the first frame, so the app starts
  // directly in the saved theme (no flash of the wrong theme).
  final prefs = await SharedPreferences.getInstance();

  runApp(
    ProviderScope(
      overrides: [
        themeModeProvider.overrideWith(() => ThemeModeNotifier(prefs)),
      ],
      child: const PitWallApp(),
    ),
  );
}
