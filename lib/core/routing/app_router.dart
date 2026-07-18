import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../presentation/screens/calendar_screen.dart';
import '../../presentation/screens/habits_screen.dart';
import '../../presentation/screens/meals_screen.dart';
import '../../presentation/screens/progress_screen.dart';
import '../../presentation/screens/recovery_screen.dart';
import '../../presentation/screens/review_screen.dart';
import '../../presentation/screens/rules_screen.dart';
import '../../presentation/screens/settings_screen.dart';
import '../../presentation/screens/today_screen.dart';
import '../../presentation/screens/workout_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/today',
  routes: [
    ShellRoute(
      builder: (context, state, child) => AppShell(child: child),
      routes: [
        GoRoute(path: '/today', builder: (context, state) => const TodayScreen()),
        GoRoute(path: '/workout', builder: (context, state) => const WorkoutScreen()),
        GoRoute(path: '/meals', builder: (context, state) => const MealsScreen()),
        GoRoute(path: '/recovery', builder: (context, state) => const RecoveryScreen()),
        GoRoute(path: '/habits', builder: (context, state) => const HabitsScreen()),
        GoRoute(path: '/progress', builder: (context, state) => const ProgressScreen()),
        GoRoute(path: '/review', builder: (context, state) => const ReviewScreen()),
        GoRoute(path: '/rules', builder: (context, state) => const RulesScreen()),
        GoRoute(path: '/calendar', builder: (context, state) => const CalendarScreen()),
        GoRoute(path: '/settings', builder: (context, state) => const SettingsScreen()),
      ],
    ),
  ],
);

class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.child});

  final Widget child;

  static const destinations = [
    ('/today', Icons.today_outlined, 'Today'),
    ('/workout', Icons.fitness_center_outlined, 'Workout'),
    ('/meals', Icons.restaurant_menu_outlined, 'Meals'),
    ('/recovery', Icons.bedtime_outlined, 'Recovery'),
    ('/habits', Icons.checklist_outlined, 'Habits'),
    ('/progress', Icons.insights_outlined, 'Progress'),
    ('/review', Icons.rate_review_outlined, 'Review'),
    ('/rules', Icons.rule_outlined, 'Rules'),
    ('/calendar', Icons.calendar_month_outlined, 'Calendar'),
    ('/settings', Icons.settings_outlined, 'Settings'),
  ];

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();
    final index = destinations.indexWhere((item) => location.startsWith(item.$1)).clamp(0, destinations.length - 1).toInt();
    return Scaffold(
      body: SafeArea(child: child),
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (i) => context.go(destinations[i].$1),
        destinations: [
          for (final item in destinations)
            NavigationDestination(icon: Icon(item.$2), label: item.$3),
        ],
      ),
    );
  }
}
