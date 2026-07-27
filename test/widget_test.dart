import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:speakfast/data/phrase_data.dart';
import 'package:speakfast/main.dart';
import 'package:speakfast/services/remote_content_service.dart';
import 'package:speakfast/services/settings_service.dart';
import 'package:speakfast/utils/effective_vocab.dart';

void main() {
  // Deliberately first: SettingsService.instance is a singleton, so
  // completing onboarding here carries forward for every later test in
  // this file — letting them all pump SpeakFastApp and land straight on
  // the main app, same as they did before onboarding existed.
  testWidgets('First launch shows Welcome screen; Get Started completes onboarding', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(800, 4000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(const SpeakFastApp());
    // Single frame only — the sync-status spinner is an indeterminate
    // CircularProgressIndicator, which never "settles" on its own.
    await tester.pump();

    expect(find.text('Welcome to SpeakFast'), findsOneWidget);
    expect(find.text('SpeakFast — Spanish for Travel'), findsNothing);

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    expect(find.text('SpeakFast — Spanish for Travel'), findsOneWidget);
    expect(SettingsService.instance.hasCompletedOnboarding, isTrue);
  });

  test('Spanish "a el" contracts to "al" (mandatory Spanish grammar)', () {
    final directions = phraseCategories.firstWhere((c) => c.id == 'directions');
    final howGetTo = directions.phrases.firstWhere((p) => p.id == 'how_get_to');
    final airport = blankOptionLists['place']!.firstWhere((o) => o.english == 'the airport');

    final spanish = howGetTo.render({'place': airport}, spanish: true);

    expect(spanish, '¿Cómo llego al aeropuerto, por favor?');
    expect(spanish, isNot(contains('a el ')));
  });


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

    // Basics has more than one multi-word phrase now, so scope to the
    // "Please"/"Por favor" card specifically rather than assuming it's
    // the only "Practice step by step" button on screen.
    final pleaseCard = find.ancestor(of: find.text('Por favor'), matching: find.byType(Card));
    final practiceButton = find.descendant(
      of: pleaseCard,
      matching: find.text('Practice step by step'),
    );
    expect(practiceButton, findsOneWidget);
    await tester.tap(practiceButton);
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

  testWidgets('Shopping category exists with shop-specific phrases', (WidgetTester tester) async {
    await useTallSurface(tester);
    await tester.pumpWidget(const SpeakFastApp());

    expect(find.text('Shopping'), findsOneWidget);
    await tester.tap(find.text('Shopping'));
    await tester.pumpAndSettle();

    expect(find.text('Do you have a bigger size?'), findsOneWidget);
    expect(find.text('¿Tiene una talla más grande?'), findsOneWidget);
  });

  testWidgets('Starring a phrase surfaces it in Favorites', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    await useTallSurface(tester);
    await tester.pumpWidget(const SpeakFastApp());

    await tester.tap(find.byTooltip('Favorites'));
    await tester.pumpAndSettle();
    expect(find.textContaining('No favorites yet'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.text('Basics & Politeness'));
    await tester.pumpAndSettle();

    final pleaseCard = find.ancestor(of: find.text('Por favor'), matching: find.byType(Card));
    final starButton = find.descendant(of: pleaseCard, matching: find.byTooltip('Add to favorites'));
    await tester.tap(starButton);
    await tester.pumpAndSettle();

    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Favorites'));
    await tester.pumpAndSettle();

    expect(find.text('Por favor'), findsOneWidget);
  });

  testWidgets('Search miss is logged after typing settles, not auto-translated', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    await useTallSurface(tester);
    await tester.pumpWidget(const SpeakFastApp());

    await tester.tap(find.byTooltip('Search'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'zzzznotaword');
    // Debounce is 800ms — advance past it, then let the persist Future settle.
    await tester.pump(const Duration(milliseconds: 900));
    await tester.pumpAndSettle();

    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();

    expect(find.text('1 word not found yet'), findsOneWidget);

    await tester.tap(find.text('Missed searches'));
    await tester.pumpAndSettle();

    expect(find.text('zzzznotaword'), findsOneWidget);
  });

  // Runs last deliberately — it seeds RemoteContentService's singleton
  // state, which would otherwise leak into any test running after it.
  test('effectiveVocabCategories merges remote additions without duplicating', () async {
    SharedPreferences.setMockInitialValues({
      'remote_vocab_version': 5,
      'remote_vocab_data': jsonEncode([
        {
          'categoryId': 'transport',
          'english': 'boarding pass',
          'spanish': 'la tarjeta de embarque',
          'emoji': '🎫',
        },
        {'categoryId': 'not_a_real_category', 'english': 'made up word', 'spanish': 'palabra inventada'},
      ]),
    });

    await RemoteContentService.instance.load();
    final merged = effectiveVocabCategories();

    final transport = merged.firstWhere((c) => c.id == 'transport');
    expect(transport.words.any((w) => w.english == 'boarding pass'), isTrue);

    final newWords = merged.firstWhere((c) => c.id == 'new_words');
    expect(newWords.words.single.english, 'made up word');
  });
}
