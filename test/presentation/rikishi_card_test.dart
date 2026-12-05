import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:stablemaster/domain/models/rikishi.dart';
import 'package:stablemaster/presentation/widgets/rikishi_card.dart';

void main() {
  testWidgets('RikishiCard renders visible stats and hides hidden attributes', (
    WidgetTester tester,
  ) async {
    const rikishi = Rikishi(
      name: 'Hakuho',
      id: 'hakuho-01',
      hometown: 'Ulaanbaatar',
      nationality: 'Mongolian',
      university: 'Meiji University',
      age: 25,
      heightCm: 190.0,
      weightKg: 180.0,
      rank: 'Yokozuna',
      metabolicEfficiency: 20,
      durability: 20,
      potential: 20,
      spirit: 18,
      composure: 17,
      discipline: 16,
      morale: 85.0,
      oshi: 15,
      yotsu: 14,
      tachiai: 13,
      footwork: 12,
      power: 19,
      balance: 11,
      stamina: 10,
      fatigue: 15.0,
      cooking: 9,
      cleaning: 8,
      maintenance: 7,
    );

    await tester.pumpWidget(
      const MaterialApp(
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
    const rikishi = Rikishi(
      name: 'Hakuho',
      id: 'hakuho-01',
      hometown: 'Ulaanbaatar',
      nationality: 'Mongolian',
      university: null,
      age: 25,
      heightCm: 190.0,
      weightKg: 180.0,
      rank: 'Yokozuna',
      metabolicEfficiency: 20,
      durability: 20,
      potential: 20,
      spirit: 18,
      composure: 17,
      discipline: 16,
      morale: 85.0,
      oshi: 15,
      yotsu: 14,
      tachiai: 13,
      footwork: 12,
      power: 19,
      balance: 11,
      stamina: 10,
      fatigue: 15.0,
      cooking: 9,
      cleaning: 8,
      maintenance: 7,
    );

    await tester.pumpWidget(
      const MaterialApp(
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
