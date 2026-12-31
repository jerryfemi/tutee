import 'package:flutter/material.dart';

import '../../../app/theme.dart';
import '../../../core/text/french_text.dart';
import '../../../data/models/models.dart';

/// A word with the part that is being heard lit up.
/// Belongs on [AppColors.primary].
class LitWord extends StatelessWidget {
  const LitWord(
    this.french, {
    super.key,
    required this.parts,
    required this.isLit,
  });

  final String french;
  final List<Syllable> parts;
  final bool Function(int part) isLit;

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Text.rich(
        TextSpan(
          locale: const Locale('fr', 'FR'),
          children: [
            for (final (i, piece) in cutInParts(
              french.withFrenchSpacing,
              parts,
            ).indexed)
              TextSpan(
                text: piece,
                style: TextStyle(
                  color: isLit(i) ? AppColors.onPrimary : AppColors.orbOuter,
                ),
              ),
          ],
        ),
        style: AppText.bigWord,
        softWrap: false,
      ),
    );
  }
}

/// [french] cut where its [parts] meet. Spaces and marks stay with the part
/// before them.
List<String> cutInParts(String french, List<Syllable> parts) {
  final pieces = <String>[];
  var from = 0;
  for (final part in parts.take(parts.length - 1)) {
    var left = _letters(part.text).length;
    var to = from;
    while (to < french.length && left > 0) {
      left -= _letters(french[to++]).length;
    }
    while (to < french.length && _letters(french[to]).isEmpty) {
      to++;
    }
    pieces.add(french.substring(from, to));
    from = to;
  }
  return [...pieces, french.substring(from)];
}

/// Without spaces, hyphens, apostrophes and other marks.
String _letters(String text) =>
    text.replaceAll(RegExp(r"[^\p{L}]", unicode: true), '');
