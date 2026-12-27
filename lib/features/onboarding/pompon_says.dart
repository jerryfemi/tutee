import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/theme.dart';
import '../../core/widgets/pompon/pompon.dart';
import '../../core/widgets/pompon/pompon_orb.dart';
import '../../core/widgets/pompon/use_pompon_controller.dart';
import '../../core/widgets/speech_bubble.dart';

/// Pompon in his orb with a line above it.
class PomponSays extends HookWidget {
  const PomponSays(
    this.french,
    this.english, {
    super.key,
    required this.reaction,
    this.size = 220,
  });

  final String french;
  final String english;
  final PomponReaction reaction;
  final double size;

  @override
  Widget build(BuildContext context) {
    final pompon = usePomponController();
    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) pompon.reaction = reaction;
      });
      return null;
    }, [reaction]);

    return Column(
      children: [
        // As wide as what he says.
        IntrinsicWidth(child: SpeechBubble.line(french, english)),
        const SizedBox(height: AppSpace.md),
        ExcludeSemantics(child: PomponOrb(controller: pompon, size: size)),
      ],
    );
  }
}
