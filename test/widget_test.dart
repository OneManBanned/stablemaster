import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:stablemaster/main.dart';
import 'package:stablemaster/presentation/screens/roster_screen.dart';

void main() {
  testWidgets('StablemasterApp renders', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: StablemasterApp()));
    expect(find.byType(RosterScreen), findsOneWidget);
  });
}
