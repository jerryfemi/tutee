import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../data/models/models.dart';
import '../features/dev/components_screen.dart';
import '../features/home/home_screen.dart';
import '../features/lesson/lesson_screen.dart';
import '../features/me/me_screen.dart';
import '../features/review/practice_screen.dart';
import '../features/review/review_screen.dart';
import '../features/road/level_screen.dart';
import '../features/road/road_screen.dart';
import '../features/shell/tab_shell.dart';
import '../features/tutor/tutor_screen.dart';
import '../features/unit/unit_screen.dart';

/// All routes. On Flutter web these become real URLs, e.g.
/// /unit/a1-u01/lesson/a1-u01-l1
final appRouter = buildRouter();

/// A router of its own for each test.
GoRouter buildRouter({String initialLocation = '/'}) => GoRouter(
  initialLocation: initialLocation,
  routes: [
    // The four tabs. Each keeps its place while another is open.
    StatefulShellRoute.indexedStack(
      builder: (context, state, shell) => TabShell(shell: shell),
      branches: [
        _tab('/', const HomeScreen()),
        _tab('/road', const RoadScreen()),
        _tab('/practice', const PracticeScreen()),
        _tab('/me', const MeScreen()),
      ],
    ),
    // Everything below covers the tab bar.
    GoRoute(
      path: '/road/:level',
      // An unknown level goes back to the whole road.
      redirect: (context, state) => _level(state) == null ? '/road' : null,
      builder: (context, state) => LevelScreen(level: _level(state)!),
    ),
    GoRoute(
      path: '/unit/:unitId',
      builder: (context, state) =>
          UnitScreen(unitId: state.pathParameters['unitId']!),
      routes: [
        GoRoute(
          path: 'lesson/:lessonId',
          builder: (context, state) => LessonScreen(
            unitId: state.pathParameters['unitId']!,
            lessonId: state.pathParameters['lessonId']!,
          ),
        ),
        GoRoute(
          path: 'tutor',
          builder: (context, state) =>
              TutorScreen(unitId: state.pathParameters['unitId']!),
        ),
      ],
    ),
    GoRoute(
      path: '/review',
      builder: (context, state) => const ReviewScreen(),
    ),
    // Design-system test bench: every component and Pompon state.
    GoRoute(
      path: '/dev/components',
      builder: (context, state) => const ComponentsScreen(),
    ),
  ],
);

StatefulShellBranch _tab(String path, Widget screen) => StatefulShellBranch(
  routes: [GoRoute(path: path, builder: (context, state) => screen)],
);

/// "/road/a1" is about A1.
CefrLevel? _level(GoRouterState state) =>
    CefrLevel.values.asNameMap()[state.pathParameters['level']];
