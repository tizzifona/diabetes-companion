import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/onboarding/onboarding_screen.dart';
import '../../features/profile/profile_screen.dart';
import '../../features/shell/app_shell.dart';
import '../../features/shell/section_screen.dart';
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
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return AppShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home',
                builder: (context, state) =>
                    const SectionScreen(section: AppSection.home),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/glucose',
                builder: (context, state) =>
                    const SectionScreen(section: AppSection.glucose),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/insulin',
                builder: (context, state) =>
                    const SectionScreen(section: AppSection.insulin),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/insights',
                builder: (context, state) =>
                    const SectionScreen(section: AppSection.insights),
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
