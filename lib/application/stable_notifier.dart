import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:stablemaster/domain/factories/rikishi_factory.dart';
import 'package:stablemaster/domain/models/game_time.dart';
import 'package:stablemaster/domain/models/rikishi.dart';
import 'package:stablemaster/domain/models/stable_state.dart';

const _rosterSize = 20;

/// Manages the centralized [StableState] for the player's stable.
class StableNotifier extends Notifier<StableState> {
  @override
  StableState build() {
    final rng = Random(42);
    final names = <String>{};
    final roster = <Rikishi>[];
    for (var i = 0; i < _rosterSize; i++) {
      final rookie = generateRookie(
        rng,
        rosterIndex: i,
        existingNames: names,
      );
      names.add(rookie.name);
      roster.add(rookie);
    }
    return StableState(
      time: const GameTime(day: 1, phase: TimePhase.morning),
      roster: List.unmodifiable(roster),
    );
  }

  /// Advances the game clock to the next day.
  void advanceTime() {
    // Phase cycling will be implemented when daily simulation is added.
    state = state.copyWith(
      time: state.time.copyWith(
        day: state.time.day + 1,
        phase: TimePhase.morning,
      ),
    );
  }
}

/// Exposes the centralized [StableState] and its [StableNotifier].
final stableProvider = NotifierProvider<StableNotifier, StableState>(
  StableNotifier.new,
);
