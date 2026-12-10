import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:stablemaster/domain/factories/rikishi_factory.dart';
import 'package:stablemaster/domain/models/rikishi.dart';

void _expectRikishiEquals(Rikishi a, Rikishi b) {
  expect(a.name, b.name);
  expect(a.id, b.id);
  expect(a.hometown, b.hometown);
  expect(a.nationality, b.nationality);
  expect(a.university, b.university);
  expect(a.age, b.age);
  expect(a.heightCm, b.heightCm);
  expect(a.weightKg, b.weightKg);
  expect(a.rank, b.rank);
  expect(a.metabolicEfficiency, b.metabolicEfficiency);
  expect(a.durability, b.durability);
  expect(a.potential, b.potential);
  expect(a.spirit, b.spirit);
  expect(a.composure, b.composure);
  expect(a.discipline, b.discipline);
  expect(a.morale, b.morale);
  expect(a.oshi, b.oshi);
  expect(a.yotsu, b.yotsu);
  expect(a.tachiai, b.tachiai);
  expect(a.footwork, b.footwork);
  expect(a.power, b.power);
  expect(a.balance, b.balance);
  expect(a.stamina, b.stamina);
  expect(a.fatigue, b.fatigue);
  expect(a.cooking, b.cooking);
  expect(a.cleaning, b.cleaning);
  expect(a.maintenance, b.maintenance);
}

void main() {
  test('generated rookies satisfy all field bounds and formats', () {
    final rng = Random(123);
    final hexIdPattern = RegExp(r'^[0-9a-f]{32}$');

    for (var i = 0; i < 200; i++) {
      final rikishi = generateRookie(rng, rosterIndex: i);

      expect(rikishi.age, inInclusiveRange(16, 22));
      expect(rikishi.heightCm, inInclusiveRange(170.0, 205.0));
      expect(rikishi.weightKg, inInclusiveRange(75.0, 170.0));
      expect(rikishi.nationality, 'Japanese');
      expect(rikishi.id, matches(hexIdPattern));

      expect(RegExp(r'^Waka(no)?[a-z]+$').hasMatch(rikishi.name), isTrue); 
      expect(rikishi.potential, inInclusiveRange(0, 100));
      expect(rikishi.metabolicEfficiency, inInclusiveRange(0, 100));
      expect(rikishi.durability, inInclusiveRange(0, 100));

      for (final stat in [
        rikishi.spirit,
        rikishi.composure,
        rikishi.discipline,
        rikishi.oshi,
        rikishi.yotsu,
        rikishi.tachiai,
        rikishi.footwork,
        rikishi.power,
        rikishi.balance,
        rikishi.stamina,
        rikishi.cooking,
        rikishi.cleaning,
        rikishi.maintenance,
      ]) {
        expect(stat, inInclusiveRange(0, 100));
      }

      expect(rikishi.morale, inInclusiveRange(0.0, 100.0));
      expect(rikishi.fatigue, inInclusiveRange(0.0, 100.0));
    }
  });

  test('generateRookie is deterministic for a given seed and rosterIndex', () {
    final rngA = Random(42);
    final firstBatch = [
      for (var i = 0; i < 5; i++) generateRookie(rngA, rosterIndex: i),
    ];

    final rngB = Random(42);
    final secondBatch = [
      for (var i = 0; i < 5; i++) generateRookie(rngB, rosterIndex: i),
    ];

    for (var i = 0; i < 5; i++) {
      _expectRikishiEquals(firstBatch[i], secondBatch[i]);
    }
  });

  test('generated rookie IDs are unique across 200 rookies', () {
    final rng = Random(99);
    final ids = [
      for (var i = 0; i < 200; i++) generateRookie(rng, rosterIndex: i).id,
    ];

    expect(ids.toSet().length, 200);
  });

  test('rank and morale invariants hold across 500 rookies', () {
    final rng = Random(777);

    for (var i = 0; i < 500; i++) {
      final rikishi = generateRookie(rng, rosterIndex: i);

      if (rikishi.university == null) {
        expect(rikishi.rank, 'Jonokuchi');
      }
      if (rikishi.rank == 'Makushita' || rikishi.rank == 'Sandanme') {
        expect(rikishi.university, isNotNull);
      }
      if (rikishi.rank == 'Makushita') {
        expect(rikishi.morale, inInclusiveRange(75.0, 95.0));
      }
      if (rikishi.rank == 'Jonokuchi') {
        expect(rikishi.morale, inInclusiveRange(55.0, 75.0));
      }
    }
  });

 test('a generated batch has unique names', () {
    final rng = Random(42);
    final names = <String>{};
    final rookies = <Rikishi>[];
    for (var i = 0; i < 20; i++) {
      final rookie = generateRookie(
        rng,
        rosterIndex: i,
        existingNames: names,
      );
      names.add(rookie.name);
      rookies.add(rookie);
    }
    expect(names.length, 20);
    expect(rookies.map((r) => r.name).toSet().length, 20);
  });
} 

