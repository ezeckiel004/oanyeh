import 'package:flutter/material.dart';

import 'oanyeh_colors.dart';

/// Typography tokens for OANYEH (Serif headings + clean Sans-Serif UI).
abstract final class OanyehTypography {
  static const String serifFontFamily = 'Cormorant Garamond';
  static const List<String> serifFallbacks = <String>[
    'Playfair Display',
    'Georgia',
    'Times New Roman',
    'serif',
  ];

  static const String sansFontFamily = 'Plus Jakarta Sans';
  static const List<String> sansFallbacks = <String>[
    'Inter',
    'Roboto',
    'sans-serif',
  ];

  static TextStyle serif({
    required double fontSize,
    FontWeight fontWeight = FontWeight.w600,
    double? height,
    double? letterSpacing,
    Color? color,
  }) {
    return TextStyle(
      fontFamily: serifFontFamily,
      fontFamilyFallback: serifFallbacks,
      fontSize: fontSize,
      fontWeight: fontWeight,
      height: height,
      letterSpacing: letterSpacing,
      color: color,
    );
  }

  static TextStyle sans({
    required double fontSize,
    FontWeight fontWeight = FontWeight.w400,
    double? height,
    double? letterSpacing,
    Color? color,
  }) {
    return TextStyle(
      fontFamily: sansFontFamily,
      fontFamilyFallback: sansFallbacks,
      fontSize: fontSize,
      fontWeight: fontWeight,
      height: height,
      letterSpacing: letterSpacing,
      color: color,
    );
  }

  static TextTheme buildTextTheme({Color primaryColor = OanyehColors.nuit}) {
    return TextTheme(
      displayLarge: serif(
        fontSize: 36,
        fontWeight: FontWeight.w600,
        height: 1.15,
        letterSpacing: -0.5,
        color: primaryColor,
      ),
      displayMedium: serif(
        fontSize: 30,
        fontWeight: FontWeight.w600,
        height: 1.2,
        color: primaryColor,
      ),
      headlineLarge: serif(
        fontSize: 26,
        fontWeight: FontWeight.w600,
        height: 1.25,
        color: primaryColor,
      ),
      headlineMedium: serif(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        height: 1.3,
        color: primaryColor,
      ),
      titleLarge: serif(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        height: 1.3,
        color: primaryColor,
      ),
      titleMedium: sans(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        height: 1.35,
        color: primaryColor,
      ),
      titleSmall: sans(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 1.35,
        color: primaryColor,
      ),
      bodyLarge: sans(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 1.5,
        color: primaryColor,
      ),
      bodyMedium: sans(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 1.45,
        color: primaryColor,
      ),
      bodySmall: sans(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        height: 1.4,
        color: primaryColor,
      ),
      labelLarge: sans(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.2,
        color: primaryColor,
      ),
      labelMedium: sans(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        letterSpacing: 1.1,
        color: primaryColor,
      ),
      labelSmall: sans(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.8,
        color: primaryColor,
      ),
    );
  }
}
