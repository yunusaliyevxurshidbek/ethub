import 'package:flutter/material.dart';

class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette._({
    required this.greyScale,
    required this.greyScale700,
    required this.dividerLight,
    required this.component,
    required this.greyScale600,
    required this.textLight,
    required this.alert,
    required this.blue,
    required this.border,
    required this.grey500,
    required this.grey400,
    required this.grey300,
    required this.grey200,
    required this.grey100,
    required this.orange,
    required this.darkBlue,
    required this.lowDarkBlue,
    required this.greyShade,
    required this.primaryLight,
    required this.accent,
    required this.success,
    required this.warning,
    required this.gray50,
    required this.gray100,
    required this.gray200,
    required this.gray500,
    required this.gray700,
    required this.gray800,
    required this.onEmphasis,
  });

  factory AppPalette.light() => lightPalette;
  factory AppPalette.dark() => darkPalette;

  static const AppPalette lightPalette = AppPalette._(
    greyScale: Color(0xFF4B5563),
    greyScale700: Color(0xFF374151),
    dividerLight: Color(0xFFE5E7EB),
    component: Color(0xFF9CA3AF),
    greyScale600: Color(0xFF6B7280),
    textLight: Color(0xFF94A3B8),
    alert: Color(0xFFDC2626),
    blue: Color(0xFF3B82F6),
    border: Color(0xFFE2E8F0),
    grey500: Color(0xFF6B7280),
    grey400: Color(0xFF9CA3AF),
    grey300: Color(0xFFD1D5DB),
    grey200: Color(0xFFE5E7EB),
    grey100: Color(0xFFF3F4F6),
    orange: Color(0xFFF59E0B),
    darkBlue: Color(0xFF0F172A),
    lowDarkBlue: Color(0xFF1E3A8A),
    greyShade: Color(0xFFF8FAFC),
    primaryLight: Color(0xFF1A2B6B),
    accent: Color(0xFF2563EB),
    success: Color(0xFF10B981),
    warning: Color(0xFFF59E0B),
    gray50: Color(0xFFF9FAFB),
    gray100: Color(0xFFF3F4F6),
    gray200: Color(0xFFE5E7EB),
    gray500: Color(0xFF6B7280),
    gray700: Color(0xFF374151),
    gray800: Color(0xFF1F2937),
    onEmphasis: Color(0xFFFFFFFF),
  );

  static const AppPalette darkPalette = AppPalette._(
    greyScale: Color(0xFFCBD5F5),
    greyScale700: Color(0xFF94A3B8),
    dividerLight: Color(0xFF1E293B),
    component: Color(0xFF475569),
    greyScale600: Color(0xFF7C8EA6),
    textLight: Color(0xFFE2E8F0),
    alert: Color(0xFFFF6B6B),
    blue: Color(0xFF60A5FA),
    border: Color(0xFF27303F),
    grey500: Color(0xFF64748B),
    grey400: Color(0xFF94A3B8),
    grey300: Color(0xFFCBD5F5),
    grey200: Color(0xFFE2E8F0),
    grey100: Color(0xFFF1F5F9),
    orange: Color(0xFFFFB454),
    darkBlue: Color(0xFF1E3A8A),
    lowDarkBlue: Color(0xFF273FAD),
    greyShade: Color(0xFF111827),
    primaryLight: Color(0xFF4C63D5),
    accent: Color(0xFF60A5FA),
    success: Color(0xFF34D399),
    warning: Color(0xFFFBBF24),
    gray50: Color(0xFF0F172A),
    gray100: Color(0xFF1E293B),
    gray200: Color(0xFF334155),
    gray500: Color(0xFF94A3B8),
    gray700: Color(0xFFE2E8F0),
    gray800: Color(0xFFF8FAFC),
    onEmphasis: Color(0xFFFFFFFF),
  );

  static AppPalette fromBrightness(Brightness brightness) =>
      brightness == Brightness.dark ? darkPalette : lightPalette;

  final Color greyScale;
  final Color greyScale700;
  final Color dividerLight;
  final Color component;
  final Color greyScale600;
  final Color textLight;
  final Color alert;
  final Color blue;
  final Color border;
  final Color grey500;
  final Color grey400;
  final Color grey300;
  final Color grey200;
  final Color grey100;
  final Color orange;
  final Color darkBlue;
  final Color lowDarkBlue;
  final Color greyShade;
  final Color primaryLight;
  final Color accent;
  final Color success;
  final Color warning;
  final Color gray50;
  final Color gray100;
  final Color gray200;
  final Color gray500;
  final Color gray700;
  final Color gray800;
  final Color onEmphasis;

  @override
  AppPalette copyWith({
    Color? greyScale,
    Color? greyScale700,
    Color? dividerLight,
    Color? component,
    Color? greyScale600,
    Color? textLight,
    Color? alert,
    Color? blue,
    Color? border,
    Color? grey500,
    Color? grey400,
    Color? grey300,
    Color? grey200,
    Color? grey100,
    Color? orange,
    Color? darkBlue,
    Color? lowDarkBlue,
    Color? greyShade,
    Color? primaryLight,
    Color? accent,
    Color? success,
    Color? warning,
    Color? gray50,
    Color? gray100,
    Color? gray200,
    Color? gray500,
    Color? gray700,
    Color? gray800,
    Color? onEmphasis,
  }) {
    return AppPalette._(
      greyScale: greyScale ?? this.greyScale,
      greyScale700: greyScale700 ?? this.greyScale700,
      dividerLight: dividerLight ?? this.dividerLight,
      component: component ?? this.component,
      greyScale600: greyScale600 ?? this.greyScale600,
      textLight: textLight ?? this.textLight,
      alert: alert ?? this.alert,
      blue: blue ?? this.blue,
      border: border ?? this.border,
      grey500: grey500 ?? this.grey500,
      grey400: grey400 ?? this.grey400,
      grey300: grey300 ?? this.grey300,
      grey200: grey200 ?? this.grey200,
      grey100: grey100 ?? this.grey100,
      orange: orange ?? this.orange,
      darkBlue: darkBlue ?? this.darkBlue,
      lowDarkBlue: lowDarkBlue ?? this.lowDarkBlue,
      greyShade: greyShade ?? this.greyShade,
      primaryLight: primaryLight ?? this.primaryLight,
      accent: accent ?? this.accent,
      success: success ?? this.success,
      warning: warning ?? this.warning,
      gray50: gray50 ?? this.gray50,
      gray100: gray100 ?? this.gray100,
      gray200: gray200 ?? this.gray200,
      gray500: gray500 ?? this.gray500,
      gray700: gray700 ?? this.gray700,
      gray800: gray800 ?? this.gray800,
      onEmphasis: onEmphasis ?? this.onEmphasis,
    );
  }

  @override
  AppPalette lerp(ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) {
      return this;
    }
    return AppPalette._(
      greyScale: Color.lerp(greyScale, other.greyScale, t) ?? greyScale,
      greyScale700: Color.lerp(greyScale700, other.greyScale700, t) ?? greyScale700,
      dividerLight: Color.lerp(dividerLight, other.dividerLight, t) ?? dividerLight,
      component: Color.lerp(component, other.component, t) ?? component,
      greyScale600: Color.lerp(greyScale600, other.greyScale600, t) ?? greyScale600,
      textLight: Color.lerp(textLight, other.textLight, t) ?? textLight,
      alert: Color.lerp(alert, other.alert, t) ?? alert,
      blue: Color.lerp(blue, other.blue, t) ?? blue,
      border: Color.lerp(border, other.border, t) ?? border,
      grey500: Color.lerp(grey500, other.grey500, t) ?? grey500,
      grey400: Color.lerp(grey400, other.grey400, t) ?? grey400,
      grey300: Color.lerp(grey300, other.grey300, t) ?? grey300,
      grey200: Color.lerp(grey200, other.grey200, t) ?? grey200,
      grey100: Color.lerp(grey100, other.grey100, t) ?? grey100,
      orange: Color.lerp(orange, other.orange, t) ?? orange,
      darkBlue: Color.lerp(darkBlue, other.darkBlue, t) ?? darkBlue,
      lowDarkBlue: Color.lerp(lowDarkBlue, other.lowDarkBlue, t) ?? lowDarkBlue,
      greyShade: Color.lerp(greyShade, other.greyShade, t) ?? greyShade,
      primaryLight: Color.lerp(primaryLight, other.primaryLight, t) ?? primaryLight,
      accent: Color.lerp(accent, other.accent, t) ?? accent,
      success: Color.lerp(success, other.success, t) ?? success,
      warning: Color.lerp(warning, other.warning, t) ?? warning,
      gray50: Color.lerp(gray50, other.gray50, t) ?? gray50,
      gray100: Color.lerp(gray100, other.gray100, t) ?? gray100,
      gray200: Color.lerp(gray200, other.gray200, t) ?? gray200,
      gray500: Color.lerp(gray500, other.gray500, t) ?? gray500,
      gray700: Color.lerp(gray700, other.gray700, t) ?? gray700,
      gray800: Color.lerp(gray800, other.gray800, t) ?? gray800,
      onEmphasis: Color.lerp(onEmphasis, other.onEmphasis, t) ?? onEmphasis,
    );
  }
}

