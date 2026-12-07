Heya (Stablemaster)

## Project Overview
A turn-based sumo stable management game for mobile, built with Flutter.
The player runs a sumo stable (`heya`): feeding, training, and housing a roster
of wrestlers, managing finances and staff, and watching them compete in
tournaments. The core loop is care → train → manage → simulate. The `heya`
screen is the central hub, presented as a side-view, Fallout Shelter-style
layout with a day/night cycle. Tone is kawaii but authentic to sumo tradition:
real terminology, with tooltips explaining terms in plain language.

Inspirations: Football Manager (turn-based management, stat screens, text
simulation), Tamagotchi (care layer, needs, morale), Fallout Shelter (side-view
stable UI, room management).

## Tech Stack
- Flutter 3.50.x (stable channel) / Dart 3.14.x
- State management: Riverpod (`Notifier` / `AsyncNotifier`, not `StateNotifier`)
- Target: mobile only (iOS and Android)

## Architecture (Hard Boundary)
- `lib/domain/` — Pure Dart. **No Flutter imports.** Game models (`Rikishi`,
  `StableState`, `GameTime`, `MatchResult`), the match simulation engine, training
  progression, and game rules.
- `lib/data/` — Repositories and persistence (save/load).
- `lib/application/` — Riverpod notifiers and providers. Bridges domain to UI.
- `lib/presentation/` — Flutter widgets and screens only. Knows nothing about
  simulation internals.

Do not import `flutter/material.dart` into `domain/`. Do not put game rules
inside widgets. If a rule changes, it changes in `domain/`, not in the UI.

## Build & Test Commands
- Run all tests: `flutter test`
- Run one test file: `flutter test test/domain/<file>_test.dart`
- Analyze: `flutter analyze`
- Android builds require NDK `28.2.13676358`; install via SDK Manager if missing.
- Do not upgrade Flutter or package versions unless explicitly asked.

## Code Style
- Domain classes are immutable where possible; prefer `const` constructors.
- New domain logic must ship with a unit test in `test/domain/`.
- Prefer small, composable widgets over large build methods.
- Dispose subscriptions and controllers; check `context.mounted` after `await`.

## Domain Notes
- Fatigue and morale are condition gauges, not ability.
- `rank` is a String placeholder; do not extend its format without asking.
- Match sim must be deterministic; seed RNG in tests.
- Stat caps and decay rates are design decisions; do not tune without asking.
- `metabolicEfficiency`, `potential`, and `durability` are hidden attributes; never render
  them on the Sumo Card.
- `potential` is a shared growth budget across ability stats, not a per-stat
  ceiling.
  - Time is modelled as `GameTime` (day + `TimePhase`). Phases cycle
  morning → afternoon → evening, then the day increments.