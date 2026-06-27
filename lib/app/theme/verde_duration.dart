import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';

/// 🌿 Verde Animation Duration Tokens
@immutable
class VerdeDuration extends ThemeExtension<VerdeDuration> {
  const VerdeDuration({
    this.instant = const Duration(),
    this.fast = const Duration(milliseconds: 150),
    this.normal = const Duration(milliseconds: 300),
    this.slow = const Duration(milliseconds: 500),
    this.pageTransition = const Duration(milliseconds: 350),
  });

  final Duration instant;
  final Duration fast;
  final Duration normal;
  final Duration slow;
  final Duration pageTransition;

  @override
  VerdeDuration copyWith({
    Duration? instant,
    Duration? fast,
    Duration? normal,
    Duration? slow,
    Duration? pageTransition,
  }) =>
      VerdeDuration(
        instant: instant ?? this.instant,
        fast: fast ?? this.fast,
        normal: normal ?? this.normal,
        slow: slow ?? this.slow,
        pageTransition: pageTransition ?? this.pageTransition,
      );

  @override
  VerdeDuration lerp(ThemeExtension<VerdeDuration>? other, double t) {
    if (other is! VerdeDuration) return this;
    return VerdeDuration(
      instant: Duration(milliseconds: lerpDouble(instant.inMilliseconds, other.instant.inMilliseconds, t)!.round()),
      fast: Duration(milliseconds: lerpDouble(fast.inMilliseconds, other.fast.inMilliseconds, t)!.round()),
      normal: Duration(milliseconds: lerpDouble(normal.inMilliseconds, other.normal.inMilliseconds, t)!.round()),
      slow: Duration(milliseconds: lerpDouble(slow.inMilliseconds, other.slow.inMilliseconds, t)!.round()),
      pageTransition: Duration(milliseconds: lerpDouble(pageTransition.inMilliseconds, other.pageTransition.inMilliseconds, t)!.round()),
    );
  }
}

const verdeDuration = VerdeDuration(
  instant: Duration.zero,
  fast: Duration(milliseconds: 150),
  normal: Duration(milliseconds: 300),
  slow: Duration(milliseconds: 500),
  pageTransition: Duration(milliseconds: 350),
);
