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
      darkTheme: AppTheme.dark(),
      routerConfig: appRouter,
    );
  }
}