class AppTheme {
  static final ThemeData light = ThemeData(
    useMaterial3: true,
    colorScheme: _lightColorScheme,
    fontFamily: 'Poppins',
    extensions: const <ThemeExtension<dynamic>>[AppPalette.lightPalette],
  );

  static final ThemeData dark = ThemeData(
    useMaterial3: true,
    colorScheme: _darkColorScheme,
    fontFamily: 'Poppins',
    extensions: const <ThemeExtension<dynamic>>[AppPalette.darkPalette],
  );
}

class AppColors {
  const AppColors(this._scheme, this._palette);

  final ColorScheme _scheme;
  final AppPalette _palette;
}

extension ContextExtensions on BuildContext {
  AppColors get colors {
    final theme = Theme.of(this);
    final palette = theme.extension<AppPalette>() ??
        AppPalette.fromBrightness(theme.brightness);
    return AppColors(theme.colorScheme, palette);
  }
}

extension CustomColorScheme on AppColors {
  Brightness get brightness => _scheme.brightness;

  Color get primary => _scheme.primary;
  Color get onPrimary => _scheme.onPrimary;
  Color get primaryContainer => _scheme.primaryContainer;
  Color get onPrimaryContainer => _scheme.onPrimaryContainer;
  Color get secondary => _scheme.secondary;
  Color get onSecondary => _scheme.onSecondary;
  Color get secondaryContainer => _scheme.secondaryContainer;
  Color get onSecondaryContainer => _scheme.onSecondaryContainer;
  Color get tertiary => _scheme.tertiary;
  Color get onTertiary => _scheme.onTertiary;
  Color get tertiaryContainer => _scheme.tertiaryContainer;
  Color get onTertiaryContainer => _scheme.onTertiaryContainer;
  Color get error => _scheme.error;
  Color get onError => _scheme.onError;
  Color get errorContainer => _scheme.errorContainer;
  Color get onErrorContainer => _scheme.onErrorContainer;
  Color get background => _scheme.background;
  Color get onBackground => _scheme.onBackground;
  Color get surface => _scheme.surface;
  Color get onSurface => _scheme.onSurface;
  Color get surfaceVariant => _scheme.surfaceVariant;
  Color get onSurfaceVariant => _scheme.onSurfaceVariant;
  Color get outline => _scheme.outline;
  Color get outlineVariant => _scheme.outlineVariant;
  Color get shadow => _scheme.shadow;
  Color get scrim => _scheme.scrim;
  Color get inverseSurface => _scheme.inverseSurface;
  Color get onInverseSurface => _scheme.onInverseSurface;
  Color get inversePrimary => _scheme.inversePrimary;
  Color get surfaceTint => _scheme.surfaceTint;
  Color get surfaceTintColor => _scheme.surfaceTint;

