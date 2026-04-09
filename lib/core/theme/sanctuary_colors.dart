import 'package:flutter/material.dart';

class SanctuaryColors {
  // Primary Palette
  static const Color primary = Color(0xFF0058BC);
  static const Color primaryContainer = Color(0xFF0070EB);
  static const Color onPrimary = Color(0xFFFFFFFF);

  // Secondary & Success Palette
  static const Color secondary = Color(0xFF006B5B);
  static const Color success = Color(0xFF1B6A32);

  // Surfaces (The "Digital Sanctuary" Hierarchy)
  static const Color surface = Color(0xFFFCF9F8);
  static const Color surfaceContainerLow = Color(0xFFF6F3F2);
  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color surfaceContainerHigh = Color(0xFFEBE7E7);
  static const Color surfaceContainerHighest = Color(0xFFE5E2E1);
  static const Color surfaceDim = Color(0xFFDCD9D9);

  // Neutral Colors
  static const Color onSurface = Color(0xFF1C1B1B);
  static const Color onSurfaceVariant = Color(0xFF414755);
  static const Color outline = Color(0xFF717786);
  static const Color outlineVariant = Color(0xFFC1C6D7);

  // Status Colors
  static const Color error = Color(0xFFBA1A1A);
  static const Color onError = Color(0xFFFFFFFF);

  // Chart & Specific UI Colors
  static const Color chartBarActive = Color(0xFF0070EB);
  static const Color chartBarInactive = Color(0xFFD1D9E7);
  static const Color peakBannerBackground = Color(0xFF0070EB);
  static const Color priorityHigh = Color(0xFFE9F3FF);
  static const Color priorityHighText = Color(0xFF0070EB);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, primaryContainer],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
