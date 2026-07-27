import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:speakfast/main.dart';

void main() {
  Future<void> useTallSurface(WidgetTester tester) async {
    final originalSize = tester.view.physicalSize;
    final originalRatio = tester.view.devicePixelRatio;
    tester.view.physicalSize = const Size(800, 4000);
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

  testWidgets('New situational phrase categories are present', (WidgetTester tester) async {
    await useTallSurface(tester);
    await tester.pumpWidget(const SpeakFastApp());

    expect(find.text('Time & Opening Hours'), findsOneWidget);
    expect(find.text('Emergencies & Lost Items'), findsOneWidget);
    expect(find.text('Small Talk'), findsOneWidget);

    await tester.tap(find.text('Small Talk'));
    await tester.pumpAndSettle();

    expect(find.text("I'm on holiday."), findsOneWidget);
    expect(find.text('Estoy de vacaciones.'), findsOneWidget);
  });

  testWidgets('Numbers vocabulary category is present', (WidgetTester tester) async {
    await useTallSurface(tester);
    await tester.pumpWidget(const SpeakFastApp());

    await tester.tap(find.text('Vocabulary'));
    await tester.pumpAndSettle();

    expect(find.text('Numbers'), findsOneWidget);

    await tester.tap(find.text('Numbers'));
    await tester.pumpAndSettle();

    expect(find.text('seven'), findsOneWidget);
    expect(find.text('siete'), findsOneWidget);
  });

  testWidgets('Ticket phrases allow typing a custom destination', (WidgetTester tester) async {
    await useTallSurface(tester);
    await tester.pumpWidget(const SpeakFastApp());

    await tester.tap(find.text('Getting Around'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).first, 'Barcelona');
    await tester.pump();

    expect(find.text('Can I have a ticket to Barcelona?'), findsOneWidget);
    expect(find.text('¿Me puede dar un billete a Barcelona?'), findsOneWidget);
  });

  testWidgets('Settings screen opens and updates preferences', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    await useTallSurface(tester);
    await tester.pumpWidget(const SpeakFastApp());

    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();

    expect(find.text('Playback'), findsOneWidget);
    expect(find.text('Appearance'), findsOneWidget);
    expect(find.text('About'), findsOneWidget);

    await tester.tap(find.text('Latin America'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Dark'));
    await tester.pumpAndSettle();
  });

  testWidgets('Step-by-step practice breaks a phrase into words', (WidgetTester tester) async {
    await useTallSurface(tester);
    await tester.pumpWidget(const SpeakFastApp());

    await tester.tap(find.text('Basics & Politeness'));
    await tester.pumpAndSettle();

    // "Thank you"/"Gracias" and "Excuse me"/"Perdone" are single Spanish
    // words, so only "Please"/"Por favor" (two words) shows the button.
    expect(find.text('Practice step by step'), findsOneWidget);
    await tester.tap(find.text('Practice step by step'));
    await tester.pumpAndSettle();

    expect(find.text('Step 1 of 2 — say this, then tap Next'), findsOneWidget);
    expect(find.text('Por'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();

    expect(find.text('Step 2 of 2 — say this, then tap Next'), findsOneWidget);
    // Both the card's main translation and the practice step now read
    // "Por favor" in full.
    expect(find.text('Por favor'), findsNWidgets(2));

    await tester.tap(find.text('Back'));
    await tester.pumpAndSettle();

    expect(find.text('Step 1 of 2 — say this, then tap Next'), findsOneWidget);
    expect(find.text('Por'), findsOneWidget);
  });

  testWidgets('Search finds matching phrases and vocabulary', (WidgetTester tester) async {
    await useTallSurface(tester);
    await tester.pumpWidget(const SpeakFastApp());

    await tester.tap(find.byTooltip('Search'));
    await tester.pumpAndSettle();

    expect(find.text('Type an English phrase or Spanish word to search'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'coffee');
    await tester.pumpAndSettle();

    expect(find.textContaining('Phrases ('), findsOneWidget);
    expect(find.textContaining('Vocabulary ('), findsOneWidget);
    expect(find.text('I would like a coffee'), findsOneWidget);
    expect(find.text('el café'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'zzzznotaword');
    await tester.pumpAndSettle();

    expect(find.text('No matches found'), findsOneWidget);
  });
}
