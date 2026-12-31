# Design

The working rules for building UI. The full guide is `tutee-design-guide-v2.md` in the Tutee project on claude.ai. Exact values are in `lib/app/theme/tokens.dart`.

**Feeling:** playful, bright and soft, like chatting with a funny friend at a café. The look is the same on every platform.

## Rules
- **Round everything.** No sharp corners.
- **Pressable things sit on a solid darker edge** and squish down when pressed. Use `SquishyPressable`, `SquishyButton` or `SquishyIconButton`. Never a blurry shadow.
- **One strong colour block per screen.** Sky-white background, white cards.
- **Sentence case.** No all-caps.
- **Fredoka** for headings, buttons and French lines. **Nunito** for reading. Nothing under 12px, and reading text at least 14px.
- **French first,** with the English smaller and muted underneath.
- **Write "practice" everywhere,** also as a verb ("Practice verbs", "Stop practicing?"). Mixing it with "practise" looked like a mistake.
- **Mobile first,** designed at 390 x 844. Touch targets are at least 44 x 44.

## Colour
| Colour | Means |
|---|---|
| Cobalt | Main action, the learner |
| Coral | Try again, end call |
| Mint | Correct |

- Coral buttons carry dark text. White on coral fails contrast.
- Never show right or wrong by colour alone. Add an icon.
- No yellow, except in confetti. Pompon's purple is never a UI colour.

## Lessons
- **Pompon asks, the thumb answers.** His question is in a speech bubble at the top, and the answers sit in a white sheet at the bottom. `DrillLayout` does this for every drill.
- **Beside each other on a wide screen.** `StageAndPanel` puts what there is to look at on the left and the white panel on the right, as a card. An upright tablet keeps the phone's arrangement, with answers at most 560 wide. It also does the intro, new words, speaking and every celebration. The welcome uses `TwoHalves`, without a panel.
- **Blue screens** are for meeting a word and for Word flash. A new word is a white card on top of a deck, and the words still to come wait behind it.
- **Feedback** appears under the answers with the Next button. Above the panel, Pompon steps aside to make room, as he does for the keyboard when the answer is typed. Beside it he stays.
- **Break it down** opens from a new word, on blue. One tile for each part, the part being played lit, silent letters pale, and one tip at a time. It is an extra: no score, and closing it goes back to the word.
- **A sound stop** looks like a lesson. Its sound card is a word card with numbered steps for the mouth. After `soundAlike`, each option shows its meaning and has its own play button.
- **The progress bar has one part per phase** of the lesson.
- **No lesson stops halfway,** not even the first one.
- **After a lesson:** blue with confetti for the lesson, then coral for the streak, once a day. Coming back after a break is calm: soft cobalt, a wave, and never a word about missed days.
- **When Pompon speaks, his mouth moves.** A Pompon on a screen with French sound uses `useLipSync`. After replacing a recording, run `tool/voice/time_mouths.dart`. He never mouths along to the learner's recording.
- **Speaking:** the learner compares their take with Pompon's and decides. Until speech is checked, never call it right or wrong. Once it is, each word is clear or "try again", and Pompon is happy or encouraging, never sad. The mic button is coral only while it records.
- **A play button turns into a stop button** while its own sound plays, also when it started by itself. Use `SpeakerButton`, `ListenButton` or `SoundLink`, or `SoundBuilder` for one with its own look.
- New words and listening drills play by themselves, and can be played slower.

## Main screens
- **`AppPage`** scrolls and uses the room it has: its side cards stand beside the main part, or below it. **`PhonePage`** keeps a phone's shape, for screens without a wide design yet. A page that opens scrolled, like the Road, keeps its title in place (`headerStays`), so it never ends up under a phone's camera.
- **`PinnedPage`** is for a list that belongs to one thing, such as a level and its units. On a wide screen that thing and its main button stay on the left while the list scrolls on the right. On a phone and an upright tablet it is one column. Levels, units and Practice use it.
- **Sizes** come from `ScreenSize`: phone, tablet or desktop. Only big pieces ask for it. Smaller ones use a `LayoutBuilder`.
- **`AppSideBar`** replaces the tab bar from tablet up: slim with labels under the icons, or full on a desktop. Lessons and the welcome hide both.
- **The opening screen** is blue. Pompon runs in and "tutee" pops up behind him, he leaps back and lands on it so the letters ripple, then he hops off to his own place on the page that opens (`PomponLanding`). 2.3 seconds, once per start, and a tap skips it. With "reduce motion" on he stands on the name and waves. The phone's launch screen before it is the same blue.
- **The road** runs up a phone and across a wide screen.
- **`HeroCard`** is the one strong block of colour, with the main button in it.
- **`RowTile`** is every list row. It lies flat: only buttons sit on an edge. Mint when done, muted when not open yet.
- **The tab bar** floats. The open tab stands on a round blue button that springs across. Pages scroll under it and end above it.
- **The tour** comes right after the welcome. It dims the page and leaves the tabs bright. Pompon's bubble points at one tab at a time, which lights up without opening. It can be skipped, and ends on the lit lesson card: "Start here".
- **Practice** has Pompon's pick of the day in the blue card, then everything else as `PracticeTile`s: on an edge, because they are buttons. A locked one lies flat, and says what opens it when pressed.
- **`Celebration`** is the blue end screen of a lesson, a practice or a review. Confetti is for lessons only.
- **Sheets** go through `showAppSheet`.
- **`showGrowingPanel`** is for something that belongs to one round button, such as Pompon's week. The button grows into the panel, and its close button sits where the button was.
- **Pompon's week** shows all seven days. One is open: it swells, turns blue, and has Pompon and a Start button. Any day's theme can be started today.
- **Questions about the learner** use `ChoiceRow` and `ChoiceTile`: blue when chosen, never right or wrong. `OptionTile` is for drills.
- **Settings** pages use `SettingsPage`. A row that turns something on has an `AppSwitch`, and the whole row can be tapped.
- **Pages that ask for something** use `FormPage`: the buttons stand at the bottom, by the thumb.
- **Only ask or show what works.** Leave a setting out until it does something, and a question until its answer changes something.
- **Times are guesses:** say "about", and only for the next level. Never promise a date for a far-off goal such as B2.

