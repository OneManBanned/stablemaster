import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:stablemaster/application/providers.dart';
import 'package:stablemaster/presentation/screens/roster_screen.dart';
import 'package:stablemaster/presentation/widgets/rikishi_summary_tile.dart';

import '../helpers/build_rikishi.dart';

void main() {
  testWidgets('RosterScreen renders a summary tile for each rikishi', (
    WidgetTester tester,
  ) async {
    final roster = [
      buildRikishi(name: 'Hakuho', rank: 'Yokozuna', age: 25),
      buildRikishi(name: 'Terunofuji', rank: 'Ozeki', age: 27),
    ];

    await tester.pumpWidget(
      ProviderScope(
        overrides: [rosterProvider.overrideWithValue(roster)],
        child: const MaterialApp(home: RosterScreen()),
      ),
    );

    expect(find.byType(RikishiSummaryTile), findsNWidgets(2));
    expect(find.text('Hakuho'), findsOneWidget);
    expect(find.text('Terunofuji'), findsOneWidget);
    expect(find.text('Yokozuna'), findsOneWidget);
    expect(find.text('Ozeki'), findsOneWidget);
  });
}
