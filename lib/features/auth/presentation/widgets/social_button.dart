import 'package:flutter/material.dart';

/// Social sign-in button (Google, Apple, etc.).
class SocialButton extends StatelessWidget {
  const SocialButton({
    super.key,
    required this.provider,
    this.icon,
    required this.onPressed,
  });

  final String provider;
  final IconData? icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return OutlinedButton.icon(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
      icon: Icon(icon ?? _defaultIcon, size: 20),
      label: Text(
        'Continue with $provider',
        style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500),
      ),
    );
  }

  IconData get _defaultIcon => provider == 'Google'
      ? Icons.g_mobiledata
      : provider == 'Apple'
          ? Icons.apple
          : Icons.login;
}
