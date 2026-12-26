import 'dart:async';

import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/widgets/pompon/pompon.dart';
import '../../core/widgets/pompon/pompon_orb.dart';
import '../../core/widgets/squishy_button.dart';

/// A test bench for the design system: every component and every Pompon state
/// in one place. Open it at /dev/components. Not linked from the app's menus.
class ComponentsScreen extends StatefulWidget {
  const ComponentsScreen({super.key});

  @override
  State<ComponentsScreen> createState() => _ComponentsScreenState();
}

class _ComponentsScreenState extends State<ComponentsScreen> {
  final _pompon = PomponController();
  Timer? _fakeVoice;
  int _tick = 0;

  @override
  void dispose() {
    _fakeVoice?.cancel();
    _pompon.dispose();
    super.dispose();
  }

  void _setState(PomponState s) {
    _fakeVoice?.cancel();
    _pompon.state = s;
    if (s == PomponState.speaking) {
      // Stand-in for real lip-sync: cycle mouth shapes and loudness so the
      // mouth and rings can be checked. Real lip-sync will come from audio.
      _fakeVoice = Timer.periodic(const Duration(milliseconds: 120), (_) {
        _tick++;
        _pompon.viseme = Visemes.all[1 + _tick % (Visemes.all.length - 1)];
        _pompon.loudness = 0.3 + 0.7 * ((_tick * 37) % 10) / 10;
      });
    } else {
      _pompon.loudness = 0;
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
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
              Center(child: PomponOrb(controller: _pompon, size: 270)),
              const SizedBox(height: AppSpace.lg),
              Wrap(
                spacing: AppSpace.sm,
                runSpacing: AppSpace.sm,
                alignment: WrapAlignment.center,
                children: [
                  for (final s in PomponState.values)
                    ChoiceChip(
                      label: Text(s.name),
                      selected: _pompon.state == s,
                      onSelected: (_) => _setState(s),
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
                      onPressed: () {
                        _fakeVoice?.cancel();
                        _pompon.state = PomponState.speaking;
                        _pompon.viseme = v;
                        setState(() {});
                      },
                    ),
                ],
              ),
              const SizedBox(height: AppSpace.xxl),
              Text('Buttons', style: AppText.heading2),
              const SizedBox(height: AppSpace.lg),
              SquishyButton(
                label: 'Continue',
                icon: Icons.arrow_forward_rounded,
                onPressed: () {},
              ),
              const SizedBox(height: AppSpace.md),
              SquishyButton(
                label: 'Try again',
                icon: Icons.replay_rounded,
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
                    icon: Icons.lightbulb_outline_rounded,
                    label: 'Get a hint',
                    onPressed: () {},
                  ),
                  const SizedBox(width: AppSpace.lg),
                  SquishyIconButton(
                    icon: Icons.mic_rounded,
                    label: 'Talk',
                    variant: SquishyVariant.primary,
                    size: 72,
                    onPressed: () {},
                  ),
                  const SizedBox(width: AppSpace.lg),
                  SquishyIconButton(
                    icon: Icons.call_end_rounded,
                    label: 'End session',
                    variant: SquishyVariant.coral,
                    onPressed: () {},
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
