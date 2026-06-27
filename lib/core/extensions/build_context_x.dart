import 'package:flutter/material.dart';

/// Extensions on [BuildContext] for common UI operations.
extension BuildContextX on BuildContext {
  /// Shortcut to [Theme.of].
  ThemeData get theme => Theme.of(this);

  /// Shortcut to [MediaQuery.of].
  MediaQueryData get mediaQuery => MediaQuery.of(this);

  /// Shortcut to [Navigator.of].
  NavigatorState get navigator => Navigator.of(this);

  /// Whether the device is in dark mode.
  bool get isDarkMode => theme.brightness == Brightness.dark;

  /// Screen size shortcuts.
  double get screenWidth => mediaQuery.size.width;
  double get screenHeight => mediaQuery.size.height;

  /// Show a [SnackBar] with optional error styling.
  void showSnackBar(String message, {bool isError = false}) {
    ScaffoldMessenger.of(this)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: isError ? theme.colorScheme.error : null,
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  /// Show a success snackbar.
  void showSuccess(String message) {
    showSnackBar(message);
  }

  /// Show an error snackbar.
  void showError(String message) {
    showSnackBar(message, isError: true);
  }
}
