import 'package:flutter/material.dart';

import 'theme/verde_theme.dart';
import 'router.dart';

/// The root [MaterialApp] widget for Verde.
///
/// Sets up theming, routing, and global configuration.
class VerdeApp extends StatelessWidget {
  const VerdeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Verde',
      theme: VerdeTheme.light(),
      darkTheme: VerdeTheme.dark(),
      themeMode: ThemeMode.system,
      routerConfig: goRouter,
    );
  }
}
