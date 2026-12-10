# mobile-starter

The **same demo app built 4 times for mobile** — once per mobile stack — so you can start a real mobile project in minutes and compare the approaches on identical features, data, and styling.

Demo app: **Skill Showcase**

## What the demo does (identical in all 4 apps)

- Header with title, a favourites counter, and a dark / light theme toggle
- Search box that live-filters the skill list
- Skills grouped by category: Frontend, Backend, Mobile, Database, Blockchain, Design & Creative, Content & Business
- Tap a skill to favourite / unfavourite it (★), with a favourites counter
- A simple counter with **+** / **−** / **Reset**

All 54 skills from the profile are included — see each app's data file (`lib/data.dart`, `src/data.ts`, `data/SkillsData.kt`, `SkillsData.swift`).

## Comparison

| App | Approach | Language | UI | Run |
| --- | --- | --- | --- | --- |
| `apps/flutter` | Flutter (cross-platform, one codebase) | Dart | Material widgets | `flutter pub get && flutter run` |
| `apps/react-native` | React Native via Expo (cross-platform, one codebase) | TypeScript | React Native components | `npm install && npx expo start` |
| `apps/android` | Native Android | Kotlin | Jetpack Compose / Material 3 | Open in Android Studio, press Run |
| `apps/ios` | Native iOS | Swift | SwiftUI | Open in Xcode, press Run |

## When to choose which

- **Flutter** — fastest way to ship the same app on Android + iOS (+ web/desktop) from one Dart codebase.
- **React Native (Expo)** — best if your team already knows React / TypeScript; shares patterns with the `frontend-playground` React app.
- **Native Android (Kotlin)** — best performance and full access to Android APIs, Jetpack libraries, and Play Store tooling.
- **Native iOS (Swift)** — best performance and full access to iOS APIs, App Store tooling, and Apple design conventions.

## Folder structure

```
mobile-starter/
├── apps/
│   ├── flutter/       # Flutter + Dart
│   ├── react-native/  # React Native + TypeScript (Expo)
│   ├── android/       # Native Android + Kotlin + Jetpack Compose
│   └── ios/           # Native iOS + Swift + SwiftUI
├── README.md
├── LICENSE
└── .gitignore
```

## How to run each app

See the README inside each app folder — each one lists its prerequisites, install steps, and how to run on a device / emulator / simulator.

## License

MIT — see [LICENSE](LICENSE).
