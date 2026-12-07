import 'package:stablemaster/domain/models/game_time.dart';
import 'package:stablemaster/domain/models/rikishi.dart';

/// Immutable snapshot of the player's stable state.
class StableState {
  const StableState({required this.time, required this.roster});

  final GameTime time;
  final List<Rikishi> roster;

  StableState copyWith({GameTime? time, List<Rikishi>? roster}) {
    return StableState(
      time: time ?? this.time,
      roster: roster ?? this.roster,
    );
  }
}