## Icons
Solar, through `AppIcons`. Solid for controls. Two-tone only at 40px and larger. No emoji.

## Pompon
- His orb shows his state (idle, listening, thinking, speaking). No status text pills.
- Do not recolour him or put him on a busy background.
- His reactions say how he feels about what just happened:

| Reaction | When |
|---|---|
| Wave | Hello: Home, the start of a call, coming back after a break |
| Happy | A right answer, a finished lesson, the streak, a good choice |
| Sad | The learner may leave: a lesson, a call, their account. Never for a wrong answer |
| Oops | Something failed on our side |
| Offline | No connection |
| Splash | Not used now: the opening screen moves all of him instead |


## App icon
Pompon in a French sailor cap, whose red ball is a "pompon", on soft blue `#C9D5FF`. The cap is for the icon only. The drawings are in `tool/app_icon/`, and `flutter_launcher_icons.yaml` says how to make every size again. After running it, undo its change to `ios/Runner.xcodeproj`: version 0.14.4 breaks a setting there.

## Waiting, empty and error
- Anything that loads goes through `AsyncView`. It shows Pompon while it loads, when it fails, and when there is nothing in it.
- Nothing shows for the first 300 ms, so quick loads don't flicker.
- A short French line, one plain sentence in English, and at most one button.
- Never show a technical error to a learner. It goes to the console.
- **Waiting for a download** has its own full screens in `features/waiting`: a new level (blue, Pompon hops along the road as far as the download is), a unit (his orb's ring fills up), no internet, and waiting for Wi-Fi. The last two have one button and one quiet link. They show real progress, never a pretend one. `UnitAudioGate` picks the right one.

## Keyboard focus
- A 3px ink-blue ring, 2px outside the control, only when the keyboard is in use.
- `SquishyPressable` and the stock buttons already have it. Wrap other tappable things, such as list rows, in `FocusRing`.

## Motion
Motion explains what happened. With "reduce motion" on, use a fade or no movement.
- **Use the pieces in `core/widgets/motion/`** before writing an animation. Their speeds are in `AppMotion`.
- **`Flight`:** something that goes to a new place travels there, inside a `FlightArea`. Word tiles fly into the sentence and back, and a right answer flies into the gap. `FlightStart` marks where a copy leaves from.
- **`Hop`:** Pompon jumps at a right answer, once it is in its place. **`Nudge`:** the small shake of an answer that isn't the one. Pompon never reacts to a miss.
- **`CardDeck`:** new words and reviews. "Got it" tosses a card to the left, a remembered review goes to the right, and "Again" slides back under the pile, because it returns.
- **`Arrive`:** something new comes in with a short slide and fade, such as the next question and its answers. Pompon stays where he is. Only what is new moves in: the old question is simply gone.
- **`GrowingPage`:** only for a level on the Road. It grows out of the circle that was tapped, and folds back into it. Every other page, lessons too, changes the phone's usual way: on every tap it was too much.
- **On the Road** Pompon walks from where he was last seen, with small jumps. He only celebrates a new level.
- **`Crowd`:** the words of a new lesson come out from behind Pompon and stand around him. Up to six, and tapping one opens it. `CountUp` counts the results. This is seen once, so it may take a second.
- **On Home** a finished row gets its tick with a `Pop`, then its flame flies into the streak and the number goes up. Once a day at most.
- **Pompon is one character.** In a tab he is a `TabPompon`, and runs from his place in one tab to his place in the next. On Me he dives behind the tab bar.
- **Nobody waits for motion.** A tap counts at once, and the movement follows it. Most take about a third of a second.
- **One thing leads,** and the details come a moment later. No long spins, no text that writes itself.

## Avoid
Red Xs, gradients, glass effects, grey boxes in a grid, stock Material widgets showing through.