  Color get greyScale => _palette.greyScale;
  Color get greyScale700 => _palette.greyScale700;
  Color get dividerLight => _palette.dividerLight;
  Color get component => _palette.component;
  Color get greyScale600 => _palette.greyScale600;
  Color get textLight => _palette.textLight;
  Color get alert => _palette.alert;
  Color get blue => _palette.blue;
  Color get border => _palette.border;
  Color get grey500 => _palette.grey500;
  Color get grey400 => _palette.grey400;
  Color get grey300 => _palette.grey300;
  Color get grey200 => _palette.grey200;
  Color get grey100 => _palette.grey100;
  Color get orange => _palette.orange;
  Color get darkBlue => _palette.darkBlue;
  Color get lowDarkBlue => _palette.lowDarkBlue;
  Color get greyShade => _palette.greyShade;
  Color get primaryLight => _palette.primaryLight;
  Color get accent => _palette.accent;
  Color get success => _palette.success;
  Color get warning => _palette.warning;
  Color get gray50 => _palette.gray50;
  Color get gray100 => _palette.gray100;
  Color get gray200 => _palette.gray200;
  Color get gray500 => _palette.gray500;
  Color get gray700 => _palette.gray700;
  Color get gray800 => _palette.gray800;
  Color get onEmphasis => _palette.onEmphasis;
}

