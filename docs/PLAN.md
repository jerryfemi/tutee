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
| State | Riverpod |
| Navigation | go_router (real URLs on web) |
| Look | Bleu Paris tokens: cobalt, coral, mint on sky white. Fredoka + Nunito. Squishy buttons on a solid edge. Same on every platform |
| Mascot | Pompon, animated with Rive (`assets/rive/pompon.riv`, state machine "State Machine 1", properties `talkPoseBool` and `visemes`). His orb rings show his state; no status text pills |
| Lesson content | JSON files bundled in `assets/content/`, so it works offline and needs no database |
| Pronunciation audio | Pre-generated MP3s in `assets/audio/`, in Pompon's voice. Browser/phone French voice as a fallback |
| Live conversation | Gemini Live API, real-time two-way speech. The app connects with a short-lived token from our backend |
| Backend | **Serverpod** (Dart), added in Phase 4. Free to develop locally; $5/month Serverpod Cloud Starter once online, $20 Growth for real traffic, custom domain and scheduled jobs |
| Cost control | Per-user daily live-minute limits, set by tier (free / paid), enforced by the backend |
| Not used | Firebase (removed), platform-adaptive widgets (not needed: the look is custom) |

---

## 2. Architecture

```
lib/
  main.dart                 Starts Rive, then the app (backend client added in Phase 4)
  app/
    app.dart                MaterialApp.router with the Tutee theme
    router.dart             All routes, including /dev/components
    providers.dart          Riverpod providers: repositories, content, progress
    theme.dart              ThemeData built from the tokens
    theme/tokens.dart       Colours, radius, spacing, motion, shadows (from the token file)
    theme/typography.dart   Fredoka and Nunito text styles
  core/
    services/audio_service.dart   Plays MP3 assets, falls back to a French TTS voice
    widgets/squishy_button.dart   SquishyPressable, SquishyButton, SquishyIconButton
    widgets/pompon/pompon.dart    Pompon (Rive), PomponController, mouth-shape names
    widgets/pompon/pompon_orb.dart  Pompon inside his state rings
    widgets/                      AsyncView, SpeakerButton
  data/
    models/                 Syllabus, Unit, Lesson, LessonItem, Exercise, RoleplayScenario,
                            VocabCard (+ SrsState), UserProgress
    repositories/           Content (from assets) and progress (local now, backend later)
  domain/
    srs/sm2.dart            Spaced-repetition scheduling (tested)
  features/
    home/ syllabus/ lesson/ tutor/ review/
    dev/components_screen.dart    Test bench for components and Pompon's states

assets/
  content/                  syllabus.json + one JSON file per unit
  audio/<level>/<unit>/     Pre-generated pronunciation audio
  rive/pompon.riv           Pompon

docs/
  PLAN.md                   This file: what to build, in what order
  CURRICULUM.md             What to teach, in what form
```

**Rules that keep it tidy**
- **Every colour, size and duration comes from `app/theme/tokens.dart`.** No hex values in screens.
- **Components first, then screens.** Screens are built from shared widgets in `core/widgets/`.
- **Content is data.** New units are JSON files; no Dart changes needed.
- **Screens never talk to storage directly.** They go through repositories, so moving progress to the backend changes one file.
- **The tutor's behaviour lives in `TutorPromptBuilder`.**

---

## 3. Phases

### Phase 1: Foundation (done)
- [x] Architecture, models, repositories, providers, router
- [x] Syllabus outline A1–C2 (`syllabus.json`)
- [x] A1 Unit 1 sample content (too thin: to be rewritten, see CURRICULUM.md)
- [x] Spaced-repetition scheduler with tests
- [x] Tutor instructions builder
- [x] French voice fallback picks a real French voice

