import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:stablemaster/application/providers.dart';
import 'package:stablemaster/presentation/screens/rikishi_detail_screen.dart';
import 'package:stablemaster/presentation/widgets/rikishi_summary_tile.dart';

/// Displays the stable's roster of rikishi.
class RosterScreen extends ConsumerWidget {
  const RosterScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final roster = ref.watch(rosterProvider);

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
