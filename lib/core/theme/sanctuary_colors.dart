import 'package:flutter/material.dart';

class SanctuaryColors {
  // Primary & Accents
  static const Color primary = Color(0xFF007AFF);
  static const Color primaryDark = Color(0xFF0058BC);
  static const Color success = Color(0xFF34C759);
  static const Color warning = Color(0xFFFF9500);
  static const Color error = Color(0xFFFF3B30);

  // Light Mode Neutrals
  static const Color lightBg = Color(0xFFFCF9F8);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceVariant = Color(0xFFF2F2F7);
  static const Color lightTextPrimary = Color(0xFF1C1B1B);
  static const Color lightTextSecondary = Color(0xFF8E8E93);
  static const Color lightBorder = Color(0xFFE5E5EA);

  // Dark Mode Neutrals
  static const Color darkBg = Color(0xFF0A0A0A);
  static const Color darkSurface = Color(0xFF1C1B1B);
  static const Color darkSurfaceVariant = Color(0xFF2C2C2E);
  static const Color darkTextPrimary = Color(0xFFF5F5F5);
  static const Color darkTextSecondary = Color(0xFF98989D);
  static const Color darkBorder = Color(0xFF38383A);

  // Semantic mappings (backwards compatibility or helper)
  static const Color onPrimary = Colors.white;
  static const Color onError = Colors.white;

  // Chart & Specific UI Colors
  static const Color priorityHigh = Color(0xFFFFE5E5);
  static const Color priorityHighText = Color(0xFFFF3B30);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, primaryDark],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