final ColorScheme _lightColorScheme = const ColorScheme(
  brightness: Brightness.light,
  primary: Color(0xFF1A2B6B),
  onPrimary: Color(0xFFFFFFFF),
  secondary: Color(0xFF3B82F6),
  onSecondary: Color(0xFFFFFFFF),
  error: Color(0xFFDC2626),
  onError: Color(0xFFFFFFFF),
  background: Color(0xFFFFFFFF),
  onBackground: Color(0xFF1F2937),
  surface: Color(0xFFF8FAFC),
  onSurface: Color(0xFF1F2937),
  surfaceVariant: Color(0xFFE2E8F0),
  onSurfaceVariant: Color(0xFF374151),
  outline: Color(0xFF94A3B8),
  outlineVariant: Color(0xFFD1D5DB),
  shadow: Color(0xFF000000),
  scrim: Color(0xFF0F172A),
  inverseSurface: Color(0xFF1F2937),
  onInverseSurface: Color(0xFFF9FAFB),
  inversePrimary: Color(0xFF9AA8FF),
);

final ColorScheme _darkColorScheme = const ColorScheme(
  brightness: Brightness.dark,
  primary: Color(0xFF4C63D5),
  onPrimary: Color(0xFF0B1120),
  secondary: Color(0xFF60A5FA),
  onSecondary: Color(0xFF08131F),
  error: Color(0xFFFF6B6B),
  onError: Color(0xFF140202),
  background: Color(0xFF0B1120),
  onBackground: Color(0xFFE2E8F0),
  surface: Color(0xFF111827),
  onSurface: Color(0xFFE2E8F0),
  surfaceVariant: Color(0xFF27303F),
  onSurfaceVariant: Color(0xFFCBD5F5),
  outline: Color(0xFF475569),
  outlineVariant: Color(0xFF1F2937),
  shadow: Color(0xFF000000),
  scrim: Color(0xFF020617),
  inverseSurface: Color(0xFFE2E8F0),
  onInverseSurface: Color(0xFF0F172A),
  inversePrimary: Color(0xFF9AA8FF),
);
