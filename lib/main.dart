import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:stablemaster/presentation/screens/roster_screen.dart';

void main() {
  runApp(const ProviderScope(child: StablemasterApp()));
}

class StablemasterApp extends StatelessWidget {
  const StablemasterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Stablemaster',
      home: RosterScreen(),
    );
  }
}
