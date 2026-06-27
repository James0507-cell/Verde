import 'package:flutter/material.dart';

/// 🌿 Verde Color Palette
///
/// Core brand colors and semantic colors. All values derive from the
/// "safe travel" concept — deep greens, warm earth tones, and clear
/// semantic signals.
abstract final class VerdeColors {
  // ── Brand Core ──────────────────────────────────────────────────────
  static const Color primary = Color(0xFF143D36);       // Deep Forest
  static const Color primaryLight = Color(0xFF9AD872);  // Soft Green
  static const Color primaryContainer = Color(0xFFE8F5E9);
  static const Color onPrimary = Colors.white;

  // ── Surface & Background ────────────────────────────────────────────
  static const Color background = Color(0xFFF7F5F1);    // Warm Ivory
  static const Color surface = Colors.white;
  static const Color surfaceLight = Color(0xFFF2EFE9);  // Warm Light
  static const Color surfaceDim = Color(0xFFEBE5D8);

  // ── Text ────────────────────────────────────────────────────────────
  static const Color textPrimary = Color(0xFF1A1816);   // Rich Black
  static const Color textSecondary = Color(0xFF7D766C); // Warm Grey
  static const Color textDisabled = Color(0xFFB8B0A4);
  static const Color textOnPrimary = Colors.white;

  // ── Borders & Dividers ──────────────────────────────────────────────
  static const Color border = Color(0xFFE0DACB);        // Warm Sand
  static const Color borderLight = Color(0xFFF0EBE0);

  // ── Semantic ────────────────────────────────────────────────────────
  static const Color success = Color(0xFF2D8A57);       // Forest Green
  static const Color warning = Color(0xFFDFA03A);       // Golden Amber
  static const Color error = Color(0xFFC14A33);         // Brick Red
  static const Color info = Color(0xFF2A5C8A);          // Navy Blue

  // ── Accents ─────────────────────────────────────────────────────────
  static const Color ratingStar = Color(0xFFDFA03A);    // Golden Amber
  static const Color accommodation = Color(0xFFA06B4A); // Warm Copper
  static const Color flight = Color(0xFF2A5C8A);        // Navy Blue
  static const Color sos = Color(0xFFD32F2F);           // Red

  // ── Dark Mode ───────────────────────────────────────────────────────
  static const Color darkBackground = Color(0xFF121212);
  static const Color darkSurface = Color(0xFF1E1E1E);
  static const Color darkSurfaceLight = Color(0xFF2C2C2C);
  static const Color darkTextPrimary = Color(0xFFE8E0D6);
  static const Color darkTextSecondary = Color(0xFF9E9488);
  static const Color darkBorder = Color(0xFF3A352E);
}
