import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/onboarding/presentation/onboarding_screen.dart';
import '../../features/preferences/presentation/providers/preferences_provider.dart';
import '../../features/trends/presentation/screens/trend_detail_screen.dart';
import '../widgets/main_shell.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final router = GoRouter(
    initialLocation: '/onboarding',
    redirect: (context, state) {
      final isOnboardingDone = ref.read(onboardingDoneProvider);
      final location = state.uri.path;

      final isOnboardingRoute = location == '/onboarding' ||
          location == '/country-selection' ||
          location == '/category-selection';

      if (location == '/') {
        return isOnboardingDone ? '/home' : '/onboarding';
      }

      if (!isOnboardingDone && !isOnboardingRoute) {
        return '/onboarding';
      }

      if (isOnboardingDone && location == '/onboarding') {
        return '/home';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/',
        redirect: (_, __) =>
            ref.read(onboardingDoneProvider) ? '/home' : '/onboarding',
      ),
      GoRoute(
        path: '/onboarding',
        builder: (_, __) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/country-selection',
        builder: (_, __) => const CountrySelectionScreen(),
      ),
      GoRoute(
        path: '/category-selection',
        builder: (_, __) => const CategorySelectionScreen(),
      ),
      GoRoute(
        path: '/home',
        builder: (_, __) => const MainShell(initialIndex: 0),
      ),
      GoRoute(
        path: '/explore',
        builder: (_, __) => const MainShell(initialIndex: 1),
      ),
      GoRoute(
        path: '/search',
        builder: (_, __) => const MainShell(initialIndex: 2),
      ),
      GoRoute(
        path: '/alerts',
        builder: (_, __) => const MainShell(initialIndex: 3),
      ),
      GoRoute(
        path: '/profile',
        builder: (_, __) => const MainShell(initialIndex: 4),
      ),
      GoRoute(
        path: '/trend/:id',
        builder: (context, state) {
          final id = int.parse(state.pathParameters['id']!);
          return TrendDetailScreen(trendId: id);
        },
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Text('Page introuvable: ${state.error}'),
      ),
    ),
  );

  ref.listen(onboardingDoneProvider, (_, __) {
    router.refresh();
  });

  return router;
});
