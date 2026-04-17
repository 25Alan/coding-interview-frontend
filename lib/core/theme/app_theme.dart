import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'converter_ui_colors.dart';
import 'palette_colors.dart';

abstract final class AppTheme {
  static ThemeData get light {
    const scheme = ColorScheme(
      brightness: Brightness.light,
      primary: LagoonPalette.aquamarine,
      onPrimary: Color(0xFF002A24),
      primaryContainer: Color(0xFFBDF8EE),
      onPrimaryContainer: Color(0xFF003D34),
      secondary: LagoonPalette.electricAqua,
      onSecondary: Color(0xFF003844),
      secondaryContainer: Color(0xFFB4F0FF),
      onSecondaryContainer: Color(0xFF004E5F),
      tertiary: LagoonPalette.dimGrey,
      onTertiary: Color(0xFFFFFFFF),
      error: Color(0xFFBA1A1A),
      onError: Color(0xFFFFFFFF),
      surface: LagoonPalette.lightCyan,
      onSurface: Color(0xFF121416),
      onSurfaceVariant: LagoonPalette.dimGrey,
      outline: Color(0xFF7A7A7E),
      outlineVariant: Color(0xFFB8D4E0),
      shadow: Color(0xFF000000),
      scrim: Color(0xFF000000),
      inverseSurface: Color(0xFF2E3135),
      onInverseSurface: LagoonPalette.lightCyan,
      inversePrimary: LagoonPalette.aquamarine,
      surfaceTint: LagoonPalette.aquamarine,
      surfaceContainerHighest: Color(0xFFC4E8F5),
    );

    return _baseTheme(scheme, ConverterUiColors.light);
  }

  static ThemeData get dark {
    const scheme = ColorScheme(
      brightness: Brightness.dark,
      primary: MidnightPalette.navyElectric,
      onPrimary: LagoonPalette.lightCyan,
      primaryContainer: MidnightPalette.deepTwilight,
      onPrimaryContainer: Color(0xFFE2E0FF),
      secondary: MidnightPalette.navy,
      onSecondary: Color(0xFFEFF6FF),
      secondaryContainer: MidnightPalette.prussianBlue,
      onSecondaryContainer: Color(0xFFC5D4FF),
      tertiary: MidnightPalette.deepTwilight,
      onTertiary: Color(0xFFFFFFFF),
      error: Color(0xFFFFB4AB),
      onError: Color(0xFF690005),
      surface: MidnightPalette.black,
      onSurface: Color(0xFFE8E6F2),
      onSurfaceVariant: Color(0xFFB5B3C4),
      outline: Color(0xFF6F6D8A),
      outlineVariant: MidnightPalette.prussianBlue,
      shadow: Color(0xFF000000),
      scrim: Color(0xFF000000),
      inverseSurface: LagoonPalette.lightCyan,
      onInverseSurface: MidnightPalette.black,
      inversePrimary: MidnightPalette.navyElectric,
      surfaceTint: MidnightPalette.navyElectric,
      surfaceContainerHighest: Color(0xFF101428),
    );

    return _baseTheme(scheme, ConverterUiColors.dark);
  }

  static ThemeData _baseTheme(ColorScheme scheme, ConverterUiColors ext) {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: scheme.surface,
      extensions: [ext],
      appBarTheme: AppBarTheme(
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: scheme.onSurface,
        systemOverlayStyle: scheme.brightness == Brightness.dark
            ? SystemUiOverlayStyle.light
            : SystemUiOverlayStyle.dark,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: scheme.surface,
        surfaceTintColor: Colors.transparent,
      ),
    );

    return base.copyWith(
      textTheme: base.textTheme.apply(
        bodyColor: scheme.onSurface,
        displayColor: scheme.onSurface,
      ),
    );
  }
}
