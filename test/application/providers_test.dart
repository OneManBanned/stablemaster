import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:stablemaster/application/providers.dart';

void main() {
  late ProviderContainer container;

  setUp(() {
    container = ProviderContainer();
  });

  tearDown(() {
    container.dispose();
  });

  test('rosterProvider generates 20 uniquely named rookies', () {
    final roster = container.read(rosterProvider);

    expect(roster.length, 20);
    expect(roster.map((r) => r.name).toSet().length, 20);
  });
}
