import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/gdm/gdm_page.dart';
import '../../features/home/home_page.dart';
import '../../features/insights/insights_page.dart';
import '../../features/logging/glucose_page.dart';
import '../../features/logging/insulin_page.dart';
import '../../features/logging/ketone_page.dart';
import '../../features/logging/meal_page.dart';
import '../../features/onboarding/onboarding_screen.dart';
import '../../features/profile/profile_screen.dart';
import '../../features/profile/targets_page.dart';
import '../../features/shell/app_shell.dart';
import '../providers.dart';

final routerRefreshProvider = Provider<ValueNotifier<int>>((ref) {
  final refresh = ValueNotifier(0);
  ref.listen(profileControllerProvider, (previous, next) {
    refresh.value++;
  });
  ref.onDispose(refresh.dispose);
  return refresh;
});

final routerProvider = Provider<GoRouter>((ref) {
  final refresh = ref.watch(routerRefreshProvider);
  final router = GoRouter(
    initialLocation: '/home',
    refreshListenable: refresh,
    redirect: (context, state) {
      final loaded = ref.read(profileControllerProvider);
      if (loaded.isLoading && !loaded.hasValue) {
        return null;
      }
      final profile = loaded.value;
      final onboarding = state.matchedLocation == '/onboarding';
      if (profile == null) {
        return onboarding ? null : '/onboarding';
      }
      if (onboarding) {
        return '/home';
      }
      return null;
    },
    routes: [
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/glucose/new',
        builder: (context, state) => const GlucoseEditor(),
      ),
      GoRoute(
        path: '/glucose/entry/:id',
        builder: (context, state) =>
            GlucoseEditor(existingId: state.pathParameters['id']),
      ),
      GoRoute(
        path: '/meals/new',
        builder: (context, state) => const MealEditor(),
      ),
      GoRoute(
        path: '/meals/:id',
        builder: (context, state) =>
            MealEditor(existingId: state.pathParameters['id']),
      ),
      GoRoute(path: '/meals', builder: (context, state) => const MealPage()),
      GoRoute(
        path: '/ketones/new',
        builder: (context, state) => const KetoneEditor(),
      ),
      GoRoute(
        path: '/ketones/:id',
        builder: (context, state) =>
            KetoneEditor(existingId: state.pathParameters['id']),
      ),
      GoRoute(
        path: '/ketones',
        builder: (context, state) => const KetonePage(),
      ),
      GoRoute(
        path: '/insulin/type/new',
        builder: (context, state) => const InsulinTypeEditor(),
      ),
      GoRoute(
        path: '/insulin/type/:id',
        builder: (context, state) =>
            InsulinTypeEditor(existingId: state.pathParameters['id']),
      ),
      GoRoute(
        path: '/insulin/dose/new',
        builder: (context, state) => const InsulinDoseEditor(),
      ),
      GoRoute(
        path: '/insulin/reminder/new',
        builder: (context, state) => const ReminderEditor(),
      ),
      GoRoute(path: '/gdm', builder: (context, state) => const GdmPage()),
      GoRoute(
        path: '/targets',
        builder: (context, state) => const TargetsPage(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return AppShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home',
                builder: (context, state) => const HomePage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/glucose',
                builder: (context, state) => const GlucosePage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/insulin',
                builder: (context, state) => const InsulinPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/insights',
                builder: (context, state) => const InsightsPage(),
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
  ref.onDispose(router.dispose);
  return router;
});
