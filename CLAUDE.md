# Tutee

A French learning app (A1 to B2 first) with Pompon, an animated tutor you talk to out loud. Flutter, for web, iOS and Android.

## Read first
- `docs/PLAN.md`: architecture, coding rules, and the **next step** to build
- `docs/PRODUCT.md`: who it is for and what it must never do
- `docs/DESIGN.md`: read before any UI work
- `docs/CURRICULUM.md`: read before writing lessons or drills

## Done means
Run all of these and fix what fails before saying a step is finished:

```bash
dart run build_runner build   # only after changing a model or provider
flutter analyze
flutter test
```

For UI work, also open `/dev/components` in Chrome (`flutter run -d chrome`), use the new piece, and check it at phone width (390px). Say plainly what you could not check.

## Always
- Riverpod with hooks, `@riverpod` and Freezed. Never edit `*.g.dart` or `*.freezed.dart`.
- Colours, sizes and durations come from `lib/app/theme/tokens.dart`. Icons come from `AppIcons`.
- Every new component goes on the test bench and gets a test.
- When a step is done, tick it in `docs/PLAN.md`, move "Next step", and add a change log line.

## Ask first
- A new package, a paid service, or a change to a decision in `docs/PLAN.md`
- Deleting lesson content or saved progress

## Never
- Put an API key in the code. The Gemini key stays on the backend.
