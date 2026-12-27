import 'package:go_router/go_router.dart';

import '../features/dev/components_screen.dart';
import '../features/home/home_screen.dart';
import '../features/lesson/lesson_screen.dart';
import '../features/review/review_screen.dart';
import '../features/syllabus/syllabus_screen.dart';
import '../features/syllabus/unit_screen.dart';
import '../features/tutor/tutor_screen.dart';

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
      path: '/syllabus',
      builder: (context, state) => const SyllabusScreen(),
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
