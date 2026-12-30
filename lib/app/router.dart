import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../data/models/models.dart';
import '../domain/practice/practice_theme.dart';
import '../features/account/log_in_screen.dart';
import '../features/account/new_password_screen.dart';
import '../features/account/reset_password_screen.dart';
import '../features/account/sign_up_screen.dart';
import '../features/dev/components_screen.dart';
import '../features/home/home_screen.dart';
import '../features/lesson/lesson_screen.dart';
import '../features/onboarding/onboarding_screen.dart';
import '../features/practice/practice_screen.dart';
import '../features/practice/practice_session_screen.dart';
import '../features/reminders/reminders_screen.dart';
import '../features/review/review_screen.dart';
import '../features/road/level_screen.dart';
import '../features/road/road_screen.dart';
import '../features/settings/help_screen.dart';
import '../features/settings/privacy_screen.dart';
import '../features/settings/settings_screen.dart';
import '../features/settings/sound_screen.dart';
import '../features/shell/tab_shell.dart';
import '../features/tutor/tutor_screen.dart';
import '../features/unit/unit_screen.dart';
import 'pages/growing_page.dart';
import 'providers.dart';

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
        _tab('/', const HomeScreen(), redirect: _welcome),
        _tab('/road', const RoadScreen()),
        _tab('/practice', const PracticeScreen()),
        _tab('/me', const SettingsScreen()),
      ],
    ),
    // Everything below covers the tab bar.
    GoRoute(
      path: '/welcome',
      builder: (context, state) => const OnboardingScreen(),
    ),
    GoRoute(
      path: '/road/:level',
      // An unknown level goes back to the whole road.
      redirect: (context, state) => _level(state) == null ? '/road' : null,
      pageBuilder: (context, state) =>
          _growing(state, LevelScreen(level: _level(state)!)),
    ),
    GoRoute(
      path: '/practice/:theme',
      // An unknown choice goes back to all of them.
      redirect: (context, state) =>
          _practice(state) == null ? '/practice' : null,
      pageBuilder: (context, state) => _growing(
        state,
        PracticeSessionScreen(
          theme: _practice(state)!,
          topic: state.uri.queryParameters['name'],
        ),
      ),
    ),
    GoRoute(
      path: '/unit/:unitId',
      pageBuilder: (context, state) =>
          _growing(state, UnitScreen(unitId: state.pathParameters['unitId']!)),
      routes: [
        GoRoute(
          path: 'lesson/:lessonId',
          pageBuilder: (context, state) => _growing(
            state,
            LessonScreen(
              unitId: state.pathParameters['unitId']!,
              lessonId: state.pathParameters['lessonId']!,
            ),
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
      pageBuilder: (context, state) => _growing(state, const ReviewScreen()),
    ),
    for (final (page, screen) in const [
      ('reminders', RemindersScreen()),
      ('sound', SoundScreen()),
      ('privacy', PrivacyScreen()),
      ('help', HelpScreen()),
    ])
      GoRoute(path: '/settings/$page', builder: (context, state) => screen),
    // Look only: the app links to these once there are accounts (step 6.2).
    for (final (path, screen) in const [
      ('/sign-up', SignUpScreen()),
      ('/log-in', LogInScreen()),
      ('/reset-password', ResetPasswordScreen()),
      ('/new-password', NewPasswordScreen()),
    ])
      GoRoute(path: path, builder: (context, state) => screen),
    // Design-system test bench: every component and Pompon state.
    GoRoute(
      path: '/dev/components',
      builder: (context, state) => const ComponentsScreen(),
    ),
  ],
);

/// For what opens from a card or a circle. Settings change the usual way.
Page<void> _growing(GoRouterState state, Widget screen) =>
    GrowingPage(key: state.pageKey, name: state.name, child: screen);

StatefulShellBranch _tab(
  String path,
  Widget screen, {
  GoRouterRedirect? redirect,
}) => StatefulShellBranch(
  routes: [
    GoRoute(
      path: path,
      redirect: redirect,
      builder: (context, state) => screen,
    ),
  ],
);

/// Someone new meets Pompon before they see Home.
FutureOr<String?> _welcome(BuildContext context, GoRouterState state) {
  final container = ProviderScope.containerOf(context, listen: false);
  String? to(UserProgress progress) => progress.isNew ? '/welcome' : null;

  // Straight away when it is known, so Home doesn't blink.
  if (container.read(progressProvider).value case final progress?) {
    return to(progress);
  }
  return container
      .read(progressProvider.future)
      // Home says so when progress can't be read.
      .then<String?>(to, onError: (_) => null);
}

/// "/road/a1" is about A1.
CefrLevel? _level(GoRouterState state) =>
    CefrLevel.values.asNameMap()[state.pathParameters['level']];

/// "/practice/verbs" is about verbs. A topic needs its name too.
PracticeTheme? _practice(GoRouterState state) {
  final theme = PracticeTheme.values.asNameMap()[state.pathParameters['theme']];
  final named = state.uri.queryParameters.containsKey('name');
  return named == (theme == PracticeTheme.topic) ? theme : null;
}
