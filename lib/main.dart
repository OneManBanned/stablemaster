import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'package:stablemaster/application/providers.dart';
import 'package:stablemaster/presentation/widgets/rikishi_card.dart';

void main() {
  runApp(const ProviderScope(child: StablemasterApp()));
}

class StablemasterApp extends StatelessWidget {
  const StablemasterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Stablemaster',
      home: _RikishiScreen(),
    );
  }
}

class _RikishiScreen extends ConsumerWidget {
  const _RikishiScreen();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rikishi = ref.watch(sampleRikishiProvider);
    return Scaffold(
      body: SafeArea(
        child: SizedBox.expand(
          child: RikishiCard(rikishi: rikishi),
        ),
      ),
    );
  }
}
