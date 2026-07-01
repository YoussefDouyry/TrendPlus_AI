import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/onboarding/presentation/onboarding_screen.dart';
import '../../features/preferences/presentation/providers/preferences_provider.dart';
import '../../features/trends/presentation/screens/trend_detail_screen.dart';
import '../widgets/main_shell.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final onboardingAsync = ref.watch(onboardingCompletedProvider);

  return GoRouter(
    initialLocation: '/',
    redirect: (context, state) {
      final isOnboardingDone = onboardingAsync.value ?? false;
      final location = state.matchedLocation;

      final isOnboardingRoute = location == '/onboarding' ||
          location == '/country-selection' ||
          location == '/category-selection';

      if (onboardingAsync.isLoading) return null;

      if (!isOnboardingDone && !isOnboardingRoute) {
        return '/onboarding';
      }

      if (isOnboardingDone && location == '/onboarding') {
        return '/home';
      }

      if (location == '/') {
        return isOnboardingDone ? '/home' : '/onboarding';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/onboarding',
        builder: (_, _) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/country-selection',
        builder: (_, _) => const CountrySelectionScreen(),
      ),
      GoRoute(
        path: '/category-selection',
        builder: (_, _) => const CategorySelectionScreen(),
      ),
      GoRoute(
        path: '/home',
        builder: (_, _) => const MainShell(initialIndex: 0),
      ),
      GoRoute(
        path: '/explore',
        builder: (_, _) => const MainShell(initialIndex: 1),
      ),
      GoRoute(
        path: '/search',
        builder: (_, _) => const MainShell(initialIndex: 2),
      ),
      GoRoute(
        path: '/alerts',
        builder: (_, _) => const MainShell(initialIndex: 3),
      ),
      GoRoute(
        path: '/profile',
        builder: (_, _) => const MainShell(initialIndex: 4),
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
});
