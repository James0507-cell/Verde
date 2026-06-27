import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'verde_colors.dart';

/// 🌿 Verde Typography
///
/// Defines a consistent type scale using Lora (display/headings) for
/// personality and Inter (body/labels) for readability.
abstract final class VerdeTypography {
  // ── Weights ───────────────────────────────────────────────────────────
  static const FontWeight regular = FontWeight.w400;
  static const FontWeight medium = FontWeight.w500;
  static const FontWeight semiBold = FontWeight.w600;
  static const FontWeight bold = FontWeight.w700;
  static const FontWeight extraBold = FontWeight.w800;

  /// Builds the complete [TextTheme] consumed by [ThemeData].
  static TextTheme get textTheme {
    final inter = GoogleFonts.interTextTheme();
    return inter.copyWith(
      // Lora headings — display through title
      displaySmall: GoogleFonts.lora(
        fontSize: 32,
        height: 1.1,
        fontWeight: extraBold,
        color: VerdeColors.textPrimary,
        letterSpacing: -0.5,
      ),
      headlineLarge: GoogleFonts.lora(
        fontSize: 28,
        height: 1.15,
        fontWeight: extraBold,
        color: VerdeColors.textPrimary,
      ),
      headlineMedium: GoogleFonts.lora(
        fontSize: 24,
        height: 1.2,
        fontWeight: extraBold,
        color: VerdeColors.textPrimary,
        letterSpacing: -0.3,
      ),
      headlineSmall: GoogleFonts.lora(
        fontSize: 22,
        height: 1.25,
        fontWeight: bold,
        color: VerdeColors.textPrimary,
        letterSpacing: -0.2,
      ),
      titleLarge: GoogleFonts.lora(
        fontSize: 20,
        height: 1.3,
        fontWeight: bold,
        color: VerdeColors.textPrimary,
        letterSpacing: -0.2,
      ),
      titleMedium: GoogleFonts.lora(
        fontSize: 18,
        height: 1.4,
        fontWeight: semiBold,
        color: VerdeColors.textPrimary,
        letterSpacing: 0.1,
      ),
      titleSmall: GoogleFonts.lora(
        fontSize: 16,
        height: 1.4,
        fontWeight: semiBold,
        color: VerdeColors.textPrimary,
      ),
      // Inter body
      bodyLarge: inter.bodyLarge?.copyWith(
        fontSize: 15,
        color: VerdeColors.textPrimary,
        height: 1.5,
      ),
      bodyMedium: inter.bodyMedium?.copyWith(
        fontSize: 14,
        color: VerdeColors.textSecondary,
        height: 1.5,
      ),
      bodySmall: inter.bodySmall?.copyWith(
        fontSize: 12,
        color: VerdeColors.textSecondary,
        height: 1.4,
      ),
      // Labels
      labelLarge: GoogleFonts.lora(
        fontSize: 15,
        fontWeight: semiBold,
        letterSpacing: 0.3,
        color: VerdeColors.textPrimary,
      ),
      labelMedium: inter.labelMedium?.copyWith(
        fontSize: 13,
        fontWeight: semiBold,
        color: VerdeColors.textSecondary,
      ),
      labelSmall: inter.labelSmall?.copyWith(
        fontSize: 10,
        fontWeight: bold,
        color: VerdeColors.textSecondary,
        letterSpacing: 0.5,
      ),
    );
  }
}
