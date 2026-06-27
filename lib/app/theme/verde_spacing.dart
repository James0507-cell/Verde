import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';

/// 🌿 Verde Spacing
///
/// A 4px-base spacing system exposed as a [ThemeExtension] so widgets
/// access it via `Theme.of(context).extension<VerdeSpacing>()`.
@immutable
class VerdeSpacing extends ThemeExtension<VerdeSpacing> {
  const VerdeSpacing({
    this.xxs = 2,
    this.xs = 4,
    this.sm = 8,
    this.md = 12,
    this.lg = 16,
    this.xl = 20,
    this.xxl = 24,
    this.xxxl = 32,
    this.huge = 40,
    this.massive = 48,
  });

  final double xxs;
  final double xs;
  final double sm;
  final double md;
  final double lg;
  final double xl;
  final double xxl;
  final double xxxl;
  final double huge;
  final double massive;

  EdgeInsets get allXxs => EdgeInsets.all(xxs);
  EdgeInsets get allXs => EdgeInsets.all(xs);
  EdgeInsets get allSm => EdgeInsets.all(sm);
  EdgeInsets get allMd => EdgeInsets.all(md);
  EdgeInsets get allLg => EdgeInsets.all(lg);
  EdgeInsets get allXl => EdgeInsets.all(xl);
  EdgeInsets get allXxl => EdgeInsets.all(xxl);

  EdgeInsets get horizontalSm => EdgeInsets.symmetric(horizontal: sm);
  EdgeInsets get horizontalMd => EdgeInsets.symmetric(horizontal: md);
  EdgeInsets get horizontalLg => EdgeInsets.symmetric(horizontal: lg);
  EdgeInsets get horizontalXl => EdgeInsets.symmetric(horizontal: xl);

  EdgeInsets get verticalSm => EdgeInsets.symmetric(vertical: sm);
  EdgeInsets get verticalMd => EdgeInsets.symmetric(vertical: md);
  EdgeInsets get verticalLg => EdgeInsets.symmetric(vertical: lg);

  @override
  VerdeSpacing copyWith({
    double? xxs,
    double? xs,
    double? sm,
    double? md,
    double? lg,
    double? xl,
    double? xxl,
    double? xxxl,
    double? huge,
    double? massive,
  }) =>
      VerdeSpacing(
        xxs: xxs ?? this.xxs,
        xs: xs ?? this.xs,
        sm: sm ?? this.sm,
        md: md ?? this.md,
        lg: lg ?? this.lg,
        xl: xl ?? this.xl,
        xxl: xxl ?? this.xxl,
        xxxl: xxxl ?? this.xxxl,
        huge: huge ?? this.huge,
        massive: massive ?? this.massive,
      );

  @override
  VerdeSpacing lerp(ThemeExtension<VerdeSpacing>? other, double t) {
    if (other is! VerdeSpacing) return this;
    return VerdeSpacing(
      xxs: lerpDouble(xxs, other.xxs, t)!,
      xs: lerpDouble(xs, other.xs, t)!,
      sm: lerpDouble(sm, other.sm, t)!,
      md: lerpDouble(md, other.md, t)!,
      lg: lerpDouble(lg, other.lg, t)!,
      xl: lerpDouble(xl, other.xl, t)!,
      xxl: lerpDouble(xxl, other.xxl, t)!,
      xxxl: lerpDouble(xxxl, other.xxxl, t)!,
      huge: lerpDouble(huge, other.huge, t)!,
      massive: lerpDouble(massive, other.massive, t)!,
    );
  }
}

const verdeSpacing = VerdeSpacing();
