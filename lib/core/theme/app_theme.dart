import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import 'sanctuary_colors.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: SanctuaryColors.lightBg,
      colorScheme: const ColorScheme.light(
        primary: SanctuaryColors.primary,
        onPrimary: Colors.white,
        secondary: SanctuaryColors.primaryDark,
        surface: SanctuaryColors.lightSurface,
        onSurface: SanctuaryColors.lightTextPrimary,
        surfaceContainerHighest: SanctuaryColors.lightSurfaceVariant,
        onSurfaceVariant: SanctuaryColors.lightTextSecondary,
        outline: SanctuaryColors.lightBorder,
        error: SanctuaryColors.error,
        onError: Colors.white,
      ),
      textTheme: GoogleFonts.interTextTheme(
        const TextTheme(
          displayLarge: TextStyle(
            color: SanctuaryColors.lightTextPrimary,
            fontWeight: FontWeight.bold,
            letterSpacing: -1.0,
          ),
          headlineLarge: TextStyle(
            color: SanctuaryColors.lightTextPrimary,
            fontWeight: FontWeight.bold,
            letterSpacing: -1.0,
          ),
          headlineSmall: TextStyle(
            color: SanctuaryColors.lightTextPrimary,
            fontWeight: FontWeight.w600,
          ),
          bodyLarge: TextStyle(color: SanctuaryColors.lightTextPrimary),
          bodyMedium: TextStyle(color: SanctuaryColors.lightTextSecondary),
        ),
      ),
      cardTheme: CardThemeData(
        color: SanctuaryColors.lightSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: const BorderSide(
            color: SanctuaryColors.lightBorder,
            width: 0.5,
          ),
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.dark,
          statusBarBrightness: Brightness.light,
        ),

        iconTheme: IconThemeData(color: SanctuaryColors.lightTextPrimary),
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: SanctuaryColors.darkBg,
      colorScheme: const ColorScheme.dark(
        primary: SanctuaryColors.primary,
        onPrimary: Colors.white,
        secondary: SanctuaryColors.primaryDark,
        surface: SanctuaryColors.darkSurface,
        onSurface: SanctuaryColors.darkTextPrimary,
        surfaceContainerHighest: SanctuaryColors.darkSurfaceVariant,
        onSurfaceVariant: SanctuaryColors.darkTextSecondary,
        outline: SanctuaryColors.darkBorder,
        error: SanctuaryColors.error,
        onError: Colors.white,
      ),
      textTheme: GoogleFonts.interTextTheme(
        const TextTheme(
          displayLarge: TextStyle(
            color: SanctuaryColors.darkTextPrimary,
            fontWeight: FontWeight.bold,
            letterSpacing: -1.0,
          ),
          headlineLarge: TextStyle(
            color: SanctuaryColors.darkTextPrimary,
            fontWeight: FontWeight.bold,
            letterSpacing: -1.0,
          ),
          headlineSmall: TextStyle(
            color: SanctuaryColors.darkTextPrimary,
            fontWeight: FontWeight.w600,
          ),
          bodyLarge: TextStyle(color: SanctuaryColors.darkTextPrimary),
          bodyMedium: TextStyle(color: SanctuaryColors.darkTextSecondary),
        ),
      ),
      cardTheme: CardThemeData(
        color: SanctuaryColors.darkSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        iconTheme: IconThemeData(color: SanctuaryColors.darkTextPrimary),
      ),
    );
  }
}
