# Skill Showcase — Flutter

The same Skill Showcase app, built with Flutter + Dart.

## What it does

- Header with title, favourites counter (★), and dark / light theme toggle
- Search box that live-filters the skill list
- Skills grouped by category; tap a chip to favourite / unfavourite it
- A counter with **+** / **−** / **Reset**

## Prerequisites

- Flutter SDK 3.2+ (`flutter doctor` to check)
- Android Studio / Xcode for emulators, or a physical device

## Run

```bash
flutter pub get
flutter run
```

## Test / analyze

```bash
flutter test
flutter analyze
```

## Files

- `lib/main.dart` — app, theme toggle, search, favourites, counter
- `lib/data.dart` — the 54 skills, grouped by category
- `test/widget_test.dart` — smoke test: search filters, counter increments
