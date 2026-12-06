import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:stablemaster/domain/data/name_pools.dart';
import 'package:stablemaster/domain/factories/shikona_generator.dart';

void main() {
  group('generateShikona', () {
    test('format: starts with Waka, lowercase after first char, matches pattern', () {
      final rng = Random(1);
      final pattern = RegExp(r'^Waka(no)?[a-z]+$');

      for (int i = 0; i < 200; i++) {
        final name = generateShikona(rng, existingNames: const {});
        expect(name.startsWith('Waka'), isTrue);
        expect(name.substring(1), equals(name.substring(1).toLowerCase()));
        expect(pattern.hasMatch(name), isTrue);
      }
    });

    test('particle frequency: ~30% contain "no" after Waka', () {
      final rng = Random(7);
      int withNoCount = 0;

      for (int i = 0; i < 1000; i++) {
        final name = generateShikona(rng, existingNames: const {});
        if (name.startsWith('Wakano')) {
          withNoCount++;
        }
      }

      expect(withNoCount, inInclusiveRange(250, 350));
    });

    test('uniqueness: 100 generated names are all distinct', () {
      final rng = Random(99);
      final existingNames = <String>{};

      for (int i = 0; i < 100; i++) {
        final name = generateShikona(rng, existingNames: existingNames);
        existingNames.add(name);
      }

      expect(existingNames.length, equals(100));
    });

    test('determinism: same seed produces identical sequence', () {
      final firstRun = <String>[];
      final secondRun = <String>[];

      final rng1 = Random(42);
      for (int i = 0; i < 10; i++) {
        firstRun.add(generateShikona(rng1, existingNames: const {}));
      }

      final rng2 = Random(42);
      for (int i = 0; i < 10; i++) {
        secondRun.add(generateShikona(rng2, existingNames: const {}));
      }

      expect(secondRun, equals(firstRun));
    });

    test('collision handling: throws StateError when all combinations are taken', () {
      final allNames = <String>{
        for (final ending in shikonaEndings) ...[
          'Waka$ending',
          'Wakano$ending',
        ],
      };

      expect(allNames.length, equals(120));
      expect(
        () => generateShikona(Random(123), existingNames: allNames),
        throwsStateError,
      );
    });
  });
}
