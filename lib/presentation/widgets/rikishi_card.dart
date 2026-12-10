import 'package:material_ui/material_ui.dart';

import 'package:stablemaster/domain/models/rikishi.dart';

/// Displays a [Rikishi]'s measurements, condition gauges, and visible stats.
class RikishiCard extends StatelessWidget {
  const RikishiCard({super.key, required this.rikishi});

  final Rikishi rikishi;

  @override
  Widget build(BuildContext context) {
    final measurements =
        '${rikishi.age} · '
        '${rikishi.heightCm.toStringAsFixed(0)}cm · '
        '${rikishi.weightKg.toStringAsFixed(0)}kg';

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(rikishi.name),
                Text(rikishi.rank),
              ],
            ),
            const SizedBox(height: 4),
            Text(measurements),
            const SizedBox(height: 4),
            Row(
              children: [
                Text(rikishi.nationality),
                const Text(' · '),
                Text(rikishi.hometown),
              ],
            ),
            if (rikishi.university != null) ...[
              const SizedBox(height: 4),
              Text(rikishi.university!),
            ],
            const Divider(),
            _ConditionSection(morale: rikishi.morale, fatigue: rikishi.fatigue),
            const Divider(),
            _StatSection(
              heading: '心 SHIN',
              stats: [
                ('Spirit', rikishi.spirit),
                ('Composure', rikishi.composure),
                ('Discipline', rikishi.discipline),
              ],
            ),
            const Divider(),
            _StatSection(
              heading: '技 GI',
              stats: [
                ('Oshi', rikishi.oshi),
                ('Yotsu', rikishi.yotsu),
                ('Tachiai', rikishi.tachiai),
                ('Footwork', rikishi.footwork),
              ],
            ),
            const Divider(),
            _StatSection(
              heading: '体 TAI',
              stats: [
                ('Power', rikishi.power),
                ('Balance', rikishi.balance),
                ('Stamina', rikishi.stamina),
              ],
            ),
            const Divider(),
            _StatSection(
              heading: '家事 KAJI',
              stats: [
                ('Cooking', rikishi.cooking),
                ('Cleaning', rikishi.cleaning),
                ('Maintenance', rikishi.maintenance),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ConditionSection extends StatelessWidget {
  const _ConditionSection({required this.morale, required this.fatigue});

  final double morale;
  final double fatigue;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text('調子 CHŌSHI — Condition'),
        const SizedBox(height: 8),
        _ConditionRow(label: 'Morale', percent: morale),
        const SizedBox(height: 8),
        _ConditionRow(label: 'Fatigue', percent: fatigue),
      ],
    );
  }
}

class _ConditionRow extends StatelessWidget {
  const _ConditionRow({required this.label, required this.percent});

  final String label;
  final double percent;

  @override
  Widget build(BuildContext context) {
    final normalized = (percent / 100).clamp(0.0, 1.0);
    return Row(
      children: [
        SizedBox(width: 72, child: Text(label)),
        Expanded(child: LinearProgressIndicator(value: normalized)),
        const SizedBox(width: 8),
        SizedBox(
          width: 40,
          child: Text('${percent.toStringAsFixed(0)}%'),
        ),
      ],
    );
  }
}

String _displayStat(int value) => (value / 5).round().toString();

class _StatSection extends StatelessWidget {
  const _StatSection({required this.heading, required this.stats});

  final String heading;
  final List<(String, int)> stats;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(heading),
        const SizedBox(height: 8),
        for (final (label, value) in stats)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label),
              Text(_displayStat(value)),
            ],
          ),
      ],
    );
  }
}
