import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/widgets/app_sheet.dart';
import '../../core/widgets/squishy_button.dart';

/// The people whose work is in the app. Their licences ask for this.
Future<void> showCreditsSheet(BuildContext context) => showAppSheet<void>(
  context,
  builder: (context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Text('Credits', style: AppText.heading2, textAlign: TextAlign.center),
      for (final (title, text) in _credits) ...[
        const SizedBox(height: AppSpace.lg),
        Text(title, style: AppText.title),
        Text(text, style: AppText.note.copyWith(color: AppColors.textMuted)),
      ],
      const SizedBox(height: AppSpace.xl),
      SquishyButton(label: 'Close', onPressed: () => Navigator.pop(context)),
    ],
  ),
);

const _credits = [
  (
    'Pompon',
    'Based on "Lip Sync/Visemes" by ElmerVergara, licensed under CC BY 4.0. '
        'We added his reactions and show him without the background and '
        'letters. The app icon is our own drawing of him, in a sailor cap.\n'
        'rive.app/marketplace/28687-54254-lip-syncvisemes\n'
        'creativecommons.org/licenses/by/4.0',
  ),
  (
    "Pompon's voice",
    'Made with Kyutai TTS 1.6B by Kyutai, licensed under CC BY 4.0. The voice '
        'is "Fabieng", recorded by Kyutai. We trimmed the recordings and '
        'evened out how loud they are.\nhuggingface.co/kyutai/tts-1.6b-en_fr\n'
        'creativecommons.org/licenses/by/4.0',
  ),
  (
    'Icons',
    'Solar by 480 Design, licensed under CC BY 4.0. Some lines were made '
        'thicker.\ncreativecommons.org/licenses/by/4.0',
  ),
  (
    'Letters',
    'Fredoka by the Fredoka Project Authors and Nunito by the Nunito Project '
        'Authors, both under the SIL Open Font License 1.1.\n'
        'openfontlicense.org',
  ),
];
