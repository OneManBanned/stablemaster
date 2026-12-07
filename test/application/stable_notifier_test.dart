import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:stablemaster/application/stable_notifier.dart';
import 'package:stablemaster/domain/models/game_time.dart';

void main() {
  late ProviderContainer container;

  setUp(() {
    container = ProviderContainer();
  });

  tearDown(() {
    container.dispose();
  });

  test('initial state is Day 1, Morning, with 20 uniquely named rookies', () {
    final state = container.read(stableProvider);

    expect(state.time.day, 1);
    expect(state.time.phase, TimePhase.morning);
    expect(state.roster.length, 20);
    expect(state.roster.map((r) => r.name).toSet().length, 20);
  });

  test('advanceTime increments day to 2 and keeps phase as morning', () {
    container.read(stableProvider.notifier).advanceTime();
    final state = container.read(stableProvider);

    expect(state.time.day, 2);
    expect(state.time.phase, TimePhase.morning);
  });
}
