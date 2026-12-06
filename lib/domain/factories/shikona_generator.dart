import 'dart:math';

import 'package:stablemaster/domain/data/name_pools.dart';

const int _maxRerollAttempts = 500;
const double _particleProbability = 0.30;

/// Generates a unique shikona (ring name) composed from [shikonaPrefixes]
/// and [shikonaEndings], optionally joined by `'no'`.
///
/// Throws a [StateError] if [_maxRerollAttempts] consecutive attempts all
/// collide with [existingNames].
String generateShikona(Random rng, {required Set<String> existingNames}) {
  final String prefix = shikonaPrefixes[rng.nextInt(shikonaPrefixes.length)];

  for (int attempt = 0; attempt < _maxRerollAttempts; attempt++) {
    final String ending = shikonaEndings[rng.nextInt(shikonaEndings.length)];
    final bool useParticle = rng.nextDouble() < _particleProbability;
    final String raw = useParticle ? '${prefix}no$ending' : '$prefix$ending';
    final String name =
        '${raw[0].toUpperCase()}${raw.substring(1).toLowerCase()}';

    if (!existingNames.contains(name)) {
      return name;
    }
  }

  throw StateError(
    'Failed to generate a unique shikona after $_maxRerollAttempts attempts.',
  );
}
