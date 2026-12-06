import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_design_tokens.dart';

abstract final class AppTheme {
  static final ThemeData light = _buildTheme(Brightness.light);
  static final ThemeData dark = _buildTheme(Brightness.dark);

  static ThemeData _buildTheme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final background = isDark ? AppColors.darkBackground : AppColors.warmWhite;
    final surface = isDark ? AppColors.darkSurface : AppColors.white;
    final text = isDark ? AppColors.darkText : AppColors.ink;
    final mutedText = isDark ? AppColors.darkMutedText : AppColors.mutedText;
    final outline = isDark ? AppColors.darkOutline : AppColors.outline;
    final seed = isDark ? AppColors.steelBlue : AppColors.navy;
    final palette =
        ColorScheme.fromSeed(
          seedColor: seed,
          brightness: brightness,
          surface: surface,
        ).copyWith(
          primary: isDark ? AppColors.steelBlue : AppColors.navy,
          onPrimary: isDark ? AppColors.deepNavy : AppColors.white,
          primaryContainer: isDark
              ? AppColors.darkRaisedSurface
              : AppColors.softNeutral,
          onPrimaryContainer: text,
          secondary: isDark ? AppColors.strongSteelBlue : AppColors.steelBlue,
          onSecondary: AppColors.deepNavy,
          tertiary: isDark ? AppColors.darkGold : AppColors.mutedGold,
          onTertiary: AppColors.deepNavy,
          surface: surface,
          onSurface: text,
          outline: outline,
          error: AppColors.error,
        );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: palette,
      scaffoldBackgroundColor: background,
      textTheme: _textTheme(text, mutedText),
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        foregroundColor: text,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: surface,
        surfaceTintColor: Colors.transparent,
        indicatorColor: isDark
            ? AppColors.darkRaisedSurface
            : AppColors.softNeutral,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        color: surface,
        surfaceTintColor: Colors.transparent,
        elevation: AppElevation.card,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.card),
          side: BorderSide(color: outline),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.field),
          borderSide: BorderSide(color: outline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.field),
          borderSide: BorderSide(color: outline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.field),
          borderSide: BorderSide(color: palette.primary, width: 2),
        ),
      ),
    );
  }

  static TextTheme _textTheme(Color text, Color mutedText) {
    final base = Typography.material2021().black.apply(
      bodyColor: text,
      displayColor: text,
      fontFamily: 'Inter',
    );

    TextStyle heading(TextStyle? style) => (style ?? const TextStyle())
        .copyWith(fontFamily: 'Montserrat', color: text);

    return base.copyWith(
      displayLarge: heading(base.displayLarge)
          .copyWith(fontSize: 32, height: 40 / 32),
      headlineLarge: heading(base.headlineLarge)
          .copyWith(fontSize: 26, height: 34 / 26),
      headlineMedium: heading(base.headlineMedium)
          .copyWith(fontSize: 24, height: 32 / 24),
      titleLarge: heading(base.titleLarge)
          .copyWith(fontSize: 20, height: 28 / 20),
      titleMedium: heading(base.titleMedium)
          .copyWith(fontSize: 16, height: 24 / 16),
      bodyLarge: base.bodyLarge?.copyWith(fontSize: 16, height: 24 / 16),
      bodyMedium: base.bodyMedium?.copyWith(fontSize: 14, height: 21 / 14),
      labelLarge: base.labelLarge?.copyWith(fontSize: 14, height: 20 / 14),
      labelMedium: base.labelMedium?.copyWith(fontSize: 12, height: 16 / 12),
      bodySmall: base.bodySmall?.copyWith(
        color: mutedText,
        fontSize: 12,
        height: 18 / 12,
      ),
    );
  }
}
