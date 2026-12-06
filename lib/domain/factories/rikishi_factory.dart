// Real sumo caps foreign-born rikishi at one per stable (2002 rule).
// This factory generates Japanese rikishi only. Foreign recruitment is a
// separate, later mechanic requiring international scouting.

import 'dart:math';

import 'package:stablemaster/domain/data/name_pools.dart';
import 'package:stablemaster/domain/models/rikishi.dart';
import 'package:stablemaster/domain/factories/shikona_generator.dart';

/// Ability-point thresholds for tsukedashi entry, derived from the
/// 3–11 core band (mean ≈ 73, sd ≈ 8.5).
const _makushitaThreshold = 85;
const _sandanmeThreshold = 75;


/// Generates a randomized Japanese rookie [Rikishi] using [rng].
///
/// [existingNames] is not mutated; callers generating a batch must
/// accumulate each returned name into the set themselves.
    Rikishi generateRookie(
  Random rng, {
    required int rosterIndex,
     Set<String> existingNames = const {}
     }) {
  // 1 & 2. University first (determines age band), then age.
  final String? university = rng.nextDouble() < 0.20
      ? universities[rng.nextInt(universities.length)]
      : null;
  final int age = university == null
      ? 16 + rng.nextInt(5)
      : 21 + rng.nextInt(2);

  // 3. The ten ability stats.
  final int spirit = _rollAbilityStat(rng);
  final int composure = _rollAbilityStat(rng);
  final int discipline = _rollAbilityStat(rng);
  final int oshi = _rollAbilityStat(rng);
  final int yotsu = _rollAbilityStat(rng);
  final int tachiai = _rollAbilityStat(rng);
  final int footwork = _rollAbilityStat(rng);
  final int power = _rollAbilityStat(rng);
  final int balance = _rollAbilityStat(rng);
  final int stamina = _rollAbilityStat(rng);

  // 4. Rank derived from ability sum + university.
  final int abilityPoints =
      spirit +
      composure +
      discipline +
      oshi +
      yotsu +
      tachiai +
      footwork +
      power +
      balance +
      stamina;
  final String rank = _resolveRank(
    university: university,
    abilityPoints: abilityPoints,
  );

  // 5. Potential with age modifier, clamped to 8..20.
  final int potential = _rollPotential(rng, age);

  // 6. Metabolic efficiency.
  final int metabolicEfficiency = _rollHiddenTrait(rng);

  // 7. Height (cm), rounded to one decimal.
  final double rawHeight = rng.nextDouble() < 0.95
      ? 170.0 + rng.nextDouble() * 25.0
      : 196.0 + rng.nextDouble() * 9.0;
  final double heightCm = _roundOneDecimal(rawHeight);

  // 8. Weight (kg), derived from height and metabolism, clamped to 75..170.
  final double baseWeight = 80.0 + (heightCm - 170.0) * 0.8;
  final double rawWeight =
      baseWeight + rng.nextDouble() * 30.0 + (metabolicEfficiency - 10) * 0.5;
  final double weightKg = _roundOneDecimal(rawWeight.clamp(75.0, 170.0));

  // 9. Durability.
  final int durability = _rollHiddenTrait(rng);

  // 10. Three chore stats with age bonus, clamped to 0..20.
  final int cooking = _rollChoreStat(rng, age);
  final int cleaning = _rollChoreStat(rng, age);
  final int maintenance = _rollChoreStat(rng, age);

  // 11. Morale by rank.
  final double morale = _rollMorale(rng, rank);

  // 12. Name, hometown, and 32-char hex ID.
  final String name =  generateShikona(rng, existingNames: existingNames);
  final String hometown = hometowns[rng.nextInt(hometowns.length)];
  final String id = List.generate(
    16,
    (_) => rng.nextInt(256).toRadixString(16).padLeft(2, '0'),
  ).join();

  return Rikishi(
    name: name,
    id: id,
    hometown: hometown,
    nationality: 'Japanese',
    university: university,
    age: age,
    heightCm: heightCm,
    weightKg: weightKg,
    rank: rank,
    metabolicEfficiency: metabolicEfficiency,
    durability: durability,
    potential: potential,
    spirit: spirit,
    composure: composure,
    discipline: discipline,
    morale: morale,
    oshi: oshi,
    yotsu: yotsu,
    tachiai: tachiai,
    footwork: footwork,
    power: power,
    balance: balance,
    stamina: stamina,
    fatigue: 0.0,
    cooking: cooking,
    cleaning: cleaning,
    maintenance: maintenance,
  );
}

int _rollAbilityStat(Random rng) {
  return rng.nextDouble() < 0.95
      ? 3 + rng.nextInt(9)
      : 12 + rng.nextInt(4);
}

String _resolveRank({
  required String? university,
  required int abilityPoints,
}) {
  if (university == null) {
    return 'Jonokuchi';
  }
  if (abilityPoints >= _makushitaThreshold) {
    return 'Makushita';
  }
  if (abilityPoints >= _sandanmeThreshold) {
    return 'Sandanme';
  }
  return 'Jonokuchi';
}

int _rollPotential(Random rng, int age) {
  final double roll = rng.nextDouble();
  final int base;
  if (roll < 0.55) {
    base = 8 + rng.nextInt(5);
  } else if (roll < 0.90) {
    base = 13 + rng.nextInt(4);
  } else if (roll < 0.99) {
    base = 17 + rng.nextInt(3);
  } else {
    base = 20;
  }

  final int ageModifier;
  if (age <= 17) {
    ageModifier = 1;
  } else if (age == 18) {
    ageModifier = 0;
  } else if (age == 19) {
    ageModifier = -1;
  } else if (age == 20) {
    ageModifier = -2;
  } else {
    ageModifier = -3;
  }

  return (base + ageModifier).clamp(8, 20);
}

int _rollHiddenTrait(Random rng) {
  final double roll = rng.nextDouble();
  if (roll < 0.05) {
    return 1 + rng.nextInt(4);
  }
  if (roll < 0.95) {
    return 5 + rng.nextInt(12);
  }
  if (roll < 0.99) {
    return 17 + rng.nextInt(3);
  }
  return 20;
}

int _rollChoreStat(Random rng, int age) {
  final int base = rng.nextDouble() < 0.80
      ? 10 + rng.nextInt(7)
      : 3 + rng.nextInt(6);

  final int ageBonus;
  if (age <= 17) {
    ageBonus = 2;
  } else if (age <= 19) {
    ageBonus = 1;
  } else if (age == 20) {
    ageBonus = 0;
  } else {
    ageBonus = -1;
  }

  return (base + ageBonus).clamp(0, 20);
}

double _rollMorale(Random rng, String rank) {
  return switch (rank) {
    'Makushita' => 75.0 + rng.nextDouble() * 20.0,
    'Sandanme' => 65.0 + rng.nextDouble() * 20.0,
    _ => 55.0 + rng.nextDouble() * 20.0,
  };
}

double _roundOneDecimal(double value) => (value * 10).round() / 10.0;
