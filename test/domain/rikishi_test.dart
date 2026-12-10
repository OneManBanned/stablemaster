import 'package:flutter_test/flutter_test.dart';
import 'package:stablemaster/domain/models/rikishi.dart';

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
    expect(_maxedRikishi.metabolicEfficiency, 20);
    expect(_maxedRikishi.durability, 20);
    expect(_maxedRikishi.potential, 20);
    expect(_maxedRikishi.spirit, 20);
    expect(_maxedRikishi.composure, 20);
    expect(_maxedRikishi.discipline, 20);
    expect(_maxedRikishi.morale, 100.0);
    expect(_maxedRikishi.oshi, 20);
    expect(_maxedRikishi.yotsu, 20);
    expect(_maxedRikishi.tachiai, 20);
    expect(_maxedRikishi.footwork, 20);
    expect(_maxedRikishi.power, 20);
    expect(_maxedRikishi.balance, 20);
    expect(_maxedRikishi.stamina, 20);
    expect(_maxedRikishi.fatigue, 0.0);
    expect(_maxedRikishi.cooking, 20);
    expect(_maxedRikishi.cleaning, 20);
    expect(_maxedRikishi.maintenance, 20);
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
      metabolicEfficiency: 20,
      durability: 20,
      potential: 20,
      spirit: 20,
      composure: 20,
      discipline: 20,
      morale: 100.0,
      oshi: 20,
      yotsu: 20,
      tachiai: 20,
      footwork: 20,
      power: 20,
      balance: 20,
      stamina: 20,
      fatigue: 0.0,
      cooking: 20,
      cleaning: 20,
      maintenance: 20,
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
      metabolicEfficiency: 20,
      durability: 20,
      potential: 20,
      spirit: 20,
      composure: 20,
      discipline: 20,
      morale: 100.0,
      oshi: 20,
      yotsu: 20,
      tachiai: 20,
      footwork: 20,
      power: 20,
      balance: 20,
      stamina: 20,
      fatigue: 0.0,
      cooking: 20,
      cleaning: 20,
      maintenance: 20,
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
    expect(original.spirit, 20);
  });

  test('copyWith can explicitly clear nullable university to null', () {
    final original = buildRikishi(university: 'Meiji University');

    final cleared = original.copyWith(university: null);

    expect(cleared.university, isNull);
    expect(original.university, 'Meiji University');
  });
}
