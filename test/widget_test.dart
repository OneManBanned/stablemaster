import 'package:flutter_test/flutter_test.dart';

import 'package:stablemaster/main.dart';
import 'package:stablemaster/presentation/screens/heya_screen.dart';

void main() {
  testWidgets('StablemasterApp renders HeyaScreen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const StablemasterApp());
    expect(find.byType(HeyaScreen), findsOneWidget);
  });
}
