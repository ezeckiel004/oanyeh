import 'package:flutter/material.dart';

import 'oanyeh_colors.dart';
import 'oanyeh_typography.dart';

/// Material 3 themes aligned with OANYEH's visual identity.
abstract final class OanyehTheme {
  static ThemeData get light {
    const colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: OanyehColors.rubis,
      onPrimary: OanyehColors.creme,
      primaryContainer: OanyehColors.bordeaux,
      onPrimaryContainer: OanyehColors.creme,
      secondary: OanyehColors.orDoux,
      onSecondary: OanyehColors.nuit,
      secondaryContainer: OanyehColors.rose,
      onSecondaryContainer: OanyehColors.nuit,
      tertiary: OanyehColors.bordeaux,
      onTertiary: OanyehColors.creme,
      error: OanyehColors.rubis,
      onError: OanyehColors.white,
      surface: OanyehColors.creme,
      onSurface: OanyehColors.nuit,
      surfaceContainerHighest: OanyehColors.rose,
      onSurfaceVariant: OanyehColors.bordeaux,
      outline: OanyehColors.rose,
      outlineVariant: OanyehColors.orDoux,
    );

    final textTheme = OanyehTypography.buildTextTheme(
      primaryColor: OanyehColors.nuit,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: OanyehColors.creme,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: OanyehColors.creme,
        foregroundColor: OanyehColors.nuit,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: textTheme.titleLarge,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: OanyehColors.rubis,
          foregroundColor: OanyehColors.creme,
          minimumSize: const Size.fromHeight(52),
          shape: const StadiumBorder(),
          textStyle: textTheme.labelLarge,
          elevation: 0,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: OanyehColors.bordeaux,
          side: const BorderSide(color: OanyehColors.bordeaux, width: 1.25),
          minimumSize: const Size.fromHeight(52),
          shape: const StadiumBorder(),
          textStyle: textTheme.labelLarge,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: OanyehColors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: OanyehColors.rose),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: OanyehColors.rose),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: OanyehColors.rubis, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: OanyehColors.rubis, width: 1.5),
        ),
      ),
      cardTheme: CardThemeData(
        color: OanyehColors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: OanyehColors.rose),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: OanyehColors.creme,
        selectedColor: OanyehColors.rubis,
        side: const BorderSide(color: OanyehColors.orDoux),
        labelStyle: textTheme.bodyMedium,
        shape: const StadiumBorder(),
      ),
    );
  }

  static ThemeData get dark {
    const colorScheme = ColorScheme(
      brightness: Brightness.dark,
      primary: OanyehColors.creme,
      onPrimary: OanyehColors.nuit,
      primaryContainer: OanyehColors.rubis,
      onPrimaryContainer: OanyehColors.creme,
      secondary: OanyehColors.orDoux,
      onSecondary: OanyehColors.nuit,
      secondaryContainer: OanyehColors.bordeaux,
      onSecondaryContainer: OanyehColors.creme,
      tertiary: OanyehColors.rose,
      onTertiary: OanyehColors.nuit,
      error: OanyehColors.rose,
      onError: OanyehColors.nuit,
      surface: OanyehColors.nuit,
      onSurface: OanyehColors.creme,
      surfaceContainerHighest: OanyehColors.bordeaux,
      onSurfaceVariant: OanyehColors.rose,
      outline: OanyehColors.orDoux,
      outlineVariant: OanyehColors.rose,
    );

    final textTheme = OanyehTypography.buildTextTheme(
      primaryColor: OanyehColors.creme,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: OanyehColors.nuit,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: OanyehColors.creme,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: textTheme.titleLarge,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: OanyehColors.creme,
          foregroundColor: OanyehColors.nuit,
          minimumSize: const Size.fromHeight(52),
          shape: const StadiumBorder(),
          textStyle: textTheme.labelLarge,
          elevation: 0,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: OanyehColors.creme,
          side: const BorderSide(color: OanyehColors.orDoux, width: 1.25),
          minimumSize: const Size.fromHeight(52),
          shape: const StadiumBorder(),
          textStyle: textTheme.labelLarge,
        ),
      ),
      cardTheme: CardThemeData(
        color: OanyehColors.bordeaux,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: OanyehColors.orDoux, width: 0.8),
        ),
      ),
    );
  }
}
