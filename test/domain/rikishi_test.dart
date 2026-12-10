import 'package:flutter_test/flutter_test.dart';
import 'package:stablemaster/domain/models/rikishi.dart';
import 'package:stablemaster/domain/models/training_drill.dart';

import '../helpers/build_rikishi.dart';

final _maxedRikishi = buildRikishi();

void main() {
  test('Rikishi fields read back with their constructed values', () {
    expect(_maxedRikishi.name, 'Hakuho');
    expect(_maxedRikishi.id, 'hakuho-01');
    expect(_maxedRikishi.hometown, 'Ulaanbaatar');
    expect(_maxedRikishi.nationality, 'Mongolian');
    expect(_maxedRikishi.university, 'Meiji University');
    expect(_maxedRikishi.age, 25);
    expect(_maxedRikishi.heightCm, 190.0);
    expect(_maxedRikishi.weightKg, 180.0);
    expect(_maxedRikishi.rank, 'Yokozuna');
    expect(_maxedRikishi.metabolicEfficiency, 100);
    expect(_maxedRikishi.durability, 100);
    expect(_maxedRikishi.potential, 100);
    expect(_maxedRikishi.spirit, 100);
    expect(_maxedRikishi.composure, 100);
    expect(_maxedRikishi.discipline, 100);
    expect(_maxedRikishi.morale, 100.0);
    expect(_maxedRikishi.oshi, 100);
    expect(_maxedRikishi.yotsu, 100);
    expect(_maxedRikishi.tachiai, 100);
    expect(_maxedRikishi.footwork, 100);
    expect(_maxedRikishi.power, 100);
    expect(_maxedRikishi.balance, 100);
    expect(_maxedRikishi.stamina, 100);
    expect(_maxedRikishi.fatigue, 0.0);
    expect(_maxedRikishi.cooking, 100);
    expect(_maxedRikishi.cleaning, 100);
    expect(_maxedRikishi.maintenance, 100);
    expect(_maxedRikishi.assignedDrill, TrainingDrill.rest);
  });

  test('two const Rikishi instances with identical values are identical', () {
    const first = Rikishi(
      name: 'Hakuho',
      id: 'hakuho-01',
      hometown: 'Ulaanbaatar',
      nationality: 'Mongolian',
      university: 'Meiji University',
      age: 25,
      heightCm: 190.0,
      weightKg: 180.0,
      rank: 'Yokozuna',
      metabolicEfficiency: 100,
      durability: 100,
      potential: 100,
      spirit: 100,
      composure: 100,
      discipline: 100,
      morale: 100.0,
      oshi: 100,
      yotsu: 100,
      tachiai: 100,
      footwork: 100,
      power: 100,
      balance: 100,
      stamina: 100,
      fatigue: 0.0,
      cooking: 100,
      cleaning: 100,
      maintenance: 100,
      assignedDrill: TrainingDrill.rest,
    );

    const duplicate = Rikishi(
      name: 'Hakuho',
      id: 'hakuho-01',
      hometown: 'Ulaanbaatar',
      nationality: 'Mongolian',
      university: 'Meiji University',
      age: 25,
      heightCm: 190.0,
      weightKg: 180.0,
      rank: 'Yokozuna',
      metabolicEfficiency: 100,
      durability: 100,
      potential: 100,
      spirit: 100,
      composure: 100,
      discipline: 100,
      morale: 100.0,
      oshi: 100,
      yotsu: 100,
      tachiai: 100,
      footwork: 100,
      power: 100,
      balance: 100,
      stamina: 100,
      fatigue: 0.0,
      cooking: 100,
      cleaning: 100,
      maintenance: 100,
      assignedDrill: TrainingDrill.rest,
    );

    expect(identical(first, duplicate), isTrue);
  });

  test('copyWith updates specified fields and preserves all others', () {
    final original = buildRikishi();

    final updated = original.copyWith(
      age: 26,
      weightKg: 185.5,
      spirit: 18,
    );

    // Three changed fields have the new values.
    expect(updated.age, 26);
    expect(updated.weightKg, 185.5);
    expect(updated.spirit, 18);

    // Unchanged fields still have their original values.
    expect(updated.name, original.name);
    expect(updated.id, original.id);
    expect(updated.university, original.university);
    expect(updated.rank, original.rank);
    expect(updated.morale, original.morale);
    expect(updated.power, original.power);
    expect(updated.cooking, original.cooking);

    // Original instance remains unchanged.
    expect(original.age, 25);
    expect(original.weightKg, 180.0);
    expect(original.spirit, 100);
  });

  test('copyWith can explicitly clear nullable university to null', () {
    final original = buildRikishi(university: 'Meiji University');

    final cleared = original.copyWith(university: null);

    expect(cleared.university, isNull);
    expect(original.university, 'Meiji University');
  });
}
