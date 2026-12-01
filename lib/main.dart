import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  runApp(const ProviderScope(child: StablemasterApp()));
}

class StablemasterApp extends StatelessWidget {
  const StablemasterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Stablemaster',
      home: Scaffold(
        body: Center(
          child: Text('Stablemaster'),
        ),
      ),
    );
  }
}
