import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:stablemaster/main.dart';

void main() {
  testWidgets('StablemasterApp renders', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: StablemasterApp()));
    expect(find.text('Stablemaster'), findsOneWidget);
  });
}
