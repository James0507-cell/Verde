import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';

/// 🌿 Verde Elevation / Shadow Tokens
@immutable
class VerdeElevation extends ThemeExtension<VerdeElevation> {
  const VerdeElevation({
    this.none = 0,
    this.sm = 1,
    this.md = 2,
    this.lg = 4,
    this.xl = 8,
  });

  final double none;
  final double sm;
  final double md;
  final double lg;
  final double xl;

  @override
  VerdeElevation copyWith({
    double? none,
    double? sm,
    double? md,
    double? lg,
    double? xl,
  }) =>
      VerdeElevation(
        none: none ?? this.none,
        sm: sm ?? this.sm,
        md: md ?? this.md,
        lg: lg ?? this.lg,
        xl: xl ?? this.xl,
      );

  @override
  VerdeElevation lerp(ThemeExtension<VerdeElevation>? other, double t) {
    if (other is! VerdeElevation) return this;
    return VerdeElevation(
      none: lerpDouble(none, other.none, t)!,
      sm: lerpDouble(sm, other.sm, t)!,
      md: lerpDouble(md, other.md, t)!,
      lg: lerpDouble(lg, other.lg, t)!,
      xl: lerpDouble(xl, other.xl, t)!,
    );
  }
}

const verdeElevation = VerdeElevation();
