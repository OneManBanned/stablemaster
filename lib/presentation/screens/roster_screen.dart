import 'package:material_ui/material_ui.dart';

import 'package:stablemaster/domain/models/rikishi.dart';
import 'package:stablemaster/presentation/screens/rikishi_detail_screen.dart';
import 'package:stablemaster/presentation/widgets/rikishi_summary_tile.dart';

/// Displays the stable's roster of rikishi.
class RosterScreen extends StatelessWidget {
  const RosterScreen({super.key, required this.roster});

  final List<Rikishi> roster;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Stable')),
      body: ListView.builder(
        itemCount: roster.length,
        itemBuilder: (context, index) {
          final rikishi = roster[index];
          return RikishiSummaryTile(
            rikishi: rikishi,
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => RikishiDetailScreen(rikishi: rikishi),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
