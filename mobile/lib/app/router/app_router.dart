import 'package:go_router/go_router.dart';
import 'package:mobile/discovery/discovery.dart';
import 'package:mobile/home/home.dart';
import 'package:mobile/matches/matches.dart';
import 'package:mobile/onboarding/onboarding.dart';
import 'package:mobile/profile/profile.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: AppRoute.welcome.name,
      builder: (context, state) => const WelcomePage(),
    ),
    GoRoute(
      path: '/onboarding',
      name: AppRoute.onboarding.name,
      builder: (context, state) => const OnboardingPage(),
    ),
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return HomeShell(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/discovery',
              name: AppRoute.discovery.name,
              builder: (context, state) => const DiscoveryPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/matches',
              name: AppRoute.matches.name,
              builder: (context, state) => const MatchesPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/profile',
              name: AppRoute.profile.name,
              builder: (context, state) => const ProfilePage(),
            ),
          ],
        ),
      ],
    ),
  ],
);

enum AppRoute { welcome, onboarding, discovery, matches, profile }
