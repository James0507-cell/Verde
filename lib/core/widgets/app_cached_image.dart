import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../app/theme/verde_colors.dart';
import '../../app/theme/verde_radius.dart';

/// A convenience wrapper around [CachedNetworkImage] with fallback handling.
class AppCachedImage extends StatelessWidget {
  const AppCachedImage({
    super.key,
    required this.imageUrl,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
    this.placeholder,
    this.errorWidget,
  });

  final String? imageUrl;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;
  final Widget? placeholder;
  final Widget? errorWidget;

  @override
  Widget build(BuildContext context) {
    if (imageUrl == null || imageUrl!.isEmpty) {
      return _fallback();
    }

    return ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.zero,
      child: CachedNetworkImage(
        imageUrl: imageUrl!,
        width: width,
        height: height,
        fit: fit,
        placeholder: (_, __) =>
            placeholder ??
            Container(
              color: VerdeColors.surfaceLight,
              child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
            ),
        errorWidget: (_, __, ___) => errorWidget ?? _fallback(),
      ),
    );
  }

  Widget _fallback() {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: VerdeColors.surfaceLight,
        borderRadius: borderRadius ?? BorderRadius.circular(verdeRadius.sm),
      ),
      child: Icon(
        Icons.image_outlined,
        color: VerdeColors.textDisabled,
        size: (width ?? 48) > 60 ? 36 : 20,
      ),
    );
  }
}
