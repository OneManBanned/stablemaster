import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:stablemaster/application/stable_notifier.dart';
import 'package:stablemaster/presentation/screens/roster_screen.dart';
import 'package:stablemaster/presentation/widgets/heya_room_card.dart';

/// Central hub screen for managing the stable (heya).
class HeyaScreen extends ConsumerWidget {
  const HeyaScreen({super.key});

  void _showRoomMenuComingSoon(BuildContext context, String roomName) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('$roomName menu coming soon')));
  }

  Widget _buildFloorSection(
    BuildContext context, {
    required String label,
    required List<({String title, IconData icon, Color color})> rooms,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Row(
          children: [
            for (var i = 0; i < rooms.length; i++) ...[
              if (i > 0) const SizedBox(width: 12),
              Expanded(
                child: HeyaRoomCard(
                  title: rooms[i].title,
                  icon: rooms[i].icon,
                  color: rooms[i].color,
                  onTap: () => _showRoomMenuComingSoon(context, rooms[i].title),
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(stableProvider);

    return Scaffold(
      appBar: AppBar(title: Text('Heya - Day ${state.time.day}')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
             _buildFloorSection(
              context,
              label: 'Third Floor',
              rooms: const [
                (
                  title: 'Private Quarters',
                  icon: Icons.meeting_room,
                  color: Colors.purple,
                ),
              ],
            ),
            const SizedBox(height: 20),
            _buildFloorSection(
              context,
              label: 'Second Floor',
              rooms: const [
                (title: 'Dorms', icon: Icons.bed, color: Colors.indigo),
                (title: 'Washroom', icon: Icons.shower, color: Colors.cyan),
              ],
            ),
            const SizedBox(height: 20),
_buildFloorSection(
              context,
              label: 'Ground Floor',
              rooms: const [
                (
                  title: 'Entrance',
                  icon: Icons.door_front_door,
                  color: Colors.blueGrey,
                ),
                (
                  title: 'Training',
                  icon: Icons.sports_martial_arts,
                  color: Colors.blue,
                ),
                (
                  title: 'Kitchen',
                  icon: Icons.restaurant,
                  color: Colors.orange,
                ),
              ],
            ),
          ],
        ),
      ),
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
