import 'package:stablemaster/domain/models/training_drill.dart';

/// Domain model representing a sumo wrestler (rikishi).
class Rikishi {
  const Rikishi({
    required this.name,
    required this.id,
    required this.hometown,
    required this.nationality,
    this.university,
    required this.age,
    required this.heightCm,
    required this.weightKg,
    required this.rank,
    required this.metabolicEfficiency,
    required this.durability,
    required this.potential,
    required this.spirit,
    required this.composure,
    required this.discipline,
    required this.morale,
    required this.oshi,
    required this.yotsu,
    required this.tachiai,
    required this.footwork,
    required this.power,
    required this.balance,
    required this.stamina,
    required this.fatigue,
    required this.cooking,
    required this.cleaning,
    required this.maintenance,
    required this.assignedDrill,
  }) : assert(
         metabolicEfficiency >= 0 && metabolicEfficiency <= 100,
         'metabolicEfficiency must be between 0 and 100',
       ),
       assert(
         durability >= 0 && durability <= 100,
         'durability must be between 0 and 100',
       ),
       assert(
         potential >= 0 && potential <= 100,
         'potential must be between 0 and 100',
       ),
       assert(
         spirit >= 0 && spirit <= 100,
         'spirit must be between 0 and 100',
       ),
       assert(
         composure >= 0 && composure <= 100,
         'composure must be between 0 and 100',
       ),
       assert(
         discipline >= 0 && discipline <= 100,
         'discipline must be between 0 and 100',
       ),
       assert(morale >= 0 && morale <= 100, 'morale must be between 0 and 100'),
       assert(oshi >= 0 && oshi <= 100, 'oshi must be between 0 and 100'),
       assert(yotsu >= 0 && yotsu <= 100, 'yotsu must be between 0 and 100'),
       assert(
         tachiai >= 0 && tachiai <= 100,
         'tachiai must be between 0 and 100',
       ),
       assert(
         footwork >= 0 && footwork <= 100,
         'footwork must be between 0 and 100',
       ),
       assert(power >= 0 && power <= 100, 'power must be between 0 and 100'),
       assert(
         balance >= 0 && balance <= 100,
         'balance must be between 0 and 100',
       ),
       assert(
         stamina >= 0 && stamina <= 100,
         'stamina must be between 0 and 100',
       ),
       assert(
         fatigue >= 0 && fatigue <= 100,
         'fatigue must be between 0 and 100',
       ),
       assert(
         cooking >= 0 && cooking <= 100,
         'cooking must be between 0 and 100',
       ),
       assert(
         cleaning >= 0 && cleaning <= 100,
         'cleaning must be between 0 and 100',
       ),
       assert(
         maintenance >= 0 && maintenance <= 100,
         'maintenance must be between 0 and 100',
       );

  // Measurements
  final String name;
  final String id;
  final String hometown;
  final String nationality;
  final String? university;
  final int age;
  final double heightCm;
  final double weightKg;
  final String rank;
  final int metabolicEfficiency;
  final int durability;
  final int potential;

  // Shin (Heart)
  final int spirit;
  final int composure;
  final int discipline;
  final double morale;

  // Gi (Technique)
  final int oshi;
  final int yotsu;
  final int tachiai;
  final int footwork;

  // Tai (Body)
  final int power;
  final int balance;
  final int stamina;
  final double fatigue;

  // Kaji (Housework)
  final int cooking;
  final int cleaning;
  final int maintenance;

  // Training
  final TrainingDrill assignedDrill;

  static const Object _unset = Object();

  /// Returns a copy of this [Rikishi] with the given fields replaced.
  Rikishi copyWith({
    String? name,
    String? id,
    String? hometown,
    String? nationality,
    Object? university = _unset,
    int? age,
    double? heightCm,
    double? weightKg,
    String? rank,
    int? metabolicEfficiency,
    int? durability,
    int? potential,
    int? spirit,
    int? composure,
    int? discipline,
    double? morale,
    int? oshi,
    int? yotsu,
    int? tachiai,
    int? footwork,
    int? power,
    int? balance,
    int? stamina,
    double? fatigue,
    int? cooking,
    int? cleaning,
    int? maintenance,
    TrainingDrill? assignedDrill,
  }) {
    return Rikishi(
      name: name ?? this.name,
      id: id ?? this.id,
      hometown: hometown ?? this.hometown,
      nationality: nationality ?? this.nationality,
      university: identical(university, _unset)
          ? this.university
          : university as String?,
      age: age ?? this.age,
      heightCm: heightCm ?? this.heightCm,
      weightKg: weightKg ?? this.weightKg,
      rank: rank ?? this.rank,
      metabolicEfficiency: metabolicEfficiency ?? this.metabolicEfficiency,
      durability: durability ?? this.durability,
      potential: potential ?? this.potential,
      spirit: spirit ?? this.spirit,
      composure: composure ?? this.composure,
      discipline: discipline ?? this.discipline,
      morale: morale ?? this.morale,
      oshi: oshi ?? this.oshi,
      yotsu: yotsu ?? this.yotsu,
      tachiai: tachiai ?? this.tachiai,
      footwork: footwork ?? this.footwork,
      power: power ?? this.power,
      balance: balance ?? this.balance,
      stamina: stamina ?? this.stamina,
      fatigue: fatigue ?? this.fatigue,
      cooking: cooking ?? this.cooking,
      cleaning: cleaning ?? this.cleaning,
      maintenance: maintenance ?? this.maintenance,
      assignedDrill: assignedDrill ?? this.assignedDrill,
    );
  }
}
