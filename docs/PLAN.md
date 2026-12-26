# Tutee: build plan

A French learning app (Flutter web) that takes a complete beginner from A1 toward B2, with an AI voice tutor for speaking practice.

**Goal for the learner:** B2 in about six months at roughly 3.5 hours of study a day (A1 by month 1, A2 by month 2, B1 by month 4, B2 by month 6).
**Goal for the app:** make every lesson follow the same loop, so the learner hears, understands, practises, speaks and reviews every new piece of French.

---

## 1. How the app teaches

Every lesson follows five steps:

1. **Hear it.** Each word or sentence has a speaker icon with native audio.
2. **Understand.** A short English note (meaning, usage, register).
3. **Practice.** Tap exercises: multiple choice, listen and choose, fill the gap, match.
4. **Say it.** "Repeat after me", then a live role-play with the AI tutor at the end of each unit.
5. **Review.** Spaced repetition (SM-2) brings each word back just before it's forgotten.

These run alongside the units:

| Track | Levels | What |
|---|---|---|
| Pronunciation | A1–A2 | Sounds, nasal vowels, liaison, silent letters |
| Top 1,000 words | A1–B1 | About 10 new words a day as review cards |
| Slang | A2–B2 | About 150 everyday informal expressions, with the formal equivalent |
| Live tutor | A1–C2 | One role-play per unit, using only that level's vocabulary |

The full unit list for every level is in `assets/content/syllabus.json` (and on the Whiteboard).

---

## 2. Architecture

Feature-first folders, with plain Dart models (no code generation) and Riverpod for state.

```
lib/
  main.dart                   App entry; Firebase init goes here in Phase 2
  app/
    app.dart                  MaterialApp.router
    router.dart               go_router routes (real URLs on web)
    theme.dart                Material 3 theme
    providers.dart            Riverpod providers: repositories, content, progress
  core/
    services/audio_service.dart   Plays MP3 asset, falls back to browser French TTS
    widgets/                      Shared widgets (AsyncView, SpeakerButton)
  data/
    models/                   Syllabus, Unit, Lesson, LessonItem, Exercise,
                              RoleplayScenario, VocabCard (+ SrsState), UserProgress
    repositories/
      content_repository.dart     Loads syllabus and units from assets/content/
      progress_repository.dart    Saves progress and cards (local now, Firestore later)
  domain/
    srs/sm2.dart              Spaced-repetition scheduling (pure Dart, tested)
  features/
    home/                     Home screen
    syllabus/                 Course overview and unit screen
    lesson/                   Lesson screen (items + speaker icons; exercises next)
    tutor/                    Tutor screen + TutorPromptBuilder (system prompt)
    review/                   Review screen (placeholder)

assets/
  content/syllabus.json       Every level and unit (contentPath set when written)
  content/a1/unit_01.json     First full unit: 4 lessons, exercises, role-play
  audio/a1/u01/               Pre-generated MP3s for unit 1 (empty for now)
```

**Why it's built this way:**
- **Content is data, not code.** Lessons are JSON files in `assets/`, so new units need no Dart changes. Add the file, set `contentPath` in `syllabus.json`, and list the folder in `pubspec.yaml`.
- **No Firebase Storage needed.** Content and audio ship as app assets and are served by Firebase Hosting (free Spark plan).
- **Repositories hide storage.** Screens never touch `shared_preferences` or Firestore directly, so moving progress to Firestore later only changes `progress_repository.dart`.
- **The tutor's behaviour lives in one place.** `TutorPromptBuilder` turns a unit and its role-play into the system prompt: level, allowed vocabulary, and how to handle mistakes, English, silence and off-topic answers.

### Content format (short version)

- `Unit`: id, level, number, title, goals, lessons, roleplay
- `Lesson`: id, title, items, exercises
- `LessonItem`: id, type (word, phrase, sentence, grammar, dialogue), french, english, audio, note, example, speaker
- `Exercise`: id, type (multipleChoice, listenAndChoose, fillGap, repeatAfterMe, match), prompt, answer, options, pairs, itemId, audio, hint
- `RoleplayScenario`: setting, aiRole, learnerGoal, openingLine, targetPhrases, maxTurns

Ids: units `a1-u01`, lessons `a1-u01-l1`, exercises `a1-u01-l1-e1`. Audio: `assets/audio/<level>/<unit>/<name>.mp3`.

---

## 3. Packages

| Package | Used for |
|---|---|
| flutter_riverpod | State management |
| go_router | Navigation and web URLs |
| just_audio | Playing pre-generated MP3s |
| flutter_tts | Fallback French voice from the browser |
| record | Recording the learner's voice (repeat-after-me, live tutor) |
| shared_preferences | Local progress until Firestore is set up |
| firebase_core, firebase_auth, cloud_firestore | Login and synced progress (Phase 2) |
| firebase_ai | Gemini Live voice tutor (Phase 3) |

---

## 4. Phases

### Phase 1: Foundation (done)
- [x] Folder architecture, models, repositories, providers, router, theme
- [x] Full syllabus outline A1–C2 (`syllabus.json`)
- [x] A1 Unit 1 content: greetings, names, how are you, être, and a party role-play
- [x] Lesson screen with speaker icons (TTS fallback until MP3s exist)
- [x] SM-2 scheduler with tests
- [x] Tutor system-prompt builder (visible in the tutor screen's debug panel)

### Phase 2: Exercises, audio and accounts
- [ ] Exercise player: multiple choice, listen and choose, fill the gap, match
- [ ] Audio script (in `tool/`) that reads a unit JSON, calls Gemini TTS for every item, and saves MP3s to `assets/audio/...`
- [ ] Generate Unit 1 audio and pick the voice (test a few in AI Studio)
- [ ] Firebase project: `flutterfire configure`, Anonymous + Google sign-in
- [ ] Move progress and cards to Firestore (`users/{uid}/progress`, `users/{uid}/cards`)
- [ ] Deploy to Firebase Hosting

### Phase 3: Speaking
- [ ] "Repeat after me": record with `record`, transcribe, compare with the target phrase
- [ ] Gemini Live tutor via `firebase_ai`: mic streaming, audio playback, interruptions
- [ ] Turn on transcripts; save the learner's mistakes into the `mistakes` review deck
- [ ] Turn on App Check before sharing the link

### Phase 4: Review and decks
- [ ] Review screen: due cards, grade buttons (again, hard, good, easy)
- [ ] Lesson items become review cards when a lesson is completed
- [ ] Top 1,000 words deck (`assets/content/decks/core1000.json`)
- [ ] Slang deck (`assets/content/decks/slang.json`), unlocked at A2

### Phase 5: The rest of A1, then A2
- [ ] Write Units 2–10 and the A1 practice exam
- [ ] Your friend uses it daily for a week; fix what's annoying
- [ ] Streaks, daily goal, simple stats
- [ ] Then A2 content, one unit at a time

---

## 5. Open questions

- How many hours a day can the learner actually study? This sets the realistic target date.
- Which French: France, Canada or West Africa? This decides the tutor's voice and accent instructions.
- Which Gemini voice for the tutor and the audio? Test before generating all the audio.

## 6. Running it

```bash
flutter pub get
flutter run -d chrome
flutter test
```
