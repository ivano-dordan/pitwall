import 'package:flutter/material.dart';

/// All PitWall colour tokens (see design/HANDOFF.md, section 1).
///
/// This is a [ThemeExtension], so it lives inside [ThemeData] next to the
/// normal [ColorScheme]. Widgets read it with `context.colors.surface2` etc.
/// There is one instance for dark ([PitWallColors.dark]) and one for light
/// ([PitWallColors.light]).
@immutable
class PitWallColors extends ThemeExtension<PitWallColors> {
  const PitWallColors({
    required this.background,
    required this.surface,
    required this.surface2,
    required this.navBar,
    required this.border,
    required this.borderStrong,
    required this.divider,
    required this.textPrimary,
    required this.textMuted,
    required this.textInactive,
    required this.primary,
    required this.accent,
    required this.link,
    required this.gold,
    required this.onPrimary,
  });

  final Color background;
  final Color surface;
  final Color surface2;
  final Color navBar;
  final Color border;
  final Color borderStrong;
  final Color divider;
  final Color textPrimary;
  final Color textMuted;
  final Color textInactive;
  final Color primary;
  final Color accent;
  final Color link;
  final Color gold;
  final Color onPrimary;

  // Medal colours for P2 and P3 are the same in both themes.
  // P1 uses [gold], which is different per theme.
  static const Color silver = Color(0xFFC0C0C8);
  static const Color bronze = Color(0xFFCD7F32);

  /// Dark palette: the design as drawn (default theme).
  static const PitWallColors dark = PitWallColors(
    background: Color(0xFF0B0B0F),
    surface: Color(0xFF16161D),
    surface2: Color(0xFF1F1F28),
    navBar: Color(0xFF111117),
    border: Color(0xFF2A2A35),
    borderStrong: Color(0xFF3A3A47),
    divider: Color(0xFF24242E),
    textPrimary: Color(0xFFF4F4F6),
    textMuted: Color(0xFFA4A4B2),
    textInactive: Color(0xFF9A9AA8),
    primary: Color(0xFFD7102B),
    accent: Color(0xFFFF2E3F),
    link: Color(0xFFFF5A68),
    gold: Color(0xFFF5C542),
    onPrimary: Color(0xFFFFFFFF),
  );

  /// Light palette: derived from the dark one, same structure.
  static const PitWallColors light = PitWallColors(
    background: Color(0xFFF5F5F7),
    surface: Color(0xFFFFFFFF),
    surface2: Color(0xFFECECF1),
    navBar: Color(0xFFFFFFFF),
    border: Color(0xFFDCDCE4),
    borderStrong: Color(0xFFC4C4CF),
    divider: Color(0xFFE4E4EA),
    textPrimary: Color(0xFF14141A),
    textMuted: Color(0xFF5E5E6C),
    textInactive: Color(0xFF7A7A88),
    primary: Color(0xFFD7102B),
    accent: Color(0xFFD7102B),
    link: Color(0xFFC40E26),
    gold: Color(0xFFB8860B),
    onPrimary: Color(0xFFFFFFFF),
  );

  // copyWith and lerp are required by ThemeExtension.
  // lerp lets Flutter animate smoothly between dark and light.
  @override
  PitWallColors copyWith({
    Color? background,
    Color? surface,
    Color? surface2,
    Color? navBar,
    Color? border,
    Color? borderStrong,
    Color? divider,
    Color? textPrimary,
    Color? textMuted,
    Color? textInactive,
    Color? primary,
    Color? accent,
    Color? link,
    Color? gold,
    Color? onPrimary,
  }) {
    return PitWallColors(
      background: background ?? this.background,
      surface: surface ?? this.surface,
      surface2: surface2 ?? this.surface2,
      navBar: navBar ?? this.navBar,
      border: border ?? this.border,
      borderStrong: borderStrong ?? this.borderStrong,
      divider: divider ?? this.divider,
      textPrimary: textPrimary ?? this.textPrimary,
      textMuted: textMuted ?? this.textMuted,
      textInactive: textInactive ?? this.textInactive,
      primary: primary ?? this.primary,
      accent: accent ?? this.accent,
      link: link ?? this.link,
      gold: gold ?? this.gold,
      onPrimary: onPrimary ?? this.onPrimary,
    );
  }

  @override
  PitWallColors lerp(PitWallColors? other, double t) {
    if (other == null) return this;
    return PitWallColors(
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surface2: Color.lerp(surface2, other.surface2, t)!,
      navBar: Color.lerp(navBar, other.navBar, t)!,
      border: Color.lerp(border, other.border, t)!,
      borderStrong: Color.lerp(borderStrong, other.borderStrong, t)!,
      divider: Color.lerp(divider, other.divider, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      textInactive: Color.lerp(textInactive, other.textInactive, t)!,
      primary: Color.lerp(primary, other.primary, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      link: Color.lerp(link, other.link, t)!,
      gold: Color.lerp(gold, other.gold, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
    );
  }
}

/// Shortcut so widgets can write `context.colors.border`
/// instead of `Theme.of(context).extension<PitWallColors>()!.border`.
extension PitWallColorsContext on BuildContext {
  PitWallColors get colors => Theme.of(this).extension<PitWallColors>()!;
}
