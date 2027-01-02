import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../app/theme.dart';
import '../../core/icons/app_icons.dart';
import '../../core/widgets/phrase_card.dart';
import '../../core/widgets/pompon/pompon.dart';
import '../../core/widgets/pompon/pompon_orb.dart';
import '../../core/widgets/pompon/use_pompon_controller.dart';
import '../../core/widgets/squishy_button.dart';
import '../../core/widgets/word_chip.dart';
import 'account_demo.dart';
import 'answer_pieces_demo.dart';
import 'choice_demo.dart';
import 'break_down_demo.dart';
import 'card_deck_demo.dart';
import 'finish_pieces_demo.dart';
import 'lesson_pieces_demo.dart';
import 'motion_demo.dart';
import 'opening_demo.dart';
import 'page_pieces_demo.dart';
import 'practice_pieces_demo.dart';
import 'real_download_demo.dart';
import 'reminders_demo.dart';
import 'review_pieces_demo.dart';
import 'road_demo.dart';
import 'rule_card_demo.dart';
import 'sheets_demo.dart';
import 'status_states_demo.dart';
import 'tab_bar_demo.dart';
import 'tour_demo.dart';
import 'waiting_demo.dart';
import 'sound_pieces_demo.dart';
import 'speech_check_demo.dart';

/// A test bench for the design system: every component and every Pompon state
/// in one place. Open it at /dev/components. Not linked from the app's menus.
class ComponentsScreen extends HookWidget {
  const ComponentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final pompon = usePomponController();
    useListenable(pompon); // keeps the selected state chip up to date

    // Stand-in for real lip-sync: cycles mouth shapes and loudness so the
    // mouth and rings can be checked. Real lip-sync will come from audio.
    final fakeVoice = useRef<Timer?>(null);
    useEffect(() => () => fakeVoice.value?.cancel(), const []);

    void show(PomponState state) {
      fakeVoice.value?.cancel();
      pompon.state = state;
      pompon.loudness = 0;
      if (state != PomponState.speaking) return;
      fakeVoice.value =
          Timer.periodic(const Duration(milliseconds: 120), (timer) {
        pompon.viseme = Visemes.all[1 + timer.tick % (Visemes.all.length - 1)];
        pompon.loudness = 0.3 + 0.7 * ((timer.tick * 37) % 10) / 10;
      });
    }

