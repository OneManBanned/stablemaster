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
}
