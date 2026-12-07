import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:stablemaster/application/stable_notifier.dart';
import 'package:stablemaster/presentation/screens/roster_screen.dart';

/// Central hub screen for managing the stable (heya).
class HeyaScreen extends ConsumerWidget {
  const HeyaScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(stableProvider);

    return Scaffold(
      appBar: AppBar(title: Text('Heya - Day ${state.time.day}')),
      body: const Center(child: Text('Heya rooms will go here')),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => RosterScreen(roster: state.roster),
                      ),
                    );
                  },
                  child: const Text('View Roster'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    ref.read(stableProvider.notifier).advanceTime();
                  },
                  child: const Text('Advance Day'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