    void holdMouth(String viseme) {
      fakeVoice.value?.cancel();
      pompon.state = PomponState.speaking;
      pompon.viseme = viseme;
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Components')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: ListView(
            padding: const EdgeInsets.all(AppSpace.phoneGutter),
            children: [
              Text('Pompon', style: AppText.heading2),
              const SizedBox(height: AppSpace.lg),
              Center(child: PomponOrb(controller: pompon, size: 270)),
              const SizedBox(height: AppSpace.lg),
              Wrap(
                spacing: AppSpace.sm,
                runSpacing: AppSpace.sm,
                alignment: WrapAlignment.center,
                children: [
                  for (final s in PomponState.values)
                    ChoiceChip(
                      label: Text(s.name),
                      selected: pompon.state == s,
                      onSelected: (_) => show(s),
                      shape: const StadiumBorder(),
                    ),
                ],
              ),
              const SizedBox(height: AppSpace.md),
              Text('Reactions (they wait while he speaks)',
                  style: AppText.label),
              const SizedBox(height: AppSpace.sm),
              Wrap(
                spacing: AppSpace.sm,
                runSpacing: AppSpace.sm,
                children: [
                  for (final r in PomponReaction.values)
                    ChoiceChip(
                      label: Text(r.name),
                      selected: pompon.reaction == r,
                      onSelected: (_) => pompon.reaction = r,
                      shape: const StadiumBorder(),
                    ),
                ],
              ),
              const SizedBox(height: AppSpace.md),
              Text('Mouth shapes (tap one)', style: AppText.label),
              const SizedBox(height: AppSpace.sm),
              Wrap(
                spacing: AppSpace.xs,
                runSpacing: AppSpace.xs,
                children: [
                  for (final v in Visemes.all)
                    ActionChip(
                      label: Text(v),
                      shape: const StadiumBorder(),
                      onPressed: () => holdMouth(v),
                    ),
                ],
              ),
              const SizedBox(height: AppSpace.xxl),
              Text('Buttons', style: AppText.heading2),
              const SizedBox(height: AppSpace.lg),
              SquishyButton(
                label: 'Continue',
                icon: AppIcons.next,
                onPressed: () {},
              ),
              const SizedBox(height: AppSpace.md),
              SquishyButton(
                label: 'Try again',
                icon: AppIcons.replay,
                variant: SquishyVariant.coral,
                onPressed: () {},
              ),
              const SizedBox(height: AppSpace.md),
              SquishyButton(
                label: 'Skip this one',
                variant: SquishyVariant.soft,
                onPressed: () {},
              ),
              const SizedBox(height: AppSpace.md),
              const SquishyButton(label: 'Disabled', onPressed: null),
              const SizedBox(height: AppSpace.xl),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SquishyIconButton(
                    icon: AppIcons.hint,
                    label: 'Get a hint',
                    onPressed: () {},
                  ),
                  const SizedBox(width: AppSpace.lg),
                  SquishyIconButton(
                    icon: AppIcons.mic,
                    label: 'Talk',
                    variant: SquishyVariant.primary,
                    size: 72,
                    onPressed: () {},
                  ),
                  const SizedBox(width: AppSpace.lg),
                  SquishyIconButton(
                    icon: AppIcons.endCall,
                    label: 'End session',
                    variant: SquishyVariant.coral,
                    onPressed: () {},
                  ),
                ],
              ),
              const SizedBox(height: AppSpace.xxl),
              Text('Phrase card', style: AppText.heading2),
              const SizedBox(height: AppSpace.md),
              const PhraseCard(
                french: "Je m'appelle Ada.",
                pronunciation: 'zhuh mah-pell ah-dah',
                english: 'My name is Ada.',
                audioAsset: 'assets/audio/a1/u01/je_mappelle_ada.mp3',
              ),
              const SizedBox(height: AppSpace.md),
              const PhraseCard(
                label: 'Listen',
                french: "Pour moi, du poulet avec des légumes, s'il vous plaît.",
                audioAsset:
                    'assets/audio/a1/u07/pour_moi_du_poulet_avec_des_legumes_sil_vous_plait.mp3',
              ),
              const SizedBox(height: AppSpace.xxl),
              Text('Word chips', style: AppText.heading2),
              const SizedBox(height: AppSpace.md),
              const Wrap(
                spacing: AppSpace.sm,
                runSpacing: AppSpace.sm,
                children: [
                  WordChip('Je', state: WordChipState.good),
                  WordChip("m'appelle", state: WordChipState.retry),
                  WordChip('Ada'),
                ],
              ),
              const SizedBox(height: AppSpace.xxl),
              Text('Answer pieces', style: AppText.heading2),
              const SizedBox(height: AppSpace.md),
              const AnswerPiecesDemo(),
              const SizedBox(height: AppSpace.xxl),
              Text('Movement', style: AppText.heading2),
              const SizedBox(height: AppSpace.md),
              const MotionDemo(),
              const SizedBox(height: AppSpace.md),
              const CardDeckDemo(),
              const SizedBox(height: AppSpace.xxl),
              Text('Lesson pieces', style: AppText.heading2),
              const SizedBox(height: AppSpace.md),
              const LessonPiecesDemo(),
              const SizedBox(height: AppSpace.xxl),
              Text('Break it down', style: AppText.heading2),
              const SizedBox(height: AppSpace.md),
              const BreakDownDemo(),
              const SizedBox(height: AppSpace.xxl),
              Text('Sound stops', style: AppText.heading2),
              const SizedBox(height: AppSpace.md),
              const SoundPiecesDemo(),
              const SizedBox(height: AppSpace.xxl),
              Text('Grammar rules', style: AppText.heading2),
              const SizedBox(height: AppSpace.md),
              const RuleCardDemo(),
              const SizedBox(height: AppSpace.xxl),
              Text('Speech checking', style: AppText.heading2),
              const SizedBox(height: AppSpace.md),
              const SpeechCheckDemo(),
              const SizedBox(height: AppSpace.xxl),
              Text('After a lesson', style: AppText.heading2),
              const SizedBox(height: AppSpace.md),
              const FinishPiecesDemo(),
              const SizedBox(height: AppSpace.xxl),
              Text('Page pieces', style: AppText.heading2),
              const SizedBox(height: AppSpace.md),
              const PagePiecesDemo(),
              const SizedBox(height: AppSpace.xxl),
              Text('Choices', style: AppText.heading2),
              const SizedBox(height: AppSpace.md),
              const ChoiceDemo(),
              const SizedBox(height: AppSpace.xxl),
              Text('Reminders', style: AppText.heading2),
              const SizedBox(height: AppSpace.md),
              const RemindersDemo(),
              const SizedBox(height: AppSpace.xxl),
              Text('Sheets', style: AppText.heading2),
              const SizedBox(height: AppSpace.md),
              const SheetsDemo(),
              const SizedBox(height: AppSpace.xxl),
              Text('Account pages', style: AppText.heading2),
              const SizedBox(height: AppSpace.md),
              const AccountDemo(),
              const SizedBox(height: AppSpace.xxl),
              Text('Practice', style: AppText.heading2),
              const SizedBox(height: AppSpace.md),
              const PracticePiecesDemo(),
              const SizedBox(height: AppSpace.xxl),
              Text('Review', style: AppText.heading2),
              const SizedBox(height: AppSpace.md),
              const ReviewPiecesDemo(),
              const SizedBox(height: AppSpace.xxl),
              Text('Tab bar', style: AppText.heading2),
              const SizedBox(height: AppSpace.md),
              const TabBarDemo(),
              const SizedBox(height: AppSpace.xxl),
              Text('Tour', style: AppText.heading2),
              const SizedBox(height: AppSpace.md),
              const TourDemo(),
              const SizedBox(height: AppSpace.xxl),
              Text('Road', style: AppText.heading2),
              const SizedBox(height: AppSpace.md),
              const RoadDemo(),
              const SizedBox(height: AppSpace.xxl),
              Text('Opening screen', style: AppText.heading2),
              const SizedBox(height: AppSpace.md),
              const OpeningDemo(),
              const SizedBox(height: AppSpace.xxl),
              Text('Waiting and errors', style: AppText.heading2),
              const SizedBox(height: AppSpace.md),
              const StatusStatesDemo(),
              const SizedBox(height: AppSpace.xxl),
              Text('Waiting for a download', style: AppText.heading2),
              const SizedBox(height: AppSpace.md),
              const WaitingDemo(),
              const SizedBox(height: AppSpace.md),
              const RealDownloadDemo(),
              const SizedBox(height: AppSpace.xxl),
              Text('Icons', style: AppText.heading2),
              const SizedBox(height: AppSpace.md),
              Text('Solid: buttons, lists, chips', style: AppText.label),
              const SizedBox(height: AppSpace.sm),
              Wrap(
                spacing: AppSpace.lg,
                runSpacing: AppSpace.lg,
                children: [
                  for (final icon in AppIcons.values)
                    Tooltip(
                      message: icon.name,
                      child: AppIcon(icon, color: AppColors.primaryText),
                    ),
                ],
              ),
              const SizedBox(height: AppSpace.xl),
              Text('Two-tone: 40px and larger', style: AppText.label),
              const SizedBox(height: AppSpace.sm),
              Wrap(
                spacing: AppSpace.lg,
                runSpacing: AppSpace.lg,
                children: [
                  for (final icon in AppIcons.values)
                    Tooltip(
                      message: icon.name,
                      child: AppIcon.duotone(icon,
                          size: 48, color: AppColors.primaryText),
                    ),
                ],
              ),
              const SizedBox(height: AppSpace.xxl),
              Text('Type', style: AppText.heading2),
              const SizedBox(height: AppSpace.md),
              Text('Heading 1', style: AppText.heading1),
              Text('Bonjour ! Ça va ?', style: AppText.frenchLine),
              Text('Title, Nunito 800', style: AppText.title),
              Text('Body text is Nunito 600 at 18px for easy reading.',
                  style: AppText.body),
              Text('Caption, muted',
                  style: AppText.caption.copyWith(color: AppColors.textMuted)),
              const SizedBox(height: AppSpace.xxxl),
            ],
          ),
        ),
      ),
    );
  }
}
