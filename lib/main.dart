import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Firebase comes in Phase 2 (see docs/PLAN.md). After running
  // `flutterfire configure`, add:
  //   import 'package:firebase_core/firebase_core.dart';
  //   import 'firebase_options.dart';
  //   await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const ProviderScope(child: TuteeApp()));
}
