import 'package:go_router/go_router.dart';

import '../data/models/models.dart';
import '../features/dev/components_screen.dart';
import '../features/home/home_screen.dart';
import '../features/lesson/lesson_screen.dart';
import '../features/review/review_screen.dart';
import '../features/road/level_screen.dart';
import '../features/road/road_screen.dart';
import '../features/tutor/tutor_screen.dart';
import '../features/unit/unit_screen.dart';

/// All routes. On Flutter web these become real URLs, e.g.
/// /unit/a1-u01/lesson/a1-u01-l1
final appRouter = buildRouter();

/// A router of its own for each test.
GoRouter buildRouter({String initialLocation = '/'}) => GoRouter(
  initialLocation: initialLocation,
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/road',
      builder: (context, state) => const RoadScreen(),
      routes: [
        GoRoute(
          path: ':level',
          // An unknown level goes back to the whole road.
          redirect: (context, state) =>
              _level(state) == null ? '/road' : null,
          builder: (context, state) => LevelScreen(level: _level(state)!),
        ),
      ],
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

/// "/road/a1" is about A1.
CefrLevel? _level(GoRouterState state) =>
    CefrLevel.values.asNameMap()[state.pathParameters['level']];
