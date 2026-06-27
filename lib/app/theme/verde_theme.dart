import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'verde_colors.dart';
import 'verde_radius.dart';
import 'verde_spacing.dart';
import 'verde_elevation.dart';
import 'verde_duration.dart';
import 'verde_typography.dart';

/// 🌿 Verde Theme — single source of truth for the entire UI layer.
///
/// Every widget reads colours, typography, spacing, radius, and elevation
/// from [ThemeData] and the custom [ThemeExtension]s registered below.
/// Hard-coded visual values in widgets are strictly forbidden.
///
/// **Chosen approach: Material 3 + custom ThemeExtensions.**
/// Flutter's built-in theming system is the official, well-established
/// framework for styling Flutter apps. Custom [ThemeExtension] subclasses
/// ([VerdeSpacing], [VerdeRadius], [VerdeElevation], [VerdeDuration])
/// extend the type system with app-specific tokens while retaining full
/// Material 3 design tooling (dynamic colour, accessibility, dark mode).
///
/// **Why not a third-party theming package?**
/// - ThemeExtension is the Flutter team's recommended approach for
///   production apps.
/// - Zero additional dependencies — lighter bundle, no API churn risk.
/// - Full IDE autocompletion on the custom extensions.
/// - Seamless Material 3 integration (ColorScheme, component themes).
abstract final class VerdeTheme {
  static const _seedColor = VerdeColors.primary;

  /// Light theme 🌞
  static ThemeData light() {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: _seedColor,
      brightness: Brightness.light,
      primary: VerdeColors.primary,
      surface: VerdeColors.surface,
      error: VerdeColors.error,
    );

