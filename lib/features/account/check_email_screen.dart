import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/theme.dart';
import '../../core/widgets/bottom_panel.dart';
import '../../core/widgets/fill_or_scroll.dart';
import '../../core/widgets/pompon/pompon.dart';
import '../../core/widgets/pompon/standing_pompon.dart';
import '../../core/widgets/size_to_space.dart';
import '../../core/widgets/speech_bubble.dart';
import '../../core/widgets/squishy_button.dart';
import '../../core/widgets/text_link.dart';

/// The link is on its way to [email].
class CheckEmailScreen extends StatelessWidget {
  const CheckEmailScreen({
    super.key,
    required this.email,
    required this.onAgain,
  });

  final String email;

  /// Sends another link.
  final VoidCallback onAgain;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primarySoft,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppLayout.lesson),
          child: FillOrScroll(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: SafeArea(
                    bottom: false,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpace.xxl,
                        AppSpace.phoneGutter,
                        AppSpace.xxl,
                        0,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          SpeechBubble.line(
                            'Regarde tes mails !',
                            'Check your inbox!',
                          ),
                          // Room for his hair when he jumps for joy.
                          const SizedBox(height: AppSpace.xxxl),
                          SizeToSpace(
                            min: 120,
                            max: 240,
                            builder: (height) => ExcludeSemantics(
                              child: StandingPompon(
                                height: height,
                                reaction: PomponReaction.happy,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                BottomPanel(
                  child: SafeArea(
                    top: false,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text('Check your email', style: AppText.heading2),
                        const SizedBox(height: AppSpace.xs),
                        Text(
                          'We sent a link to $email. Open it to choose a new '
                          'password.',
                          style: AppText.note.copyWith(
                            color: AppColors.textMuted,
                          ),
                        ),
                        const SizedBox(height: AppSpace.lg),
                        SquishyButton(
                          label: 'Back to log in',
                          onPressed: () => context.go('/log-in'),
                        ),
                        TextLink('Send it again', onPressed: onAgain),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
