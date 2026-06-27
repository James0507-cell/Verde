/// 🌿 Verde Design Tokens
///
/// A single source of truth for the application's visual design language.
/// All spacing, radius, elevation, and duration values are defined here
/// and consumed by widgets exclusively through [ThemeData] and theme
/// extensions — never as hard-coded literals.
///
/// **Why design tokens instead of a theming package?**
/// Flutter's built-in `ThemeData` + custom `ThemeExtension` is the
/// officially recommended approach for production apps. It requires zero
/// additional dependencies, integrates seamlessly with Material 3, and
/// provides full IDE autocompletion via generated code. This approach is
/// used by Google's own Flutter team for first-party samples.
///
/// **How to use:**
/// ```dart
/// final theme = Theme.of(context);
/// final spacing = theme.extension<VerdeSpacing>()!;
/// return SizedBox(height: spacing.md);
/// ```
library verde_tokens;

export 'verde_colors.dart';
export 'verde_typography.dart';
export 'verde_spacing.dart';
export 'verde_radius.dart';
export 'verde_elevation.dart';
export 'verde_duration.dart';
export 'verde_theme.dart';
