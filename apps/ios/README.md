# Skill Showcase — Native iOS (Swift)

The same Skill Showcase app, built natively for iOS with Swift + SwiftUI.

## What it does

- Header with title, favourites counter (★), and dark / light theme toggle
- Search box that live-filters the skill list
- Skills grouped by category; tap a chip to favourite / unfavourite it
- A counter with **+** / **−** / **Reset**

## Prerequisites

- macOS with Xcode 15+ (iOS 17 SDK)
- iPhone simulator or a physical iPhone

## Run

Open `MobileStarter.xcodeproj` in Xcode, pick a simulator, and press **Run** (⌘R).

The project is a standard Xcode project (`MobileStarter.xcodeproj/project.pbxproj`, hand-written in the usual Xcode format). Open it in Xcode once to let Xcode normalise the project file if needed.

## Files

- `MobileStarter/MobileStarterApp.swift` — app entry point (`@main`)
- `MobileStarter/ContentView.swift` — SwiftUI UI: search, favourites, counter, theme toggle, plus a `FlowLayout` for the skill chips
- `MobileStarter/SkillsData.swift` — the 54 skills, grouped by category
- `MobileStarter/Assets.xcassets/` — app icon set (placeholder entries; add your icon images)
