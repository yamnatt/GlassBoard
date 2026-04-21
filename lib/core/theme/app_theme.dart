// lib/core/theme/app_theme.dart

import 'package:flutter/material.dart';

class AppTheme {
  // Colors from your design
  static const Color background = Color(0xFF0D0D0D);  // near black
  static const Color surface    = Color(0xFF1A1A1A);  // card background
  static const Color primary    = Color(0xFFFFFFFF);  // white text/icons
  static const Color accent     = Color(0xFF4CAF50);  // green for "Accept"
  static const Color danger     = Color(0xFFE53935);  // red for "Reject"
  static const Color muted      = Color(0xFF9E9E9E);  // grey subtitles

  static ThemeData get dark {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: background,
      colorScheme: const ColorScheme.dark(
        background: background,
        surface: surface,
        primary: primary,
      ),
      // That bold font from your screenshot
      fontFamily: 'SpaceGrotesk',
      appBarTheme: const AppBarTheme(
        backgroundColor: background,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: primary,
          fontSize: 22,
          fontWeight: FontWeight.w800,
          letterSpacing: 2,        // that spaced-out "GLASSBOARD" look
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: background,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}