# Skill Showcase — React Native (Expo)

The same Skill Showcase app, built with React Native + TypeScript via Expo.

## What it does

- Header with title, favourites counter (★), and dark / light theme toggle
- Search box that live-filters the skill list
- Skills grouped by category; tap a chip to favourite / unfavourite it
- A counter with **+** / **−** / **Reset**

## Prerequisites

- Node.js 18+
- Expo Go on a phone, or an Android emulator / iOS simulator

## Run

```bash
npm install
npx expo start
```

Then scan the QR code with Expo Go, or press `a` (Android) / `i` (iOS).

## Typecheck

```bash
npm run typecheck
```

## Files

- `App.tsx` — app, theme toggle, search, favourites, counter
- `src/data.ts` — the 54 skills, grouped by category
- `src/theme.ts` — light / dark theme
- `src/components/SkillChip.tsx` — tappable skill chip
