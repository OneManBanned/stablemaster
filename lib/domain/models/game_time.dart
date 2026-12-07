/// Time of day within the stable's daily cycle.
enum TimePhase { morning, afternoon, evening }

/// Immutable representation of the current in-game day and phase.
class GameTime {
  const GameTime({required this.day, required this.phase});

  final int day;
  final TimePhase phase;

  GameTime copyWith({int? day, TimePhase? phase}) {
    return GameTime(
      day: day ?? this.day,
      phase: phase ?? this.phase,
    );
  }
}
