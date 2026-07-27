import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';

import 'package:speakfast/main.dart';

void main() {
  Future<void> useTallSurface(WidgetTester tester) async {
    final originalSize = tester.view.physicalSize;
    final originalRatio = tester.view.devicePixelRatio;
    tester.view.physicalSize = const Size(800, 3000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.physicalSize = originalSize;
      tester.view.devicePixelRatio = originalRatio;
    });
  }

  testWidgets('Home screen lists phrase categories', (WidgetTester tester) async {
    await useTallSurface(tester);
    await tester.pumpWidget(const SpeakFastApp());

    expect(find.text('SpeakFast — Spanish for Travel'), findsOneWidget);
    expect(find.text('Basics & Politeness'), findsOneWidget);
    expect(find.text('Eating Out'), findsOneWidget);
  });

  testWidgets('Tapping a category shows its phrases', (WidgetTester tester) async {
    await useTallSurface(tester);
    await tester.pumpWidget(const SpeakFastApp());

    await tester.tap(find.text('Basics & Politeness'));
    await tester.pumpAndSettle();

    expect(find.text('Please'), findsOneWidget);
    expect(find.text('Por favor'), findsOneWidget);
  });

  testWidgets('Vocabulary tab lists categories and words', (WidgetTester tester) async {
    await useTallSurface(tester);
    await tester.pumpWidget(const SpeakFastApp());

    await tester.tap(find.text('Vocabulary'));
    await tester.pumpAndSettle();

    expect(find.text('Holiday Vocabulary'), findsOneWidget);
    expect(find.text('Food & Drink'), findsOneWidget);

    await tester.tap(find.text('Food & Drink'));
    await tester.pumpAndSettle();

    expect(find.text('coffee'), findsOneWidget);
    expect(find.text('el café'), findsOneWidget);
  });
}
