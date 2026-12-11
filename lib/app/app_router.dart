import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:spendwise/features/auth/presentation/screens/login_screen.dart';
import 'package:spendwise/features/auth/presentation/screens/register_screen.dart';
import 'package:spendwise/features/onboarding/presentation/screens/welcome_screen_1.dart';
import 'package:spendwise/features/onboarding/presentation/screens/welcome_screen_2.dart';
import 'package:spendwise/features/onboarding/presentation/screens/welcome_screen_3.dart';

import '../../features/auth/presentation/screens/splash_screen.dart';
import '../../features/dashboard/presentation/screens/dashboard_screen.dart';
import '../../features/transactions/presentation/screens/transaction_screen.dart';
import '../../features/scanner/presentation/screens/scanner_screen.dart';
import '../../features/budgets/presentation/screens/budget_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../core/navigation/app_shell.dart';
import 'app_router_notifier.dart';

final appRouterNotifier = AppRouterNotifier();

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  refreshListenable: appRouterNotifier,
  debugLogDiagnostics: true,
  redirect: (context, state) {
    final app = appRouterNotifier;
    final location = state.matchedLocation;

    // Wait until startup preferences are loaded.
    if (!app.isInitialized) {
      return location == '/' ? null : '/';
    }

    final isWelcome = location.startsWith('/welcome');
    final isAuth = location == '/login' || location == '/register';
    final isSplash = location == '/';

    // First-time user.
    if (!app.hasSeenOnboarding) {
      return isWelcome ? null : '/welcome';
    }

    // User hasn't logged in.
    if (!app.isAuthenticated) {
      return isAuth ? null : '/login';
    }

    // Authenticated users cannot return to onboarding/login.
    if (isWelcome || isAuth || isSplash) {
      return '/dashboard';
    }

    return null;
  },
  routes: [
    GoRoute(path: '/', builder: (context, state) => const SplashScreen()),

    GoRoute(
      path: '/welcome',
      builder: (context, state) => const WelcomeScreen1(),
      // sub route
      routes: [
        GoRoute(path: '2', builder: (context, state) => const WelcomeScreen2()),
        GoRoute(path: '3', builder: (context, state) => const WelcomeScreen3()),
      ],
    ),

    GoRoute(
      path: '/login',
      builder: (context, state) =>
          const LoginScreen(title: 'login', icon: Icons.login),
    ),

    GoRoute(
      path: '/register',
      builder: (context, state) =>
          const RegisterScreen(title: 'register', icon: Icons.person),
    ),

    // Main application
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return AppShell(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/dashboard',
              builder: (context, state) => const DashboardScreen(),
            ),
          ],
        ),

        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/transactions',
              builder: (context, state) => const TransactionScreen(),
            ),
          ],
        ),

        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/scan',
              builder: (context, state) => const ScannerScreen(),
            ),
          ],
        ),

        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/budgets',
              builder: (context, state) => const BudgetScreen(),
            ),
          ],
        ),

        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/profile',
              builder: (context, state) => const ProfileScreen(),
            ),
          ],
        ),
      ],
    ),
  ],
);
