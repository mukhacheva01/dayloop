import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppTheme {
  static ThemeData light() {
    const baseTextColor = AppColors.forest;
    final textTheme = _buildTextTheme(
      baseTextColor: baseTextColor,
      mutedTextColor: AppColors.forest.withValues(alpha: 0.76),
    );

    final colorScheme = const ColorScheme.light(
      primary: AppColors.forest,
      onPrimary: AppColors.surface,
      secondary: AppColors.mauve,
      onSecondary: AppColors.forest,
      surface: AppColors.surface,
      onSurface: AppColors.forest,
      error: AppColors.danger,
      onError: AppColors.surface,
    ).copyWith(
      surfaceContainerHighest: AppColors.surfaceMuted,
      surfaceContainer: AppColors.mist,
      outline: AppColors.steel,
    );

    return _buildTheme(
      textTheme: textTheme,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.background,
      cardColor: AppColors.surface,
      shadowColor: AppColors.forest.withValues(alpha: 0.08),
    );
  }

  static ThemeData dark() {
    const baseTextColor = AppColors.darkText;
    final textTheme = _buildTextTheme(
      baseTextColor: baseTextColor,
      mutedTextColor: AppColors.darkTextMuted,
    );

    final colorScheme = const ColorScheme.dark(
      primary: AppColors.darkPrimary,
      onPrimary: AppColors.darkBackground,
      secondary: AppColors.darkSecondary,
      onSecondary: AppColors.darkBackground,
      surface: AppColors.darkSurface,
      onSurface: AppColors.darkText,
      error: AppColors.danger,
      onError: AppColors.darkBackground,
    ).copyWith(
      surfaceContainerHighest: AppColors.darkSurfaceMuted,
      surfaceContainer: const Color(0xFF282B33),
      outline: const Color(0xFF4A505C),
    );

    return _buildTheme(
      textTheme: textTheme,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.darkBackground,
      cardColor: AppColors.darkSurface,
      shadowColor: Colors.black.withValues(alpha: 0.22),
    );
  }

  static ThemeData _buildTheme({
    required TextTheme textTheme,
    required ColorScheme colorScheme,
    required Color scaffoldBackgroundColor,
    required Color cardColor,
    required Color shadowColor,
  }) {
    return ThemeData(
      useMaterial3: true,
      brightness: colorScheme.brightness,
      scaffoldBackgroundColor: scaffoldBackgroundColor,
      canvasColor: scaffoldBackgroundColor,
      cardColor: cardColor,
      colorScheme: colorScheme,
      textTheme: textTheme,
      shadowColor: shadowColor,
      dialogTheme: DialogThemeData(
        backgroundColor: cardColor,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: cardColor,
        modalBackgroundColor: cardColor,
        surfaceTintColor: Colors.transparent,
      ),
      appBarTheme: AppBarTheme(
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: colorScheme.onSurface,
      ),
      cardTheme: CardThemeData(
        color: cardColor,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(28),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: colorScheme.surfaceContainerHighest,
        selectedColor: colorScheme.secondary,
        labelStyle: textTheme.bodyMedium!,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
          textStyle: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.surfaceContainerHighest,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: colorScheme.outline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: colorScheme.outline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: colorScheme.primary, width: 1.5),
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: cardColor,
        selectedItemColor: colorScheme.onSurface,
        unselectedItemColor: colorScheme.onSurface.withValues(alpha: 0.46),
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
    );
  }

  static TextTheme _buildTextTheme({
    required Color baseTextColor,
    required Color mutedTextColor,
  }) {
    return ThemeData.light().textTheme.copyWith(
      displayLarge: TextStyle(
        fontSize: 44,
        fontWeight: FontWeight.w700,
        color: baseTextColor,
        height: 0.92,
        letterSpacing: -0.8,
        fontFamily: 'Georgia',
      ),
      displayMedium: TextStyle(
        fontSize: 34,
        fontWeight: FontWeight.w700,
        color: baseTextColor,
        height: 0.94,
        letterSpacing: -0.6,
        fontFamily: 'Georgia',
      ),
      headlineMedium: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w700,
        color: baseTextColor,
        letterSpacing: -0.3,
      ),
      titleLarge: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: baseTextColor,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: baseTextColor,
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: baseTextColor,
        height: 1.35,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: mutedTextColor,
        height: 1.4,
      ),
    );
  }
}
