import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:stablemaster/presentation/screens/heya_screen.dart';

void main() {
  testWidgets('HeyaScreen displays current day and advances on tap', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const ProviderScope(child: MaterialApp(home: HeyaScreen())),
    );

    expect(
      find.descendant(
        of: find.byType(AppBar),
        matching: find.text('Heya - Day 1'),
      ),
      findsOneWidget,
    );

    await tester.tap(find.text('Advance Day'));
    await tester.pumpAndSettle();

    expect(
      find.descendant(
        of: find.byType(AppBar),
        matching: find.text('Heya - Day 2'),
      ),
      findsOneWidget,
    );
  });

  testWidgets('HeyaScreen displays all six room titles', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const ProviderScope(child: MaterialApp(home: HeyaScreen())),
    );

    const roomTitles = [
      'Entrance',
      'Training',
      'Kitchen',
      'Dorms',
      'Washroom',
      'Private Quarters',
    ];

    for (final title in roomTitles) {
      expect(find.text(title), findsOneWidget);
    }
  });

  testWidgets('tapping Training card shows coming soon SnackBar', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const ProviderScope(child: MaterialApp(home: HeyaScreen())),
    );

    await tester.tap(find.text('Training'));
    await tester.pump();

    expect(find.text('Training menu coming soon'), findsOneWidget);
  });
}
