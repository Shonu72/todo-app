import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'sanctuary_colors.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: SanctuaryColors.primary,
        primary: SanctuaryColors.primary,
        onPrimary: SanctuaryColors.onPrimary,
        surface: SanctuaryColors.surface,
        onSurface: SanctuaryColors.onSurface,
        surfaceContainerHighest: SanctuaryColors.surfaceContainerHigh,
        onSurfaceVariant: SanctuaryColors.onSurfaceVariant,
        outline: SanctuaryColors.outline,
        outlineVariant: SanctuaryColors.outlineVariant,
        error: SanctuaryColors.error,
        onError: SanctuaryColors.onError,
      ),
      textTheme: TextTheme(
        displayLarge: GoogleFonts.inter(
          fontSize: 56.0, // 3.5rem * 16
          fontWeight: FontWeight.bold,
          color: SanctuaryColors.onSurface,
        ),
        headlineSmall: GoogleFonts.inter(
          fontSize: 24.0, // 1.5rem * 16
          fontWeight: FontWeight.w600,
          letterSpacing: -0.02 * 24.0,
          color: SanctuaryColors.onSurface,
        ),
        bodyMedium: GoogleFonts.inter(
          fontSize: 14.0, // 0.875rem * 16
          height: 1.5,
          color: SanctuaryColors.onSurface,
        ),
        labelSmall: GoogleFonts.inter(
          fontSize: 11.0, // 0.6875rem * 16
          fontWeight: FontWeight.w500,
          letterSpacing: 0.05 * 11.0,
          color: SanctuaryColors.onSurfaceVariant,
        ),
      ),
      cardTheme: CardThemeData(
        color: SanctuaryColors.surfaceContainerLowest,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.0),
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
      ),
    );
  }

  static ThemeData get darkTheme {
    // Basic dark theme for now, focusing on the light theme as per the primary spec
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: const ColorScheme.dark(
        primary: SanctuaryColors.primary,
        surface: Color(0xFF1C1B1B),
        onSurface: Color(0xFFFCF9F8),
      ),
      textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme),
    );
  }
}
