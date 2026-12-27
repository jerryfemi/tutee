import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tutee/core/widgets/pompon/pompon.dart';
import 'package:tutee/data/models/models.dart';
import 'package:tutee/data/repositories/content_repository.dart';

import 'support/app_helpers.dart';
import 'support/lesson_helpers.dart';

/// The real course, once [works] is true.
class _BrokenContent implements ContentRepository {
  final _real = fileContent();
  bool works = false;

  @override
  Future<Syllabus> loadSyllabus() => _real.loadSyllabus();

  // Not an Error, which Riverpod would never try again by itself.
  @override
  Future<Unit> loadUnit(String unitId) async =>
      works ? _real.loadUnit(unitId) : throw PlatformException(code: 'broken');
}

void main() {
  for (final (page, loaded) in [('/', "Today's plan"), ('/road', 'A1')]) {
    testWidgets('$page says oops at once, and Try again works', (tester) async {
      final content = _BrokenContent();
      await openApp(tester, location: page, content: content);
      expect(find.text('Oups\u00A0!'), findsOneWidget);
      final pompon = tester.widget<Pompon>(find.byType(Pompon).first);
      expect(pompon.controller?.reaction, PomponReaction.oops);
      expect(pompon.controller?.state, PomponState.idle);

      content.works = true;
      await tap(tester, 'Try again');
      expect(find.text('Oups\u00A0!'), findsNothing);
      expect(find.textContaining(loaded), findsWidgets);
    });
  }
}
