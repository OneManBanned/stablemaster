import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:stablemaster/presentation/screens/rikishi_detail_screen.dart';
import 'package:stablemaster/presentation/widgets/rikishi_card.dart';

import '../helpers/build_rikishi.dart';

void main() {
  testWidgets('RikishiDetailScreen shows name in AppBar and RikishiCard', (
    WidgetTester tester,
  ) async {
    final rikishi = buildRikishi(name: 'DetailTest');

    await tester.pumpWidget(
      MaterialApp(home: RikishiDetailScreen(rikishi: rikishi)),
    );

    expect(
      find.descendant(
        of: find.byType(AppBar),
        matching: find.text('DetailTest'),
      ),
      findsOneWidget,
    );
    expect(find.byType(RikishiCard), findsOneWidget);
  });
}
