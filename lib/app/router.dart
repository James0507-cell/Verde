import 'package:go_router/go_router.dart';

import '../features/auth/presentation/pages/auth_gate.dart';
import '../features/auth/presentation/pages/login_page.dart';
import '../features/auth/presentation/pages/sign_up_page.dart';
import '../features/home/presentation/pages/home_page.dart';

/// Application route definitions using GoRouter.
///
/// GoRouter is the Flutter team's officially recommended declarative router.
/// It supports deep linking, redirect guards, and nested navigation — all
/// necessary for a medium-to-large app like Verde.
final goRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: 'gate',
      builder: (_, __) => const AuthGate(),
    ),
    GoRoute(
      path: '/login',
      name: 'login',
      builder: (_, __) => const LoginPage(),
    ),
    GoRoute(
      path: '/sign-up',
      name: 'signUp',
      builder: (_, __) => const SignUpPage(),
    ),
    GoRoute(
      path: '/home',
      name: 'home',
      builder: (_, __) => const HomePage(),
    ),
  ],
);
