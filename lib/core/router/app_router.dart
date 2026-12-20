import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/hero/hero_screen.dart';
import '../../features/home/home_screen.dart';
import '../../features/journey/journey_screen.dart';
import '../../features/quests/quests_screen.dart';
import '../../features/settings/settings_screen.dart';
import '../../features/shell/daily_meow_shell.dart';
import '../../features/shop/shop_screen.dart';
import '../../features/story/story_screen.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();

GoRouter createDailyMeowRouter() {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/home',
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            DailyMeowShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home',
                builder: (_, __) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/quests',
                builder: (_, __) => const QuestsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/shop',
                builder: (_, __) => const ShopScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/hero',
                builder: (_, __) => const HeroScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/journey',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (_, __) => const JourneyScreen(),
      ),
      GoRoute(
        path: '/settings',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (_, __) => const SettingsScreen(),
      ),
      GoRoute(
        path: '/story',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (_, __) => const StoryScreen(),
      ),
      GoRoute(
        path: '/notifications',
        parentNavigatorKey: _rootNavigatorKey,
        builder: (_, __) => const _NotificationsPlaceholderScreen(),
      ),
    ],
  );
}

class _NotificationsPlaceholderScreen extends StatelessWidget {
  const _NotificationsPlaceholderScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Alerts')),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'No new alerts yet. Milestones and gentle reminders will appear here.',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
