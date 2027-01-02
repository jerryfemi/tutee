# Tutee: build plan

A French learning app with **Pompon**, an animated tutor you talk to out loud. It takes a complete beginner from A1 to B2, with C1 and C2 later.

- **Platforms:** web, iOS (App Store) and Android (Play Store), from one Flutter codebase.
- **Look:** Tutee's own playful "Bleu Paris" style, the **same on every platform**. Not Material, not Cupertino.
- **What to teach and how:** see [`CURRICULUM.md`](CURRICULUM.md) (drill catalogue, lesson and unit structure, every level, side tracks, ideas inbox).
- **Design source of truth:** the Tutee project's design guide (v2) and `tutee-design-tokens.json`, matching the Figma file "Tutee — App design".

---

## 1. Decisions so far

| Area | Decision |
|---|---|
| App | Flutter (Dart), one codebase for web, iOS and Android |
| State | Riverpod 3 with hooks (`hooks_riverpod`, `flutter_hooks`) and `@riverpod` code generation |
| Models | Freezed + json_serializable for lesson content and screen state. Serverpod's generated models for accounts, saved progress and limits |
| Navigation | go_router (real URLs on web) |
| Look | Bleu Paris tokens: cobalt, coral, mint on sky white. Fredoka + Nunito. Squishy buttons on a solid edge. Same on every platform |
| Icons | Solar by 480 Design (CC BY 4.0, credit required). Solid everywhere, two-tone at 40px and larger. Copied in one by one, no icon package |
| Mascot | Pompon, animated with Rive (`assets/rive/pompon.riv`, state machine "State Machine 1", properties `talkPoseBool`, `visemes` and `reaction`). `tool/pompon/` adds the reactions to the file and makes his mouth quick enough for speech, without the Rive editor. His orb rings show his state; no status text pills |
| Lesson content | JSON files bundled in `assets/content/`, so it works offline and needs no database |
| Pronunciation audio | Pre-generated MP3s in `assets/audio/`, in Pompon's voice. Never the phone's or browser's own voice, decided 2026-12-31. A line without a recording is silent |
| App size | At most 100 MB to download from the store. A1's audio ships in the app. From A2, audio downloads ahead in the background and stays on the phone. See "App size and downloads" below |
| Live conversation | Gemini Live API, real-time two-way speech. The app connects with a short-lived token from our backend |
| Speech checking | In lessons, the phone's own speech recognition checks that the right words were said, not the accent. The default for free and Premium learners, decided 2027-01-01. Intonation is compared on the device, for free |
| Backend | **Serverpod** (Dart), added in Phase 6. Free to develop locally; $5/month Serverpod Cloud Starter once online, $20 Growth for real traffic, custom domain and scheduled jobs |
| Cost control | Live-minute limits for each user, a day and a month, set by tier (free / paid), enforced by the backend. See 7.0 |
| Not used | Firebase (removed), platform-adaptive widgets (not needed: the look is custom) |

### App size and downloads

Agreed with Oyindamola on 2026-12-30 and 2026-12-31. The downloads themselves are not built yet: see steps 5.2b and 6.6. Lines marked *Proposed* wait for their yes.

**The target is 100 MB to download from the store.** Earlier limits were 90 MB on Android and 150 MB on iPhone. The Android estimate below is under all of them.