    final baseTheme = ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: VerdeColors.background,
      textTheme: VerdeTypography.textTheme,
    );

    return baseTheme.copyWith(
      // ── Component themes ────────────────────────────────────────────────
      inputDecorationTheme: _inputDecorationTheme(baseTheme),
      elevatedButtonTheme: _elevatedButtonTheme(),
      filledButtonTheme: _filledButtonTheme(),
      textButtonTheme: _textButtonTheme(),
      outlinedButtonTheme: _outlinedButtonTheme(),
      appBarTheme: _appBarTheme(),
      cardTheme: _cardTheme(),
      chipTheme: _chipTheme(),
      bottomSheetTheme: _bottomSheetTheme(),
      dialogTheme: _dialogTheme(),
      sliderTheme: _sliderTheme(baseTheme),
      dividerTheme: _dividerTheme(),
      navigationBarTheme: _navigationBarTheme(),
      floatingActionButtonTheme: _fabTheme(),
      snackBarTheme: _snackBarTheme(),
      // ── Theme extensions ─────────────────────────────────────────────────
      extensions: const [
        verdeSpacing,
        verdeRadius,
        verdeElevation,
        verdeDuration,
      ],
    );
  }

  /// Dark theme 🌙
  static ThemeData dark() {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: _seedColor,
      brightness: Brightness.dark,
      primary: VerdeColors.primaryLight,
    );

    final baseTheme = ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: VerdeColors.darkBackground,
      textTheme: VerdeTypography.textTheme.apply(
        bodyColor: VerdeColors.darkTextPrimary,
        displayColor: VerdeColors.darkTextPrimary,
      ),
    );

    return baseTheme.copyWith(
      inputDecorationTheme: _inputDecorationTheme(baseTheme).copyWith(
        fillColor: VerdeColors.darkSurface,
      ),
      elevatedButtonTheme: _elevatedButtonTheme(),
      filledButtonTheme: _filledButtonTheme(),
      textButtonTheme: _textButtonTheme(),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: VerdeColors.darkBorder),
          foregroundColor: VerdeColors.darkTextPrimary,
        ),
      ),
      appBarTheme: _appBarTheme().copyWith(
        backgroundColor: VerdeColors.darkBackground,
      ),
      cardTheme: _cardTheme().copyWith(
        color: VerdeColors.darkSurface,
      ),
      chipTheme: _chipTheme().copyWith(
        backgroundColor: VerdeColors.darkSurface,
        side: const BorderSide(color: VerdeColors.darkBorder),
      ),
      bottomSheetTheme: _bottomSheetTheme().copyWith(
        backgroundColor: VerdeColors.darkSurface,
      ),
      dialogTheme: _dialogTheme().copyWith(
        backgroundColor: VerdeColors.darkSurface,
      ),
      dividerTheme: _dividerTheme().copyWith(
        color: VerdeColors.darkBorder,
      ),
      navigationBarTheme: _navigationBarTheme().copyWith(
        backgroundColor: VerdeColors.darkSurface,
        indicatorColor: VerdeColors.primaryLight.withValues(alpha: 0.3),
      ),
      snackBarTheme: _snackBarTheme().copyWith(
        backgroundColor: VerdeColors.darkSurfaceLight,
      ),
      extensions: const [
        verdeSpacing,
        verdeRadius,
        verdeElevation,
        verdeDuration,
      ],
    );
  }

  // ═══════════════════════════════════════════════════════════════════════
  // Component theme builders
  // ═══════════════════════════════════════════════════════════════════════

  static InputDecorationThemeData _inputDecorationTheme(ThemeData base) {
    return base.inputDecorationTheme.copyWith(
      filled: true,
      fillColor: Colors.white.withValues(alpha: 0.84),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 18,
      ),
      hintStyle: const TextStyle(color: VerdeColors.textSecondary, fontSize: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(color: VerdeColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(color: VerdeColors.primary, width: 1.4),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(color: VerdeColors.error),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(color: VerdeColors.error, width: 1.4),
      ),
    );
  }

  static ElevatedButtonThemeData _elevatedButtonTheme() {
    return ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: VerdeColors.primary,
        foregroundColor: VerdeColors.textOnPrimary,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 0,
        textStyle: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600),
      ),
    );
  }

  static FilledButtonThemeData _filledButtonTheme() {
    return FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: VerdeColors.primary,
        foregroundColor: VerdeColors.textOnPrimary,
        padding: const EdgeInsets.symmetric(vertical: 18),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        textStyle: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600),
      ),
    );
  }

  static TextButtonThemeData _textButtonTheme() {
    return TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: VerdeColors.primary,
        textStyle: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600),
      ),
    );
  }

  static OutlinedButtonThemeData _outlinedButtonTheme() {
    return OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: VerdeColors.primary,
        side: const BorderSide(color: VerdeColors.border),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        textStyle: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600),
      ),
    );
  }

  static AppBarTheme _appBarTheme() {
    return const AppBarTheme(
      backgroundColor: VerdeColors.background,
      surfaceTintColor: Colors.transparent,
      scrolledUnderElevation: 0,
      centerTitle: false,
    );
  }

  static CardThemeData _cardTheme() {
    return CardThemeData(
      color: VerdeColors.surface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: VerdeColors.border, width: 0.5),
      ),
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
    );
  }

  static ChipThemeData _chipTheme() {
    return ChipThemeData(
      backgroundColor: VerdeColors.surface,
      selectedColor: VerdeColors.primaryLight.withValues(alpha: 0.3),
      labelStyle: const TextStyle(fontSize: 13, color: VerdeColors.textPrimary),
      secondaryLabelStyle: const TextStyle(fontSize: 12, color: VerdeColors.textSecondary),
      side: const BorderSide(color: VerdeColors.border),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    );
  }

  static BottomSheetThemeData _bottomSheetTheme() {
    return const BottomSheetThemeData(
      backgroundColor: VerdeColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      showDragHandle: true,
      dragHandleColor: Color(0xFFCEC7B8),
    );
  }

  static DialogThemeData _dialogTheme() {
    return DialogThemeData(
      backgroundColor: VerdeColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
      ),
      titleTextStyle: GoogleFonts.lora(
        fontSize: 18,
        fontWeight: FontWeight.w800,
        color: VerdeColors.textPrimary,
      ),
    );
  }

  static SliderThemeData _sliderTheme(ThemeData base) {
    return base.sliderTheme.copyWith(
      activeTrackColor: VerdeColors.primaryLight,
      inactiveTrackColor: VerdeColors.primaryLight.withValues(alpha: 0.2),
      thumbColor: VerdeColors.primary,
      overlayColor: VerdeColors.primary.withValues(alpha: 0.12),
      valueIndicatorColor: VerdeColors.primary,
      valueIndicatorTextStyle: const TextStyle(color: Colors.white, fontSize: 13),
      trackHeight: 4,
      thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 7),
    );
  }

  static DividerThemeData _dividerTheme() {
    return const DividerThemeData(
      color: VerdeColors.border,
      thickness: 0.5,
      space: 0,
    );
  }

  static NavigationBarThemeData _navigationBarTheme() {
    return NavigationBarThemeData(
      backgroundColor: VerdeColors.surface,
      indicatorColor: VerdeColors.primary.withValues(alpha: 0.12),
      labelBehavior: NavigationDestinationLabelBehavior.onlyShowSelected,
      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: VerdeColors.primary,
          );
        }
        return const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w500,
          color: VerdeColors.textSecondary,
        );
      }),
      iconTheme: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return const IconThemeData(color: VerdeColors.primary, size: 22);
        }
        return const IconThemeData(color: VerdeColors.textSecondary, size: 22);
      }),
      height: 64,
    );
  }

  static FloatingActionButtonThemeData _fabTheme() {
    return const FloatingActionButtonThemeData(
      backgroundColor: VerdeColors.primary,
      foregroundColor: VerdeColors.textOnPrimary,
      elevation: 2,
      shape: CircleBorder(),
    );
  }

  static SnackBarThemeData _snackBarTheme() {
    return SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    );
  }
}
