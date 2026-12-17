import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Builds the light and dark [ThemeData] from the colour tokens.
///
/// Both themes are made by the same [_build] method, so they always have the
/// same structure and only the colours differ.
class AppTheme {
  AppTheme._(); // not meant to be instantiated

  static ThemeData get dark => _build(PitWallColors.dark, Brightness.dark);
  static ThemeData get light => _build(PitWallColors.light, Brightness.light);

  static ThemeData _build(PitWallColors c, Brightness brightness) {
    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: c.primary,
      onPrimary: c.onPrimary,
      secondary: c.accent,
      onSecondary: c.onPrimary,
      error: c.primary,
      onError: c.onPrimary,
      surface: c.surface,
      onSurface: c.textPrimary,
      onSurfaceVariant: c.textMuted,
      outline: c.border,
      outlineVariant: c.divider,
    );

    // Inter for body text, Titillium Web for headings and big numbers.
    final base = ThemeData(brightness: brightness).textTheme;
    final textTheme = GoogleFonts.interTextTheme(base)
        .copyWith(
          displayLarge: GoogleFonts.titilliumWeb(
            textStyle: base.displayLarge,
            fontWeight: FontWeight.w900,
            fontStyle: FontStyle.italic,
          ),
          headlineLarge: GoogleFonts.titilliumWeb(
            textStyle: base.headlineLarge,
            fontWeight: FontWeight.w900,
            fontStyle: FontStyle.italic,
          ),
          headlineMedium: GoogleFonts.titilliumWeb(
            textStyle: base.headlineMedium,
            fontWeight: FontWeight.w900,
            fontStyle: FontStyle.italic,
          ),
          titleLarge: GoogleFonts.titilliumWeb(
            textStyle: base.titleLarge,
            fontWeight: FontWeight.w700,
          ),
        )
        .apply(bodyColor: c.textPrimary, displayColor: c.textPrimary);

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: c.background,
      dividerColor: c.divider,
      textTheme: textTheme,
      extensions: [c], // makes context.colors work
      // Bottom navigation: no pill indicator (we draw a red bar on top
      // ourselves in PitWallNavBar), active = textPrimary, inactive = textInactive.
      navigationBarTheme: NavigationBarThemeData(
        height: 76,
        backgroundColor: c.navBar,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        indicatorColor: Colors.transparent,
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            size: 22,
            color: states.contains(WidgetState.selected)
                ? c.textPrimary
                : c.textInactive,
          ),
        ),
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => GoogleFonts.inter(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: states.contains(WidgetState.selected)
                ? c.textPrimary
                : c.textInactive,
          ),
        ),
      ),
      // Used later by the "Dark mode" switch on the Profile screen.
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? c.onPrimary
              : c.textInactive,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (states) =>
              states.contains(WidgetState.selected) ? c.primary : c.surface2,
        ),
        trackOutlineColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? c.primary
              : c.borderStrong,
        ),
      ),
    );
  }
}
