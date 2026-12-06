import 'package:material_ui/material_ui.dart';

import 'package:stablemaster/domain/models/rikishi.dart';
import 'package:stablemaster/presentation/widgets/rikishi_card.dart';

/// Displays the full detail card for an individual [Rikishi].
class RikishiDetailScreen extends StatelessWidget {
  const RikishiDetailScreen({super.key, required this.rikishi});

  final Rikishi rikishi;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(rikishi.name)),
      body: RikishiCard(rikishi: rikishi),
    );
  }
}