| What | In the app | Downloaded |
|---|---|---|
| Lesson text, every level | Yes, as today | |
| A1 audio | Yes, so A1 always works offline | |
| A2 to C2 audio | | Ahead of the learner, in the background. It stays on the phone |
| Story text | Yes | |
| Story audio | Two or three A1 stories (*Claude's suggestion*) | When the learner opens the story. It stays on the phone |
| Our own podcast episodes | | Once, then it stays on the phone |
| Other people's podcasts | | Never. They stream from the show's own servers, so they need internet. Ask each show for permission first |

- **Only Pompon's voice.** Never the phone's or browser's own voice. When a recording isn't on the phone, the app fetches it or says why it can't.
- **Most learners should never wait.** The first units of the next level download while the learner finishes this one. *Proposed: keep the next two units ready, starting two units before the level ends.*
- **Going to the next level** can be tapped at any time. If its audio isn't there yet, Pompon prepares it on a waiting screen. This needs internet.
- ***Proposed:* the waiting screen fetches only the first unit,** then opens it. The rest carries on in the background.
- **Download on mobile data too,** because a unit is only about 1 to 1.5 MB. Settings gets a switch, "Only on Wi-Fi", which is off at first. *Agreed 2026-12-31.*
- **Where the files live:** on GitHub for now, beside the web version. *Oyindamola, 2026-12-31.* It is free, but GitHub doesn't allow it for an online business, and asks to stay under 100 GB a month. **So they must move before the app charges money.** To where is open:
  - Oyindamola's idea is Serverpod, with the rest of the backend. Its cloud storage came out much dearer: about $60 a month for 1,000 learners and $6,100 for 100,000.
  - Cloudflare R2 came out cheapest: $0 and about $290, plus about $11 a year for our own web address. *Prices of 2026-12-31. Check them again before choosing.*
- **Why download instead of stream:** a replay costs us nothing and works offline. Someone who stops early never downloads the later units.
- **Stories and podcasts are drawn, but not approved for building.** This only settles how their files reach the phone.
- **Remind Oyindamola** about "Later: stories and podcasts" (section 3) before any work on either starts. They asked to be reminded.

**What the learner sees when audio is missing.** Approved by Oyindamola on 2026-12-31: [Tutee waiting screens](https://claude.ai/artifact/6LMbyBqAei8D3Qv4cjJX65). Built in `lib/features/waiting`, and on the test bench until the downloads exist

| When | Pompon | Words | Button |
|---|---|---|---|
| Going to a new level | Runs along the road from A1 to A2 as it downloads | *On prépare le niveau A2…* "Preparing your new level." | Close |
| Opening a unit that is still downloading | In his orb, whose ring fills up as it downloads | *Un instant…* "Pompon is setting things up." | Close |
| No internet | Offline | *Pas de connexion* "You're not connected to the internet. This unit carries on by itself when you're back online." | Try again, or go to finished lessons |
| "Only on Wi-Fi" is on, and there is no Wi-Fi | Offline | *On attend le Wi-Fi…* "You chose to download only on Wi-Fi. This unit is about 1.4 MB." | Use mobile data this once, or go to finished lessons |
| Something failed on our side | Oops, as today | *Oups !* "This didn't load." | Try again |

**Sizes**

| Part | Size | How we know |
|---|---|---|
| A1 audio in the livelier voice, with examples | 11.5 MB, so 0.8 to 1.3 MB a unit | Measured on 2026-12-31, on the branch of PR 67 |
| The A1 lines that still have no recording (5.2b) | 3 to 4 MB | Estimate |
| Android download for one phone, with A1 in the earlier voice | about 24 MB | Measured from the Android build of 2026-12-30 |
| Serverpod, sign-in and payments | 2 to 5 MB | Estimate |
| Live calls | 3 to 10 MB | Estimate |
| Android download with all of the above | 35 to 50 MB | Estimate |
| iPhone download | Not known | No iPhone build has been measured |
| Audio for one short story | 1 to 2 MB | Estimate |

The test APK is much bigger (96 MB) because it carries three phone types in one file. The Play Store sends each phone only its own.

---

## 2. Architecture

```
lib/
  main.dart                 Starts Rive, then the app (backend client added in Phase 6)
  app/
    app.dart                MaterialApp.router with the Tutee theme
    router.dart             All routes, including /dev/components
    providers.dart          @riverpod providers: repositories, content, progress
    reminder_providers.dart Plans the reminders again when something changes them
    now_provider.dart       The time, refreshed when the app is opened again
    practice_providers.dart What the learner can choose to practise
    course_providers.dart   Written units, and the lesson to do next
    theme.dart              ThemeData built from the tokens
    theme/screen_size.dart  Phone, tablet or desktop: the only place that decides
    theme/tokens.dart       Colours, radius, spacing, motion, shadows (from the token file)
    theme/typography.dart   Fredoka and Nunito text styles
  core/
    icons/app_icons.dart          AppIcons (every icon by name) and the AppIcon widget
    services/audio_service.dart   Plays Pompon's recordings and the learner's own.
                                  `speaking` says what Pompon is saying right now,
                                  `playing` which sound is on, for the play buttons
    services/sound.dart           What a play button plays: a French line or a recording
    lip_sync/use_lip_sync.dart    Hook: moves a Pompon's mouth with `speaking`
    lip_sync/                     Mouth shapes from French spelling, and when each is heard
    services/recording_service.dart  Records the learner; nothing leaves the device
    services/notification_service.dart  Reminders, shown by the phone itself
    services/speech_checker.dart  What will mark each spoken word (5.4)
    widgets/squishy_button.dart   SquishyPressable, SquishyButton, SquishyIconButton
    widgets/pompon/pompon.dart    Pompon (Rive)
    widgets/pompon/pompon_controller.dart  PomponController, his reactions, mouth-shape names
    widgets/pompon/pompon_orb.dart  Pompon inside his state rings
    widgets/pompon/standing_pompon.dart  Pompon without his orb, standing on a sheet
    widgets/pompon/use_pompon_controller.dart  Hook: a controller that disposes itself
    widgets/motion/               Things that move: Flight (and FlightArea), Hop, Nudge
    widgets/                      PhraseCard, WordChip, OptionTile, WordTile, FrenchTextField,
                                  FeedbackPanel, PopIn, AsyncView, StatusView, FocusRing,
                                  SoundBuilder, SpeakerButton, ListenButton, SoundLink,
                                  LessonProgressBar, SpeechBubble, WordPickTile,
                                  TextLink, showAppSheet, showConfirmSheet, PhonePage, ChoiceRow, ChoiceTile,
                                  AppSwitch, showWordSheet, showMicHelp, PomponSays,
                                  FormPage, Wordmark,
                                  HeroCard, RowTile, RowBadge, PageHeader, Tag,
                                  showNotYetSheet, AppPage, PinnedPage, AppTabBar, AppSideBar,
                                  BottomPanel,
                                  Celebration, ExampleCard
    text/french_text.dart         Non-breaking spaces before ? ! : ;
    text/time_text.dart           Minutes in words, and guesses like "about 3 months"
  data/
    models/                 Freezed: Syllabus, Unit, Lesson, LessonItem, RoleplayScenario,
                            Exercise (one class per drill type),
                            VocabCard (+ SrsState), UserProgress, LessonRun,
                            LearnerPlan, LearnerSettings, Reminders
    repositories/           Content (from assets) and progress (local now, backend later)
  domain/
    srs/sm2.dart            Spaced-repetition scheduling (tested)
    srs/due_cards.dart      What to review now, and when more comes
    srs/review_session.dart One sitting of reviews
    srs/lesson_cards.dart   Turns a finished lesson into review cards
    course/                 The next lesson, what lessons are called, the tip for
                            a part of a word, the learner's
                            place on the road, and how long lessons and the next
                            level take
    practice/               What can be practised, Pompon's pick, and one session
    today_plan.dart         What is on today's plan
    reminder_plan.dart      Which reminders to send, and when
    account_rules.dart      What an email and a password need
    streak.dart             Which streak screen a day of study gets, if any
    drills/                 The logic of a drill, without its screen: MatchRound,
                            SpeedRound, SentenceBuild, and mix (shuffling)
  features/
    opening/                      The opening screen, over the app once per start
    tour/                         The first look around, over the tabs
    shell/                        The four tabs around their screens, or the sidebar
    onboarding/                   The welcome, one file per step
    plan/                         The learner's goal and minutes a day
    settings/                     The Me tab for now, and its pages
    reminders/                    Which reminders to get, and what they say
    account/                      Sign up and log in pages (look only) and their sheets
    practice/                     The Practice tab, its sheets, and one practice
    home/ road/ unit/ lesson/ streak/ tutor/ review/
    dev/components_screen.dart    Test bench for components and Pompon's states

assets/
  content/                  syllabus.json + one JSON file per unit
  audio/<level>/<unit>/     Pre-generated pronunciation audio
  rive/pompon.riv           Pompon
  icons/solid, icons/duotone  One SVG per icon in each style
  fonts/                    Fredoka and Nunito

docs/
  PLAN.md                   This file: what to build, in what order
  CURRICULUM.md             What to teach, in what form
  PRODUCT.md                Who it is for, principles, what must always work
  DESIGN.md                 Short design rules for building UI
CLAUDE.md                   Where an AI agent starts: what to read, what "done" means
```

**Rules that keep it tidy**
- **Every colour, size and duration comes from `app/theme/tokens.dart`.** No hex values in screens.
- **Components first, then screens.** Screens are built from shared widgets in `core/widgets/`.
- **Content is data.** New units are JSON files; no Dart changes needed.
- **Screens never talk to storage directly.** They go through repositories, so moving progress to the backend changes one file.
- **The tutor's behaviour lives in `TutorPromptBuilder`.**
- **Hooks for anything with setup and cleanup** (controllers, animations, timers): `HookWidget`, or `HookConsumerWidget` when it also reads providers. Plain `ConsumerWidget` / `StatelessWidget` when there is nothing to clean up. Pompon's Rive loader is the exception: it stays a StatefulWidget because it owns several native objects.
- **Write providers with `@riverpod`.** Use `@Riverpod(keepAlive: true)` only for things that must outlive a screen.
- **Never edit `*.g.dart` or `*.freezed.dart`.** They are rewritten by build_runner.
- **No `await` inside a `for` in a list, set or map.** Debug builds for the web compile it wrongly. Collect the futures and use `Future.wait`.
- **"Try again" reloads what failed,** not only the screen's own provider: `reloadCourse` for anything made from the course. Providers don't retry by themselves (`noAutomaticRetry`); look at that again when the backend comes (Phase 6).

---

## 3. Implementation steps

Work from top to bottom, one step at a time. A step is finished when its "Done when" is true; then tick it.
**Next step: 5.5. The chat bubble.** (5.4 is waiting for a yes to its new package. 3.8 is waiting for a real beginner. 3.1 is written; a French speaker must check it before real learners use it)

### Phase 1: Foundation (done)
- [x] Architecture, models, repositories, router, syllabus outline A1-C2, A1 Unit 1 sample, review scheduler with tests, tutor instructions, French voice fallback

### Phase 2: Design system and code setup (done)
Done: colours, type, theme, squishy buttons, Pompon and his orb, test bench at `/dev/components`, hooks, `@riverpod`, Freezed.

Only what Lesson 1 needs is built here. Other components are built in the phase that first uses them.

- [x] **2.1 Icons and fonts.** Solar icons replace Material icons: solid for controls, two-tone at 40px and larger. Only the icons we use are in the project (`assets/icons/`), named in `core/icons/app_icons.dart`. Fredoka and Nunito are bundled in `assets/fonts/`.
- [x] **2.2 Phrase card and word chip.** `PhraseCard`: label, French, optional pronunciation guide and English, play button. `WordChip`: good, retry, neutral. Both on the test bench.
- **2.3 Chat bubble.** Moved to 5.5: Lesson 1 has no chat drills.
- [x] **2.4 Answer pieces.** `OptionTile`, `WordTile`, `FrenchTextField` (accent letters one tap away) and `FeedbackPanel`, with three small working drills on the test bench. The rules:
  - **Tapping drills check straight away.** Typing and sentence building use a Check button.
  - **A missing accent when typing is "Almost" and counts as right,** with a nudge. When tapping, accents still count: *ou* and *où* can be two options. See `grade` in `answer_checking.dart`.
  - **Never a red X.** A miss is blush with a retry icon, and the panel shows the right answer.
- [x] **2.5 Waiting and error states.** Loading, empty and error with Pompon; keyboard focus ring. *Done when: `AsyncView` uses them everywhere.*

### Phase 3: One complete lesson
Proves the lesson format before writing 50 more units in it.

- [ ] **3.1 Write Lesson 1.** *Written, waiting for a French check.* "Hello and goodbye" at full depth: 6-10 new items, 30-60 exercises, the six phases from CURRICULUM.md. Add a `pronunciation` field to lesson items. *Done when: `flutter test` passes on the file and a French speaker has checked it.*
- [x] **3.2 Lesson player.** Progress bar, one exercise at a time, check, feedback, next; missed ones return before the end; quit confirmation. *Done when: a lesson can be played start to finish with placeholder drills.*
  - **A miss goes to the back and returns until it is right.** The progress bar only counts right answers.
  - **The place is saved after every answer** (`LessonRun`, inside `UserProgress`).
  - **`StandInAnswers` holds the place of each drill** until its screen is built. Lesson 1 no longer needs it.
- **Logic for 3.3 to 3.7** (ready and tested; 3.3 uses it). The rules:
  - **Matching:** one slip passes. Two or more, and it comes back later.
  - **Word flash:** a point per right answer, two from the third in a row. Two thirds right passes. Untimed practice earns the same points.
  - **Score:** percent right first time. Cards, skipped drills and speaking don't count. Speaking joins when Pompon can check it (Phase 5).
  - **Minutes:** real time, at most one minute per exercise, in case the learner walks away.
  - **Review cards:** every item, first due the next day. Missed ones start out harder. Playing a lesson again never resets a card.
- [x] **3.3 Pick and match drills.** `wordCard`, `multipleChoice`, `listenAndChoose`, `match`, `oddOneOut`. The player now has the approved lesson look: see "Lessons" in DESIGN.md.
- [x] **3.4 Word flash.** `speedRound`: 3-second timer, streak bonus, untimed option for people who need it. The choice is remembered, a screen reader turns the timer off, and words wait while the learner is away.
- [x] **3.5 Write and build drills.** `fillGap`, `buildSentence`, `dictation`, `translate`, `fixTheMistake`. Drills with options are tapped; without, they are typed.
- [x] **3.6 Say-it drills, first version.** `shadowing`, `repeatAfterMe`, `sayIt`: listen, record, play yourself back. No automatic scoring yet. *Still to do: try recording on a real iPhone and Android phone.*
- [x] **Pompon's reactions.** Wave, sad, happy, offline, oops and splash. He is sad when you may leave, happy when you stay, and says oops when something fails. The rest come with their screens: see DESIGN.md.
- [x] **3.7 Lesson complete.** Score, new words and minutes in stat tiles; Pompon celebrates; items become review cards. *Done when: finishing Lesson 1 adds its words to the review deck.*
- [x] **Streak screen.** After the first finished lesson of a day, between lesson complete and wherever the learner goes next. First day, ordinary day, milestones (3, 7, 14, 30, 50, 100, 365) and back after a break. Finished lessons and reviews count; live calls join when they are built. *When Home shows the streak, use `streakOn(now)`: `streakDays` keeps its old number after a missed day.*
- [x] **The tour.** Once, right after the welcome: "Let's go" on the plan opens Home, and Pompon shows Home, Road, Practice and Me, then the first lesson.
  - **It never interrupts a lesson.** Lesson 1 runs straight through like every other one. An earlier version stopped after the second bar and started the tour there.
  - **The last step** lights up the lesson card on Home, "Start here", and waits for a tap on its own Start button. Every step can be skipped, which leaves the learner on Home.
  - **It is not saved** (`tourProvider`). Closing the app during the tour ends it.
  - It points at the tab bar, or at the sidebar on a wide screen.
- [ ] **3.8 Try it on a real beginner.** Watch, note where they get stuck or bored, adjust the lesson structure in CURRICULUM.md.

### Phase 4: App shell and first-version screens
- [x] **4.1 Navigation.** A new tab bar for Home, Road, Practice and Me; a sidebar on wider screens (4.8).
  - **Each tab keeps its place.** Tapping the open tab goes back to its start. Lessons, units and levels cover the bar.
  - **Practice shows how many words wait** in a small badge.
  - **`nowProvider`** is refreshed when the learner comes back to the app, so an open tab never shows yesterday's streak.
- [x] **4.2 Home.** One Continue button, today's plan, streak.
  - **Continue opens the first unfinished lesson** in course order (`NextLesson`).
  - **Minutes are a guess:** 20 seconds per exercise (`LessonTime`).
  - **Only real things are on the plan.** "Talk to Pompon" joins when live calls exist (Phase 7).
  - **"9 minutes left today"** counts finished lessons and reviews against the daily goal.
- [x] **4.3 Road.** Level stops, dotted road, level details, unit page, level-up animation.
  - **Units and lessons open in order.** A locked one says what comes first. Any level can be looked at. See `CourseMap`.
  - **Pompon walks to a new level** the next time the Road opens (`lastRoadPlace`), and takes a step after each lesson (4.9).
  - **Level names and "you can" lists** are in `syllabus.json`. Each ability is ticked by finishing its unit.
  - **The role-play is locked** until live calls (Phase 7). Its placeholder is still at `/unit/a1-u01/tutor`.
- [x] **4.4 Review.** Due cards with again, hard, good, easy, and the Practice tab. The learner says the word, hears both takes, then picks its meaning from three: a wrong pick is "again", a right one is graded hard, good or easy.
  - **At most 20 words at a time,** longest waiting first. A forgotten one returns until it is remembered.
  - **Hard and easy change the next date too,** not only later ones as in plain SM-2.
  - **A finished review counts for the streak.** The plan on Home still asks for a lesson.
  - **Still to do:** My words with search (the design isn't approved yet), and Past chats (they need live calls).
- [x] **4.4b Practice by choice.** The learner picks what to do today, or follows Pompon's pick.
  - **The choices:** verbs, speaking, listening, words by topic, and my mistakes. Reviewing words is a row under Pompon's pick.
  - **Pompon's week:** Monday verbs, Tuesday listening, Wednesday a topic, Thursday speaking, Friday mistakes, Saturday verbs, Sunday a bit of everything. When a day's theme isn't open, the next day's takes its place. The pick is also on Home's plan. The calendar button grows into the whole week, where any day's theme can be started (`week_panel.dart`).
  - **Only finished lessons are practised.** `PracticeBook._finishedLessons` is the one place that decides it. *To talk about: practising things not reached on the Road.*
  - **A practice has 15 drills,** about 5 minutes. Missed ones come first, then what practice hasn't shown yet, then what it showed longest ago. See `practiceSession`.
  - **A choice needs 8 drills to open,** so verbs open after Lesson 2. My mistakes needs one.
  - **My mistakes** keeps what was missed in a lesson or a practice (`mistakeIds`). Right first time clears it. Mistakes made before this was built weren't kept.
  - **It counts like a review:** for the streak and the minutes, not as a lesson. It doesn't change when words come back for review.
- [x] **4.5 Onboarding.** Welcome, meet Pompon and mic permission, name, goal and daily time.
  - **The first launch opens `/welcome`.** Learners with saved progress never see it.
  - **Everyone starts at lesson 1.** "How much French do you have?" is hidden, because the answer changed nothing. It comes back with the level check (5.9). `LevelStep` and `LearnerPlan.start` are kept for it.
  - **Daily goals are 10, 20 or 30 minutes, 1 hour or 2 hours.** 1 hour is suggested for a goal of B2 or higher.
  - **Only the next level gets a time,** as in "A1 in about 3 months". Never a time or date for a far-off goal: B2 takes 560-650 hours, about 20 months at 1 hour a day. `LevelTime` guesses from `estimatedHours` in `syllabus.json`.
  - **Long goals need more lessons.** Only Lesson 1 is written in full, so nobody can fill 1 hour a day yet.
  - **It doesn't offer a reminder.** Settings does, since the reminders came later.
  - **"Your recordings stay on this device"** is on the first screen. Change it when speech is sent anywhere (5.4 and 7.1).
- [x] **4.6 Lesson intro, settings and sheets.** Hint, word meaning, mic-blocked help.
  - **A lesson opens on its intro,** unless it was started before. Its words can be tapped to look them up.
  - **A hint** shows how the answer starts (`drillHint`). It never fits another option, and it costs nothing.
  - **Settings is the Me tab** until the profile design is approved. "Your plan" was added there, so the goal can be changed.
  - **Left out, because they can't work yet:** Pompon's voices (5.1), account (6.2), past chats and live minutes (Phase 7), sending feedback (needs the backend), privacy policy and terms (Phase 8).
  - **Reminders** (added later) are off until asked for, and only in the phone app: a browser can't show one once it is closed. At most one a day, never on a day already studied, and never about a missed day. The phone plans 14 days ahead, and opening the app plans again.
  - **`flutter_local_notifications`** (approved) shows them, with `timezone`, which it needs. Reminders may come some minutes late, because an exact time needs an extra Android permission.
  - **Still to do:** try the reminders on a real iPhone and Android phone.
  - **The log out and delete account sheets** are on the test bench, waiting for 6.2.
  - **The privacy page says that nothing leaves the device.** Change it with 5.4, 6.3 and 7.1.
- [x] **4.7 Sign up and log in screens.** Look only; connected in 6.2.
  - **The app doesn't link to them yet.** Open them from "Account pages" on the test bench, or at `/sign-up`, `/log-in`, `/reset-password` and `/new-password`.
  - **For 6.2:** replace each `showAccountsNotReady` with the real thing, add "Log in" to the welcome and "Account" to Settings, and save progress made before signing up. The backend checks the rules in `AccountRules` again.
- [ ] **4.8 Tablet and desktop.** Every screen uses the room it has. *Done when: no screen is a phone column on a wide window, unless its design says so.*
  - **Three sizes, from the width of the window:** phone below 600, tablet below 1100, then desktop. Only `ScreenSize` decides. No `isWide` flags.
  - **Only big pieces ask for the size:** the navigation, the greeting, the blue card and the road page. Everything else looks at the space it is given.
  - **No width limit on phones and tablets.** On a desktop, content stops growing at 1240 and backgrounds go on.
  - **Done:** the sidebar (slim on a tablet and on a phone held sideways), Home and Road. Lessons from intro to lesson complete, the ends of a practice and a review, and the welcome. Levels, units and Practice.
  - **Two columns, the left one stays:** on a level, a unit and Practice, once there is room for 880 across and 540 down. `PinnedPage` decides.
  - **Two halves next to each other** when the window is at least 720 wide and wider than it is tall, and text isn't very large. `ScreenSize.fitsTwoHalves` decides.
  - **Left out of the design:** "Next badge" (there are no badges) and dates on the road.
  - **Next:** wide designs for the other screens, approved first. Until then Me, streak, review, account, and the name and goal questions keep one column of at most 560. Level and unit pages cover the sidebar.

- [ ] **4.9 Livelier movement.** Ten ideas chosen by Oyindamola, in five batches. No animation package: Flutter's own tools are enough, and Pompon has Rive. *Done when: all ten are in, and they are smooth on an older Android phone.*
  - [x] **Batch 1:** words fly into the sentence or the gap, and Pompon hops at a right answer.
  - [x] **Batch 2:** a smooth change between questions; new words and review cards come off a deck.
  - [x] **Batch 3:** Pompon takes a step on the Road after each lesson; a level opens from its circle (lessons and other pages did too until 2026-12-31).
  - [x] **Batch 4:** the learned words gather around Pompon at the end of a lesson; the flame flies into the streak on Home.
  - [x] **Batch 5:** Pompon runs from tab to tab.

### Phase 5: Rest of Unit 1, Pompon's voice, speaking
- [x] **5.1 Choose Pompon's voice.** A lively French man from the CML-TTS readings, said by Kyutai TTS, for everything recorded. Chosen by ear on 2026-12-31 over "Fabieng", who sounded flat. Free for apps that credit both, which Settings does. It is one setting: `tool/voice/pompon_voice.dart`.
  - **Live calls (Phase 7) will have another voice,** because Gemini Live only takes Google's, such as Paris. So the live tutor will be another Pompon, with his own outfit and name. *To choose before 7.1.*
- [x] **5.2 Audio script** in `tool/`: reads a unit file, generates every clip, skips ones that exist. `tool/voice/record_lines.dart`, one lesson at a time, runs on our own computer with no key and no daily limit. For a whole unit, `record_best.dart` says each line several ways and keeps the best: right words, no noise, lively, and always the same pitch and tempo. The workflow "Record voice" runs it on GitHub's computers, one per unit. **Every lesson of A1 is recorded, with the example under each new word.** *Still to do: each later lesson once it is written, and a French speaker listens to the clips.*
- [x] **5.2b Only Pompon's voice.** The phone's and browser's own voice is out of the app, and so is `flutter_tts`. A line without a recording is silent, and a test fails if an open unit has one. The speaker check in Settings plays the speed sample.
  - **A2 to C2 say "Soon" until they are recorded.** A unit opens when `syllabus.json` says `"isRecorded": true`, so set that once all its lines have Pompon's voice.
- [x] **5.3 Lip-sync** from the audio, tested on the orb.
  - **What is said, and when, comes from a French speech model** (since 2027-01-02). `tool/voice/time_mouths.dart` takes each line's sounds from eSpeak, finds them in the recording with a free model (`hear_phones.py`), adds the silences, and saves `mouths.json` beside the recordings. `record_lines.dart` does it by itself. A test fails when a recording was replaced but not timed again.
  - **The shapes were drawn for English letters,** so `MouthSound` picks the one that looks right for each French sound. Consonants made inside the mouth (t, d, n, k, s, l, r) have no shape of their own: the mouth stays as round or as narrow as the vowel beside them, so his teeth don't flash on every letter.
  - **His mouth follows the player's position,** so it stays right at any speed.
  - **The Rive file was too slow for speech:** a change of shape took half a second, and he stopped talking by himself. `tool/pompon/quick_mouth.dart` fixes both.
  - **A recording without times** still moves his mouth, from a guess spread over its length.
  - *Still to do: look at it on a real phone, also with wireless headphones, which play sound late.*
- [ ] **5.4 Speech checking in lessons.** The phone's own speech recognition marks each word: clear, or try again. Pompon is happy when all are clear, and never sad about a word. Both takes can still be played.
  - **Decided (Oyindamola, 2027-01-01):** the phone's own speech recognition is the default for free and Premium learners.
  - **What it can't do:** it checks whether the right words were said, not the accent. It guesses from context, so it may pass a word that was only half right.
  - **Needs a new package,** not approved yet. `speech_to_text` was suggested.
  - **Ready:** the screen, and the `SpeechChecker` interface behind it. `speechCheckerProvider` is null, so nothing is checked yet and the learner judges by ear.
  - **First, a test on real phones:** does it pass a beginner's French fairly, on Android, iPhone and the web?
  - **Then connect it.** It needs no key.
  - **With it:** count speaking in the lesson score, and change the privacy texts (4.5 and 4.6), because the phone may send speech to Apple or Google.
  - **Later, suggested and not decided: Azure scoring as a Premium extra.** It gives French words a score, but doesn't name the sound that went wrong. Its key would stay on the backend, so it needs 6.1 and an endpoint with a daily limit like 6.5. Test it on real recordings before paying for anything.
  - **Azure's price, to verify before choosing:** [5 free hours a month](https://azure.microsoft.com/en-us/pricing/details/cognitive-services/speech-services/), then roughly $1 to $1.30 an hour of audio. The second figure isn't from Microsoft's price list. At $1 an hour, 50 three-second tries a day is about 4 cents, or a bit over $1 a month for each learner.
- [ ] **5.4b Intonation.** Draw the melody of the learner's voice over Pompon's, so they see where his rises. Worked out on the device from the two recordings. Needs his recorded voice (5.2). Used by `shadowing` and `intonation`.
- [ ] **5.5 Chat bubble.** Pompon, learner, learner with correction (wavy underline and tip card). Needed by `chatFill` in Lesson 5, then by live conversation. *Done when: all three are on the test bench, and long text wraps without clipping.*
- [ ] **5.6 Unit 1 Lessons 2-5 and unit check.** The template for every other unit.
  - **Written:** Lessons 2-5. A French speaker must check them, like Lesson 1.
  - **Still to do:** the games in Lesson 5 (`chatFill` after 5.5, `guessGame` and `detective` in 5.7), and the unit check.
- [ ] **5.6b Unit 2.** Alphabet, numbers to 20, *avoir* and ages, following the new A1 order in CURRICULUM.md.
  - **Written:** Lessons 1-5. A French speaker must check them.
  - **Still to do:** the games in Lesson 5, and the unit check.
- [ ] **5.6c The rest of A1.** Units 3 to 10, in the order of CURRICULUM.md.
  - **Written:** Units 3 to 10. A French speaker must check them.
  - **Still to do:** for each unit the games in Lesson 5 and the unit check. Then the practice exam (Unit 11), which needs its own design.
  - **Tests go through every unit in `syllabus.json`** (`test/support/written_units.dart`), so a new unit is checked and played once it is listed.
- [ ] **5.6d A2.** In the order of CURRICULUM.md.
  - **Written:** every teaching unit. A French speaker must check them.
  - **Still to do:** the same as for A1 in 5.6c.
- [ ] **5.6e B1.** In the order of CURRICULUM.md.
  - **Written:** every teaching unit. A French speaker must check them.
  - **Recorded:** all ten units, in Pompon's voice (2027-01-02). Oyindamola listened to the clips.
  - **Still to do:** the same as for A1 in 5.6c.
- [ ] **5.6f B2.** In the order of CURRICULUM.md.
  - **Written:** every teaching unit. A French speaker must check them.
  - **Still to do:** the same as for A1 in 5.6c.
- [ ] **5.6g C1.** In the order of CURRICULUM.md.
  - **Written:** every teaching unit. A French speaker must check them.
  - **Still to do:** the same as for A1 in 5.6c.
- [ ] **5.6h C2.** In the order of CURRICULUM.md.
  - **Written:** every teaching unit. A French speaker must check them.
  - **Still to do:** the same as for A1 in 5.6c.
- [ ] **5.7 Remaining drill screens** as those lessons need them.
- [ ] **5.7b Nasal sound stops.** Five short lessons on *on*, *in* and *an*, one in each of Units 1 to 5. What they teach is in CURRICULUM.md, section 5. *Done when: stops 1 and 2 can be played, and a French speaker has checked their pairs and recordings.*
  - **Built:** stops 1 (*on*) and 2 (*in*), the `soundAlike` drill and the `soundCard`. A lesson with `"kind": "sound"` has four parts and its own rules in `test/lesson_rules_test.dart`.
  - **On hold until Oyindamola says yes:** stops 3 to 5, `soundAlike` in later warm-ups, and one way to write nasal sounds in the guides.
  - **Recorded:** both stops have Pompon's voice (5.2). *Still to do: a French speaker listens to every pair.* If *bon* and *beau* sound alike in the clip, the drill teaches the wrong thing.
  - **Telling the learner which sound they said** needs more than Azure. For French it [gives scores without naming the sounds](https://learn.microsoft.com/en-ca/azure/ai-services/speech-service/how-to-pronunciation-assessment). Test a second candidate beside it in 5.4: [wav2vec2-french-phonemizer](https://huggingface.co/Cnam-LMSSC/wav2vec2-french-phonemizer), free (MIT), which writes down the sounds it hears, nasal vowels included. *Its published results are on French speech in general, not on learners, and it would run on our own server, which costs something.*
  - **The test for both:** the pairs said well and said wrong, by several people, West African accents included. Suggested pass mark: a good take is called wrong at most 1 time in 20. Until one passes, the learner judges by ear.
- [ ] **5.7e More sound stops.** Eight stops: silent endings, *ou/u*, *oi*, *é*, *r*, *eu*, linking words and *ill* (CURRICULUM.md, section 5). *Done when: they can be played and a French speaker has checked their pairs and recordings.*
  - **Built and recorded.** *Still to do: a French speaker listens to every pair.*
- [ ] **5.7c Break it down.** A new word can be opened part by part: hear *mer*, hear *ci*, then the whole word, then say it. Extra, with no score. *Done when: every part has a recording in Pompon's new voice, and a French speaker has checked the splits, tips and clips.*
  - **Built:** the button under a new word, the page (`features/lesson/break_down/`), one tip for each part (`syllable_tip.dart`), and the parts of 316 words and phrases in A1. How to write them is in CURRICULUM.md, section 7.
  - **Recorded:** all 308 parts, in Pompon's voice. *Still to do: a French speaker checks the splits, tips and clips.*
  - **Later, not now** (Oyindamola, 2026-12-31): the course about sounds.
- [x] **5.7d Grammar reviews.** Grammar stays in the topic units, and each unit's review lesson starts with its one grammar point: a guess, a rule card, then 4 drills with "See the rule". A1 to B1 (30 units). *Done when: every one of those review lessons has it and plays through.*
  - **Decided by Oyindamola, 2027-01-02:** no separate grammar lessons, and no grammar choice on Practice, which would only replay the lesson. The guess never counts as a miss.
  - **No new audio:** every rule example is a line Pompon had already recorded.
  - *Still to do: a French speaker checks the rules and drills. B2 to C2 have no grammar review yet.*
- [ ] **5.8 Question-words mini-lesson and the first word packs** of the top 1,000.
- [ ] **5.9 Level check in the welcome.** Once the rest of Unit 1 and Unit 2 are written. "How much French do you have?" returns. Zero starts at Lesson 1. Any other answer offers a short check, tapping and typing for about 2 minutes, and unlocks the lessons they already know. It doesn't need Pompon to listen. The answer also sets how much English help he gives.

### Phase 6: Backend (Serverpod)
- **Hosting:** Oyindamola expects the $5 Serverpod Cloud plan to be enough at first. *Check it with a load test (Phase 8).*
- **To learn first,** because this is Oyindamola's first backend of their own. Suggested by Claude, in this order:
  1. Database basics in PostgreSQL: tables, how they relate, and indexes.
  2. Sign-in, and checking on the server everything the app sends.
  3. Secrets: the Gemini and Azure keys stay on the server.
  4. Limits for each user, and caching what rarely changes.
  5. Logs, and backups of the database.
- [ ] **6.1 Set up** `tutee_server` and `tutee_client`, running locally.
- [ ] **6.2 Accounts.** Email and Google, plus Apple on iOS; connect the screens from 4.7.
- [ ] **6.3 Save progress and review cards** on the server; move what is already on the device.
- [ ] **6.4 Tiers and live-minute limits** per user. Free: one call of 3 minutes, one time only. Premium: 20 minutes a day and 300 minutes a month, whichever comes first. *Keep the numbers in one setting. Show Oyindamola the cost plan in 7.0 first, as they asked.*
- [ ] **6.5 Live-session token endpoint** that checks the limit first.
- [ ] **6.6 Audio downloads.** The rules and the waiting screens are in section 1, "App size and downloads". *Done when: A2 Unit 1 downloads while the learner is still in A1, then plays with the phone offline; and with no internet and no download, the learner sees the no-internet screen.*
  - **Remind Oyindamola before choosing or moving storage.** They asked to be reminded. The same place would hold story audio and our own podcasts: see "Later: stories and podcasts" below.
  - **Built:** a lesson after A1 opens only when its unit is on the phone. Until then `UnitAudioGate` shows the right waiting screen. A download that stops carries on where it was, and by itself. The next two units download in the background. Settings gets "Only on Wi-Fi" as soon as a level after A1 is recorded.
  - **How it fits together:** `unitAudioProvider` says whether a unit is ready, `AudioDownloads` fetches it, and `AudioPlace` decides what comes with the app (A1) and what doesn't. A unit's `mouths.json` is also its list of files, sizes and versions. Each time the app runs, `audioUpdatesProvider` compares the list of every downloaded unit with the one online, and fetches the recordings that were corrected or added. Two packages, approved by Oyindamola on 2026-12-31: `path_provider` and `connectivity_plus`.
  - **Not tried on a phone yet.** The test bench has "Download Unit 1 for real", which gets A1 Unit 1 from the web version for free.
  - **A unit may play an earlier unit's recordings,** because a line is recorded only once. `audioFoldersProvider` finds every folder a unit needs, so opening a unit out of order gets those too.
  - **Downloads run while the app is open,** not after it is closed. Closing it loses nothing.
  - **Still to do before A2 has audio:**
    - **A2's recordings** (recorded 2026-12-31). They stay in `assets/audio/a2/`. Every merge to main puts that folder online with the web version (`web.yml`), and the phones download it from there. The app itself carries only A1, so `pubspec.yaml` needs no change.
    - **Reviews and Practice** should only use words whose recording is on the phone.
    - **iPhone backups:** keep the downloaded folder out of them.
  - **To move the files later:** copy the folders, keep their names, and change one address, `_audioSource` in `audio_files_providers.dart`. Phones keep what they have. Installed apps ask the old address until they are updated, so leave the files there for a while. The web version keeps its own copy until `web.yml` stops making it.

### Phase 7: Live conversation with Pompon

> **Stop and tell Oyindamola first.** Before starting this phase, or setting limits in 6.4, remind them of the cost plan in 7.0 and ask for the choices still open there. They asked to be reminded.

- [ ] **7.0 Test the model and its cost,** before building calls. *Done when: a real 10-minute call has been measured with and without the savings below, and Oyindamola has confirmed the limits and price with the real cost in hand.*
  - **First choice: `gemini-live-1`,** instead of `gemini-4-live`. The [list prices](https://aistudio.google.com/docs/pricing) are the same: $0.005 a minute in, $0.018 a minute out. But each reply re-reads the whole call, and [this model](https://aistudio.google.com/docs/models/gemini-live-1) charges 95% less for what it has cached. Caching is automatic and can't be forced.
  - **Test three things:** how good its French sounds, whether it catches pronunciation mistakes (the hearing test in 7.4), and what 10 minutes really cost.
  - **Ways to save, none tested yet:**
    - Keep the last few exchanges and a short summary, not the whole call. *This may lose the cache discount, so compare both.*
    - Carry a small note into the next call, such as "struggles with nasal vowels", not the old conversation.
    - Send audio only while the learner speaks. *Check that it doesn't cut off quiet or slow speakers.*
    - Lower-quality audio. *May save nothing, because audio is priced by the minute. Check that he still hears mistakes.*
    - Recorded lines for greetings and common corrections, just as witty, with several versions of each. *They need the same voice as the live call, not the one of the lessons.*
  - **Free, decided:** one taste of a live call per person, 3 minutes, one time only.
  - **Premium, decided:** up to 20 minutes a day, and no more than 300 minutes a month. That is 15 full days, or 10 minutes every day.
  - **Price, not decided:** Oyindamola is trying out $11.99 a month. *Compare what similar apps charge first.* With 100 subscribers:
    - $1,199 a month, less 15% for the stores and $5 for the server, leaves about $1,014 before tax.
    - If everyone used all 300 minutes, calls would cost $300-450, leaving about $565-715. Without the monthly cap they could cost $600-900.
    - This assumes 1 to 1.5 cents a minute, so check it again after the real call.
  - **Costs are estimates until measured:** about $0.15 for 10 minutes on `gemini-live-1`, against about $0.50 on `gemini-4-live`. The savings might bring it to $0.08-0.10.
- [ ] **7.1 Connect to Gemini Live** with the token: always-on mic, interruptions. Test on web first, where microphone streaming is least predictable.
- [ ] **7.2 Live session screen.** Orb states from the real conversation, live caption, transcript, call controls.
- [ ] **7.3 "Help me say it"**, reconnecting, and the time-limit warning.
  - **The daily goal and the call limit are separate,** decided 2027-01-01. Call minutes count towards the daily goal, like lessons and stories. Reaching the goal never stops or interrupts a call. Only the call limit ends one (6.4).
  - **Goal reached during a call:** a small "Daily goal done" tick appears, with no sound, and Pompon carries on. The goal celebration shows after the call.
  - **Call time running out:** Pompon starts wrapping up about a minute before the end, then says goodbye.
  - **Example:** 18 of 20 goal minutes done, then a 10-minute call. The goal is reached 2 minutes in, the day ends at 28 of 20, and 10 of the 20 call minutes are left.
- [ ] **7.4 Gentle corrections.** Pompon corrects the one or two things that matter most and keeps the conversation going; mistakes go to the review deck. *Words and grammar first. Test how well he hears accents before he comments on them.*
  - **Personality:** quick, cheeky and a little sharp. He reacts straight away, repeats the exact slip and makes one short joke about it, then helps.
  - **The line he never crosses:** he teases the answer, never the person. No swearing, no insults, nothing about accent, country or intelligence. If the learner sounds upset, the jokes stop.
  - **Hearing test, before he comments on pronunciation:** play Gemini Live good and bad recordings of the same words, from several voices and accents. Count the mistakes it misses and the ones it imagines. Until it passes, he jokes only about wrong words, and asks "One more time for me?" when unsure.
- [ ] **7.4b Quiz in a call.** The app gives him words from finished lessons. He asks "How do you say window in French?", reacts, gives the answer slowly and asks for one retry, then celebrates. After two misses he encourages and moves on, and the word goes to the review deck. *Done when: a wrong answer, a right one, two misses and a skip have each been tried on a real call.*
- [ ] **7.5 Session summary** and mistake review.
- [ ] **7.6 Unit role-plays** on the same screen.

### Later: stories and podcasts

> **Stop and remind Oyindamola first.** Before any work on stories, podcasts or where their audio is kept, go through these notes with them and ask for the open choices. They asked to be reminded, in case they forget.

Drawn, but not approved for building. No step number or place in the order yet.

**What Oyindamola said (2027-01-01)**
- We make the stories ourselves, in Pompon's voice.
- Our own podcast episodes are uploaded to our storage.
- Free podcasts from other people are streamed, so they don't need to be on our server.
- Streamed audio should be cached, so learners don't use data to load it again.

**To settle with them:** "App size and downloads" (section 1) says other people's podcasts are never kept on the phone. Caching them would change that, so the decision stands until they say otherwise.

**Suggestions from the same talk, not decisions**
- Limit the cache to a few hundred MB, and clear the oldest episodes first.
- A "download on Wi-Fi" button. Settings already has an "Only on Wi-Fi" switch for lesson audio (6.6).
- Cloudflare R2 for A2 to C2 audio, story audio and our own episodes. [Prices](https://developers.cloudflare.com/r2/pricing/), checked 2027-01-01, standard storage:
  - Free each month: 10 GB stored, 1 million writes and 10 million reads.
  - After that: $0.0185 per GB a month, $4.50 per million writes and $0.36 per million reads.
  - No charge for downloads.
  - The comparison in section 1 was made the day before. Check its figures again before choosing.

**Check before building:** each show's terms may limit streaming or caching its episodes. Ask each show for permission first.

#### Parked for later: "Missed a word?" on other people's shows

*Oyindamola, 2027-01-01: for later, possibly months from now. Do not build it until they say so.*

**The drawing:** on the player for someone else's show, a card says "Missed a word? Stop, and ask Pompon". As drawn, the learner pauses, types or says what they heard, and Pompon explains the word. It needs the backend. The picture is `stories-and-podcasts/4-podcasts.png` in the Tutee project's files, not in this repo.

**A smarter version, talked about the same day**
1. While the show plays, the app keeps only the last few seconds of audio in memory.
2. The learner taps the card, and that clip goes to our backend.
3. The backend turns it into text and the app shows the sentence.
4. The learner taps a word, and Pompon explains it in their language.

**Clip length:** Oyindamola said to make it the last 10 seconds, or even 5, instead of 20. Claude suggested 10, because at 5 the word may already be cut off.

**Cost, rough and unchecked:** if turning speech into text costs 1 cent a minute, 10 taps a day of 10 seconds each is about 50 cents a month for one learner, plus the explanations. Oyindamola's first reaction was that this looks like too much cost. Check real prices before deciding.

**Suggested, not decided**
- Premium only, with a daily cap.
- Until it is built, keep "ask Pompon" on our own episodes and leave the card off other shows, so the app promises nothing it can't do.

**Settle first**
- Whether copying a clip from someone else's show and turning it into text needs the show's permission.
- Whether the cost fits the Premium price (7.0).
- What the privacy policy has to say, since audio goes to our backend.

### Phase 8: Store release
- [ ] Change the app id from `com.example.tutee` to the real one (e.g. `app.tutee`) before the first store upload
- [x] App icons: Pompon in a sailor cap, for iPhone (light, dark, tinted), Android (adaptive, themed) and web
- [x] Opening screen: Pompon runs in with "tutee", lands on it and hops off to Home. The phone's launch screen is the same blue
- [ ] Store screenshots, descriptions
- [ ] Measure the real store download on Android and iPhone against the 100 MB target
- [ ] Privacy policy and terms (the app records voice: say how audio is used)
- [ ] Permissions: microphone text on iOS and Android (added), speech recognition if used
- [ ] **Before the app charges money:** move the recordings off GitHub (6.6)
- [ ] In-app purchases for paid tiers (Apple and Google require their own billing in store apps)
  - **Before setting prices, double-check with Oyindamola what Apple and Google take.** They asked to be reminded. Checked on 2026-12-29, it was 15% on both: Apple's [Small Business Program](https://developer.apple.com/app-store/small-business-program/), which must be joined and is for under $1 million a year, and [Google Play](https://support.google.com/googleplay/android-developer/answer/112622) for subscriptions.
  - **Idea, not decided: RevenueCat** for subscriptions on iPhone, Android and web. [Free up to $2,500 a month](https://www.revenuecat.com/pricing) in sales, then 1%. It is a new package and a paid service, so ask first.
  - **Idea, not decided: lower prices in some countries,** such as in Africa. Check that each price still covers the live-call minutes.
- [ ] Signed builds for the stores. GitHub already builds a test APK and an unsigned IPA on every merge to main (`.github/workflows/`). Still needed: an Android release key, and an Apple Developer account to sign for iPhone
- [ ] Deploy web + backend to Serverpod Cloud; load-test before public launch
- [ ] Credits (Settings, Privacy): Pompon, Solar icons and the fonts are there. Add the full font licences
- [x] Rive file: CC BY 4.0, by ElmerVergara. Credited in the app, with what we changed. The source is in `assets/rive/CREDITS.txt`

---

## 4. Running it

```bash
flutter pub get
dart run build_runner build      # writes *.g.dart and *.freezed.dart
flutter run -d chrome          # web
flutter run                    # a connected phone or emulator
flutter test
```

While coding, keep `dart run build_runner watch` running in a second terminal. It rewrites the generated files whenever you save a model or provider.

Open `/dev/components` (e.g. `http://localhost:<port>/#/dev/components`) to see every component and Pompon's states.

---

## 5. Open questions

- Which French first: France, Canada or West Africa? Decides Pompon's voice and accent instructions.
- Premium: at what price, and lower in which countries? See 7.0 and Phase 8.
- Is detailed speech scoring (Azure) added later as a Premium extra? See 5.4.

## 6. Change log

| Date | Change |
|---|---|
| 2026-12-13 | First plan: foundation, Firebase-based backend, web only |
| 2026-12-27 | Rewritten: web + iOS + Android, Serverpod instead of Firebase, Bleu Paris design system, Pompon in Rive, curriculum moved to CURRICULUM.md |
| 2026-12-27 | New order: one complete lesson before the other screens. Added hooks, `@riverpod` and Freezed |
| 2026-12-27 | Phases broken into numbered steps, each finished one at a time. Components moved to the phase that first uses them |
| 2026-12-27 | Icons: Solar instead of Lucide. Step 2.1 done: icons and fonts bundled, `google_fonts` removed |
| 2026-12-27 | Step 2.2 done: phrase card and word chips. Chat bubbles moved from 2.3 to 5.5. Answer rules decided: tap checks straight away, a missing accent is "Almost" |
| 2026-12-27 | Step 2.4 done: option tiles, word tiles, French text field, feedback panel. Answers are graded correct, missed accent or try again |
| 2026-12-27 | Added `CLAUDE.md`, `PRODUCT.md` and `DESIGN.md` so any agent starts with the same rules |
| 2026-12-27 | Only Pompon shows in his orb: the app leaves out the Rive file's pink square and letter bubbles, so the file needs no edit |
| 2026-12-27 | Step 2.5 done: loading, empty and error with Pompon through `AsyncView`, and a keyboard focus ring. Phase 2 finished |
| 2026-12-27 | Step 3.1 written: Lesson 1 has 9 items and 46 exercises, and tests check the lesson rules. Lesson items have a `pronunciation` guide. Still to do: a French speaker checks it |
| 2026-12-27 | Step 3.2 done: the lesson player. One exercise at a time with feedback, missed ones return until right, and leaving keeps your place |
| 2026-12-27 | Logic for steps 3.3 to 3.7 written ahead of the screens: matching, word flash, sentence building, recording, score, streak and review cards |
| 2026-12-27 | Step 3.3 done: word card, pick one, listen and pick, matching and odd one out, and the approved lesson look for the player |
| 2026-12-27 | Step 3.4 done: Word flash, with a timer that can be turned off. Passing a drill with a slip now says "Well done!", not "Perfect!" |
| 2026-12-27 | Step 3.5 done: fill the gap, build it, write what you hear, translate and fix it. `fixTheMistake` has `options` to pick the right word from |
| 2026-12-27 | Pompon has reactions, added to his Rive file by `tool/pompon/`. Sad and happy are in the leave question, oops in the error screen |
| 2026-12-27 | Step 3.6 done: speaking drills. Listen, record, compare with Pompon, and decide for yourself. The mic stops when the app is left, and every one can be skipped |
| 2026-12-27 | Step 3.7 done: lesson complete, then a streak screen once a day. Lessons can say their `outcome`; progress keeps the best streak and the days studied |
| 2026-12-27 | Step 4.2 done: Home, with Continue, today's plan, and the streak with its sheet |
| 2026-12-27 | Step 4.3 done: the Road, level details and the unit page replace the old course list |
| 2026-12-27 | Step 4.1 done: a floating tab bar with a blue button that springs to the open tab |
| 2026-12-27 | Step 4.4 done: the Practice tab and reviewing words. My words waits for its design to be approved |
| 2026-12-27 | Step 4.5 done: the welcome. A first word out loud, then name, level, goal and minutes a day. Home and the Road use them |
| 2026-12-27 | Step 4.6 done: lesson intro, hints, word meanings, mic help, and Settings in the Me tab |
| 2026-12-27 | Step 4.7 done: sign up, log in, reset password and account pages, look only. Phase 4 finished |
| 2026-12-27 | Pompon's creator is credited in the app |
| 2026-12-27 | Reminders in Settings, in the phone app: daily, words to review, and a streak about to end |
| 2026-12-27 | Speech checking decided: a real checker for words in lessons, the melody of the voice for intonation, one or two corrections in live calls. The result screen is built, not connected |
| 2026-12-27 | Pompon's mouth moves when he speaks in lessons, from the spelling until 5.3 |
| 2026-12-27 | Fixed: Home and the Road didn't load in debug builds for the web, Pompon stayed still when something failed, and "Try again" didn't reload what failed |
| 2026-12-27 | Daily goals of 1 and 2 hours, and an estimated time for the next level only. No date for B2. The level question is hidden until the level check (5.9) |
| 2026-12-27 | GitHub builds an Android APK and an unsigned iPhone IPA on every merge to main |
| 2026-12-27 | A script records lesson lines with Gemini (5.2) |
| 2026-12-28 | Step 5.1 done: Pompon's voice is `fr-fr-concierge-2`, from Paris |
| 2026-12-28 | Step 5.6 started: Unit 1 Lessons 2-5 are written, 175 exercises. A drill on a word from an earlier lesson now explains that word too |
| 2026-12-28 | Unit 2 written, 236 exercises, and the A1 units have a new order for verbs and sentence tools (CURRICULUM.md, section 4). A hint no longer shows when it would be the whole answer |
| 2026-12-28 | Step 4.4b done: practice by choice. Pompon's pick of the day, verbs, speaking, listening, topics and my mistakes |
| 2026-12-28 | Step 5.2 done: Lesson 1 has Pompon's own voice, 12 clips |
| 2026-12-28 | Unit 1 Lessons 2 and 3 have Pompon's voice. The fastest speaking speed is now Fast, 1.25 times his recorded tempo, and the speed sheet plays his own voice |
| 2026-12-29 | Play buttons show a stop icon while their sound plays, and pressing again stops it. Found by the first tester on Android |
| 2026-12-28 | Every merge to main publishes the APK at one public link for testers: `https://github.com/jerryfemi/tutee/releases/latest/download/tutee.apk` |
| 2026-12-29 | Every merge to main puts the web app online at `https://jerryfemi.github.io/tutee/`, to try it on any phone or computer. GitHub Pages must be switched on once |
| 2026-12-29 | Step 4.8 started: a sidebar on tablets and desktops, and Home and Road laid out for them. Home also shows this week and the words you know, on phones too. This replaces "phone layout centred on desktop" |
| 2026-12-29 | Step 5.3 done: Pompon's mouth follows his recordings, with French mouth shapes. His Rive file no longer holds each shape for half a second |
| 2026-12-29 | Live calls: Pompon's personality, the quiz (7.4b) and a hearing test before he comments on pronunciation are decided. Not built |
| 2026-12-29 | Live calls: `gemini-live-1` is the first choice, after a test of its French, its hearing and its real cost (7.0). Ways to save are listed to test. Free learners get one 3-minute taste, one time only. The premium limit is still open |
| 2026-12-29 | Written down from a talk with Oyindamola, not decided: premium at $11.99, lower prices in some countries, RevenueCat, and detailed speech scoring for premium only. Also what to learn before the backend |
| 2026-12-30 | Premium live calls are capped at 20 minutes a day and 300 minutes a month (6.4 and 7.0). The price is still open |
| 2026-12-29 | Step 4.8: lessons, lesson complete and the welcome are laid out for tablets and desktops |
| 2026-12-29 | The first lesson has one break, after the new words, with a tour of the four tabs. Home no longer greets someone halfway through Lesson 1 as if they had not started |
| 2026-12-29 | Pompon has a new voice in the lessons, Fabieng from Kyutai TTS, instead of Paris. It is free, has no daily limit, and is recorded on our own computer. Lessons 1 to 3 and the speed sample are recorded again |
| 2026-12-29 | Step 4.8: level pages, units and Practice use the whole width. What the page is about stays on the left while the list scrolls on the right |
| 2026-12-29 | Proposed, not approved: short lessons for the nasal vowels (5.7b), and a second speech checker to test beside Azure |
| 2026-12-30 | Step 5.7b started: the first two sound stops, *on* and *in*, with a sound card and the sound-alikes drill. In every lesson, "odd one out" and "Hear it" now use Pompon's recordings where there is one |
| 2026-12-29 | Step 5.6c: A1 Units 3 to 5 are written and open. The lesson tests find the written units by themselves |
| 2026-12-29 | Step 5.6c: A1 Units 6 to 10 are written and open |
| 2026-12-29 | Step 5.6d: A2 is written and open, except its practice exam |
| 2026-12-29 | Step 5.6e: B1 is written and open, except its practice exam |
| 2026-12-30 | The Road's title stays in place while the road scrolls, so it no longer opens under a phone's camera |
| 2026-12-29 | Step 5.6f: B2 is written and open, except its practice exam |
| 2026-12-29 | Step 5.6g: C1 is written and open, except its practice exam |
| 2026-12-30 | Finishing a level opens the next one on the Road, though its practice exam isn't written yet. The exam says "Soon" and doesn't count as a unit still to do |
| 2026-12-30 | Step 5.6h: C2 is written and open, except its practice exam |
| 2026-12-29 | Lessons 4 and 5 of Unit 1 and all of Unit 2 have Pompon's voice (5.2). The recorder now takes out the rumble under his voice and the breath after words, and warns when there is a clank after the last word. Lessons 1 to 3 are cleaned too. A unit takes about half a megabyte to a megabyte |
| 2026-12-30 | A1 Units 3 to 5 have Pompon's voice (5.2). Every clip was checked for noise before the first word and after the last one |
| 2026-12-30 | GitHub can film the app: it taps through the welcome, part of Lesson 1 and the four tabs on an iPhone simulator and an Android emulator (`.github/workflows/simulators.yml`, `.maestro/`). When those screens change their words, the steps change too |
| 2026-12-30 | The tour comes right after the welcome and ends at the first lesson, "Start here". Lesson 1 no longer stops after the new words |
| 2026-12-30 | Pompon shows in the Android films: they start the app from `tool/simulator/main.dart`, where Flutter draws him, because Rive's own renderer draws nothing on the emulator. Phones are unchanged. Films are only recorded by hand, with "Run workflow" |
| 2026-12-30 | A1 Units 6 to 10 have Pompon's voice (5.2), so all of A1 is recorded. Every clip was checked for noise before the first word and after the last one, and five earlier clips lost a tiny sound before the word. The 23 lines of the first two nasal sound stops (5.7b) are recorded too |
| 2026-12-30 | Step 4.9 started, livelier movement: words fly into the sentence and into the gap, Pompon hops at a right answer, and a miss gets a small nudge. The shared pieces are in `core/widgets/motion/`, with no new package |
| 2026-12-30 | Step 4.9, batch 2: the next question slides in while Pompon stays, and new words and reviews are a deck of cards. New words are now white cards on blue |
| 2026-12-30 | Step 4.9, batch 3: Pompon takes a step on the Road after each lesson, and levels, units, lessons, practices and reviews grow out of what was tapped. The saved `lastSeenLevel` became `lastRoadPlace`; old progress is still read |
| 2026-12-30 | Step 4.9, batch 4: at the end of a lesson its words gather around Pompon and the results count up. On Home, the flame of today's plan flies into the streak, and the number on Practice pops away |
| 2026-12-30 | Step 4.9, batch 5: Pompon runs from tab to tab, and dives behind the bar on Me. All ten ideas are in. Still to do: see them on an older Android phone |
| 2026-12-31 | The calendar on Practice grows out of its button and shows the whole week, instead of opening in a sheet. Tap a day to see its theme, and start it on any day. Chosen by Oyindamola from two designs |
| 2026-12-31 | The app has its own icon, chosen by Oyindamola: Pompon in a French sailor cap. New dev package `flutter_launcher_icons`, at their request, makes every size |
| 2026-12-31 | The app opens on blue, as Oyindamola chose: Pompon runs in and "tutee" pops up behind him, he lands on it, the letters ripple, and he hops off to his place on Home or the welcome. 2.3 seconds, and a tap skips it. A link to a page goes straight there |
| 2026-12-31 | Pompon has a livelier voice in the lessons (5.1), and all of A1 is recorded again in it on GitHub's computers (5.2). The example under a new word has his voice too, not the phone's |
| 2026-12-31 | Every line Pompon says in A1 has a recording (5.2), also the 351 right answers that no drill named. They are listed under "answers" in each unit file, and a test fails when a line of A1 has none. `tool/voice/name_answers.dart` fills the list after a unit changes |
| 2026-12-31 | Planned the app's size: at most 100 MB from the store, A1 audio in the app, and later levels downloaded ahead (6.6). Decided: only Pompon's voice, never the phone's (5.2b). Nothing is built yet |
| 2026-12-31 | Only recorded units can be opened (5.2b): A2 to C2 say "Soon" on the Road. After A1, Pompon waits at A2. An exam that isn't written no longer counts in the level's progress |
| 2026-12-31 | Built the waiting screens Oyindamola approved: a new level, a unit, no internet and waiting for Wi-Fi, plus the "Only on Wi-Fi" row. They are on the test bench only: the app shows them once it downloads audio (6.6) |
| 2026-12-31 | Audio after A1 downloads by itself, ahead of the learner, and the waiting screens show how far it is (6.6). New packages, approved by Oyindamola: `path_provider` and `connectivity_plus`. Learners see none of it until a later level is recorded |
| 2026-12-31 | "Break it down" on new words (5.7c), for all of A1: 316 words and phrases in parts, and a recording in Pompon's voice for each of the 308 parts |
| 2026-12-31 | The recordings after A1 live on GitHub for now, beside the web version, and must move before the app charges money. They are out of the app itself. A unit also downloads the earlier recordings it reuses (6.6) |
| 2026-12-31 | Only Pompon's voice (5.2b): the phone's and browser's own voice is gone, with the `flutter_tts` package. A test fails if a unit the learner can open has a line without a recording |
| 2026-12-31 | A2 is recorded in Pompon's voice (1,627 clips, about 20 MB) and is no longer marked "Soon". A line that A1 or an earlier unit already says plays that clip |
| 2027-01-01 | Notes on stories, podcasts and their audio storage, with a reminder to raise them with Oyindamola before that work starts. Nothing built |
| 2027-01-01 | Review cards ask before they tell: say the word, then pick its meaning (4.4). "Show answer" is gone |
| 2027-01-01 | The phone's own speech recognition is the default speech check (5.4) for free and Premium learners. Azure scoring is only a suggested later extra. Nothing built |
| 2027-01-01 | A test build with every recorded unit and lesson open: "Run workflow" with `unlock_all` ticked, on Android APK or iOS IPA. Normal builds are unchanged |
| 2027-01-01 | Live calls and the daily goal: call minutes count towards the goal, and only the call limit ends a call (7.3). Decided with Oyindamola. Nothing built |
| 2027-01-02 | B1 is recorded in Pompon's voice (1,670 clips) and is no longer marked "Soon" |
| 2027-01-02 | Lip-sync (5.3): the sounds of every recording are timed by a French speech model, and consonants follow the shape of the vowel beside them |
| 2027-01-02 | Grammar reviews (5.7d): the rule card, and one grammar point at the start of each review lesson from A1 to B1 |
| 2027-01-02 | Step 5.7e: eight more sound stops, a colours lesson in A1 Unit 8, and notes on *a / à* and *ou / où* |