### Phase 2: Design system and core screens (in progress)
- [x] Bleu Paris tokens, Fredoka/Nunito, app theme
- [x] Squishy button and icon button (press: 80 ms down, 160 ms spring back; reduce motion respected)
- [x] Pompon in Rive, with controller for talking and mouth shapes
- [x] Pompon orb: idle, listening, thinking, speaking
- [x] Components test bench at `/dev/components`
- [ ] Bundle Fredoka and Nunito as font files (offline, store-ready) instead of downloading them
- [ ] Remaining components: chat bubble, word chip, phrase card, live caption, level stop, stat tile, text field, tab bar
- [ ] App shell: phone tab bar (Home, Road, Practice, Me); phone layout centred on desktop
- [ ] First-version screens: Welcome, Sign up, Log in, Meet Pompon + mic, Your level, Goal and daily time, Home, Road to B2, Lesson intro, Repeat after me, Role-play, Lesson complete, Live session (look only), Session summary, My words, Settings
- [ ] Sheets: hint, word meaning, quit lesson, end session, "Help me say it"; mic-blocked screen

### Phase 3: Lessons that teach properly
- [ ] Rewrite A1 Unit 1 to the CURRICULUM.md lesson structure (30–60 exercises per lesson)
- [ ] Exercise player for the drill types in CURRICULUM.md, starting with the `model` ones, then word flash (`speedRound`), build it, fix it
- [ ] Audio script (`tool/`): reads a unit JSON, generates every item in Pompon's chosen Gemini voice, saves to `assets/audio/...`
- [ ] Lip-sync: mouth shapes from audio (e.g. `avatar_lipsync`), not from spelling
- [ ] "Repeat after me": record with `record`, transcribe, compare word by word
- [ ] Review screen with grade buttons; completed lesson items become review cards
- [ ] Top 1,000 words packs and the question-words mini-lesson

### Phase 4: Backend (Serverpod)
- [ ] Serverpod project next to the app (`tutee_server`, `tutee_client`), running locally with embedded Postgres
- [ ] Sign up and log in (email + Google, Apple on iOS)
- [ ] Progress and review cards saved on the server
- [ ] Tiers and daily live-minute limits per user
- [ ] Endpoint that hands out a single-session Gemini Live token after checking the limit

### Phase 5: Live conversation with Pompon
- [ ] Live session over Gemini Live using the token from Phase 4: always-on mic, interruptions, Pompon speaking with lip-sync
- [ ] Transcript with gentle inline corrections; mistakes saved to the review deck
- [ ] Session summary: minutes, mistakes, new words

### Phase 6: Store release
- [ ] Change the app id from `com.example.tutee` to the real one (e.g. `app.tutee`) before the first store upload
- [ ] App icons, splash screen, store screenshots, descriptions
- [ ] Privacy policy and terms (the app records voice: say how audio is used)
- [ ] Permissions: microphone text on iOS and Android (added), speech recognition if used
- [ ] In-app purchases for paid tiers (Apple and Google require their own billing in store apps)
- [ ] Builds: Android on Windows; iOS needs a Mac with Xcode and an Apple Developer account
- [ ] Deploy web + backend to Serverpod Cloud; load-test before public launch
- [ ] Rive file: hide the letter bubbles, confirm the licence, credit the creator if required

---

## 4. Running it

```bash
flutter pub get
flutter run -d chrome          # web
flutter run                    # a connected phone or emulator
flutter test
```

Open `/dev/components` (e.g. `http://localhost:<port>/#/dev/components`) to see every component and Pompon's states.

---

## 5. Open questions

- How many hours a day can learners realistically study? Sets the target dates.
- Which French first: France, Canada or West Africa? Decides Pompon's voice and accent instructions.
- Which Gemini voice is Pompon? Test a few before generating audio.
- Free vs paid: how many live minutes a day on each tier?

## 6. Change log

| Date | Change |
|---|---|
| 2026-12-13 | First plan: foundation, Firebase-based backend, web only |
| 2026-12-27 | Rewritten: web + iOS + Android, Serverpod instead of Firebase, Bleu Paris design system, Pompon in Rive, curriculum moved to CURRICULUM.md |
