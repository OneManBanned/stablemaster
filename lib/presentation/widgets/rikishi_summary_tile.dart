import 'package:material_ui/material_ui.dart';

import 'package:stablemaster/domain/models/rikishi.dart';

/// Displays a [Rikishi]'s shikona, measurements, and rank in a list row.
class RikishiSummaryTile extends StatelessWidget {
  const RikishiSummaryTile({super.key, required this.rikishi, this.onTap});

  final Rikishi rikishi;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final measurements =
        '${rikishi.age} · '
        '${rikishi.heightCm.toStringAsFixed(0)}cm · '
        '${rikishi.weightKg.toStringAsFixed(0)}kg';

    return ListTile(
      title: Text(rikishi.name),
      subtitle: Text(measurements),
      trailing: Text(rikishi.rank),
      onTap: onTap,
    );
  }
}
