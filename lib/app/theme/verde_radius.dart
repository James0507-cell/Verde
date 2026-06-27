import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';

/// 🌿 Verde Border Radius Tokens
@immutable
class VerdeRadius extends ThemeExtension<VerdeRadius> {
  const VerdeRadius({
    this.xs = 4,
    this.sm = 8,
    this.md = 12,
    this.lg = 14,
    this.xl = 16,
    this.xxl = 20,
    this.xxxl = 24,
    this.full = 999,
  });

  final double xs;
  final double sm;
  final double md;
  final double lg;
  final double xl;
  final double xxl;
  final double xxxl;
  final double full;

  BorderRadius get allXs => BorderRadius.all(Radius.circular(xs));
  BorderRadius get allSm => BorderRadius.all(Radius.circular(sm));
  BorderRadius get allMd => BorderRadius.all(Radius.circular(md));
  BorderRadius get allLg => BorderRadius.all(Radius.circular(lg));
  BorderRadius get allXl => BorderRadius.all(Radius.circular(xl));
  BorderRadius get allXxl => BorderRadius.all(Radius.circular(xxl));
  BorderRadius get allXxxl => BorderRadius.all(Radius.circular(xxxl));
  BorderRadius get allFull => BorderRadius.all(Radius.circular(full));

  BorderRadius get topXxl => const BorderRadius.only(
        topLeft: Radius.circular(20),
        topRight: Radius.circular(20),
      );

  @override
  VerdeRadius copyWith({
    double? xs,
    double? sm,
    double? md,
    double? lg,
    double? xl,
    double? xxl,
    double? xxxl,
    double? full,
  }) =>
      VerdeRadius(
        xs: xs ?? this.xs,
        sm: sm ?? this.sm,
        md: md ?? this.md,
        lg: lg ?? this.lg,
        xl: xl ?? this.xl,
        xxl: xxl ?? this.xxl,
        xxxl: xxxl ?? this.xxxl,
        full: full ?? this.full,
      );

  @override
  VerdeRadius lerp(ThemeExtension<VerdeRadius>? other, double t) {
    if (other is! VerdeRadius) return this;
    return VerdeRadius(
      xs: lerpDouble(xs, other.xs, t)!,
      sm: lerpDouble(sm, other.sm, t)!,
      md: lerpDouble(md, other.md, t)!,
      lg: lerpDouble(lg, other.lg, t)!,
      xl: lerpDouble(xl, other.xl, t)!,
      xxl: lerpDouble(xxl, other.xxl, t)!,
      xxxl: lerpDouble(xxxl, other.xxxl, t)!,
      full: lerpDouble(full, other.full, t)!,
    );
  }
}

const verdeRadius = VerdeRadius();
