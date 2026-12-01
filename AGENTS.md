# AGENTS.md — Heya (Stablemaster)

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
- Flutter 3.50 / Dart 3.14
- State management: Riverpod (`Notifier` / `AsyncNotifier`, not `StateNotifier`)
- Target: mobile only (iOS and Android)

## Architecture (Hard Boundary)
- `lib/domain/` — Pure Dart. **No Flutter imports.** Game models (Wrestler,
  Stable, DayState, MatchResult), the match simulation engine, training
  progression, and game rules. This layer is the source of truth.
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
- Do not upgrade Flutter or package versions unless explicitly asked.

## Code Style
- Domain classes are immutable where possible; prefer `const` constructors.
- New domain logic must ship with a unit test in `test/domain/`.
- Prefer small, composable widgets over large build methods.
- Dispose subscriptions and controllers; check `context.mounted` after `await`.

## Domain Notes
- Stats per wrestler: weight, height, power, footwork, balance, technique,
  stamina, spirit, morale. Plus chore-related stats (e.g. cooking, cleaning,
  maintenance) that degrade as a wrestler rises in rank.
- Match tactics centre on two styles: *oshi* (pushing/thrusting) and *yotsu*
  (belt grappling). The *tachiai* (initial charge) and the *henka* (sidestep)
  are tactical choices with their own risk/reward.
- The match simulator must be deterministic given the same inputs; seed RNG
  in tests. No hidden randomness.
- Stat caps, fatigue decay rates, and Care Mistake thresholds are design
  decisions, not implementation details. Do not tune them without asking.
- `Wrestler` stat names are part of the UI contract (the Sumo Card). Rename
  only with an explicit migration task.
