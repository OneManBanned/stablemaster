import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:stablemaster/domain/models/rikishi.dart';

/// Exposes a static sample [Rikishi] for UI development and verification.
final sampleRikishiProvider = Provider<Rikishi>(
  (ref) => const Rikishi(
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
  ),
);
