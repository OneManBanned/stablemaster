import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:stablemaster/domain/factories/rikishi_factory.dart';
import 'package:stablemaster/domain/models/rikishi.dart';

const _rosterSize = 20;

/// Exposes the generated initial roster of rookies for the stable.
final rosterProvider = Provider<List<Rikishi>>((ref) {
  final rng = Random(42);
  final names = <String>{};
  final roster = <Rikishi>[];
  for (var i = 0; i < _rosterSize; i++) {
    final rookie = generateRookie(
      rng,
      rosterIndex: i,
      existingNames: names,
    );
    names.add(rookie.name);
    roster.add(rookie);
  }
  return List.unmodifiable(roster);
});
