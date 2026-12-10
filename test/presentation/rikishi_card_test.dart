import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:stablemaster/presentation/widgets/rikishi_card.dart';

import '../helpers/build_rikishi.dart';

void main() {
  testWidgets('RikishiCard renders visible stats and hides hidden attributes', (
    WidgetTester tester,
  ) async {
    final rikishi = buildRikishi(
      spirit: 90,
      composure: 85,
      discipline: 80,
      morale: 85.0,
      oshi: 75,
      yotsu: 70,
      tachiai: 65,
      footwork: 60,
      power: 95,
      balance: 55,
      stamina: 50,
      fatigue: 15.0,
      cooking: 45,
      cleaning: 40,
      maintenance: 35,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: RikishiCard(rikishi: rikishi),
        ),
      ),
    );

    expect(find.text('Hakuho'), findsOneWidget);
    expect(find.text('Yokozuna'), findsOneWidget);
    expect(find.text('25 · 190cm · 180kg'), findsOneWidget);
    expect(find.text('Mongolian'), findsOneWidget);
    expect(find.text('Ulaanbaatar'), findsOneWidget);
    expect(find.text('Meiji University'), findsOneWidget);

    expect(find.text('調子 CHŌSHI — Condition'), findsOneWidget);
    expect(find.text('心 SHIN'), findsOneWidget);
    expect(find.text('技 GI'), findsOneWidget);
    expect(find.text('体 TAI'), findsOneWidget);
    expect(find.text('家事 KAJI'), findsOneWidget);

    expect(find.text('85%'), findsOneWidget);
    expect(find.text('15%'), findsOneWidget);
    expect(find.text('18'), findsOneWidget);
    expect(find.text('15'), findsOneWidget);
    expect(find.text('19'), findsOneWidget);
    expect(find.text('9'), findsOneWidget);

    expect(find.text('Durability'), findsNothing);
    expect(find.text('Metabolic'), findsNothing);
    expect(find.text('metabolicEfficiency'), findsNothing);
    expect(find.text('Potential'), findsNothing);
    expect(find.textContaining('Durability'), findsNothing);
    expect(find.textContaining('Metabolic'), findsNothing);
    expect(find.textContaining('metabolicEfficiency'), findsNothing);
    expect(find.textContaining('Potential'), findsNothing);
  });

  testWidgets('RikishiCard omits university line when university is null', (
    WidgetTester tester,
  ) async {
    final rikishi = buildRikishi(
      university: null,
      spirit: 90,
      composure: 85,
      discipline: 80,
      morale: 85.0,
      oshi: 75,
      yotsu: 70,
      tachiai: 65,
      footwork: 60,
      power: 95,
      balance: 55,
      stamina: 50,
      fatigue: 15.0,
      cooking: 45,
      cleaning: 40,
      maintenance: 35,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: RikishiCard(rikishi: rikishi),
        ),
      ),
    );

    expect(find.text('Mongolian'), findsOneWidget);
    expect(find.text('Ulaanbaatar'), findsOneWidget);
    expect(find.text('Meiji University'), findsNothing);
  });
}
