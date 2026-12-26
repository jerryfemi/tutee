import 'package:flutter/material.dart';

import 'router.dart';
import 'theme.dart';

class TuteeApp extends StatelessWidget {
  const TuteeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Tutee',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      // Dark theme isn't designed yet, so the app stays light for now.
      themeMode: ThemeMode.light,
      routerConfig: appRouter,
    );
  }
}
