import 'package:flutter_test/flutter_test.dart';

import 'package:stablemaster/domain/models/game_time.dart';

void main() {
  test('GameTime.copyWith updates specified fields and preserves others', () {
    const initial = GameTime(day: 1, phase: TimePhase.morning);

    final nextPhase = initial.copyWith(phase: TimePhase.evening);
    expect(nextPhase.day, 1);
    expect(nextPhase.phase, TimePhase.evening);

    final nextDay = initial.copyWith(day: 2);
    expect(nextDay.day, 2);
    expect(nextDay.phase, TimePhase.morning);

    final unchanged = initial.copyWith();
    expect(unchanged.day, 1);
    expect(unchanged.phase, TimePhase.morning);
  });
}
