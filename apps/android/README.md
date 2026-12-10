# Skill Showcase — Native Android (Kotlin)

The same Skill Showcase app, built natively for Android with Kotlin + Jetpack Compose (Material 3).

## What it does

- Header with title, favourites counter (★), and dark / light theme toggle
- Search box that live-filters the skill list
- Skills grouped by category; tap a chip to favourite / unfavourite it
- A counter with **+** / **−** / **Reset**

## Prerequisites

- Android Studio Hedgehog or newer (JDK 17 bundled)
- Android SDK 34, emulator or physical device

## Run

Open this folder in Android Studio, let Gradle sync, then press **Run**.

Or from the command line (Gradle wrapper jar not included — use a local Gradle 8.7+):

```bash
gradle :app:installDebug
```

## Files

- `app/src/main/java/com/artfudpro/mobilestarter/MainActivity.kt` — entry point, theme state
- `app/src/main/java/com/artfudpro/mobilestarter/ui/SkillShowcaseScreen.kt` — Compose UI: search, favourites, counter
- `app/src/main/java/com/artfudpro/mobilestarter/data/SkillsData.kt` — the 54 skills, grouped by category
