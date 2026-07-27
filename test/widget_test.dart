import 'package:flutter_test/flutter_test.dart';

import 'package:speakfast/main.dart';

void main() {
  testWidgets('Home screen lists phrase categories', (WidgetTester tester) async {
    await tester.pumpWidget(const SpeakFastApp());

    expect(find.text('SpeakFast — Spanish for Travel'), findsOneWidget);
    expect(find.text('Basics & Politeness'), findsOneWidget);
    expect(find.text('Eating Out'), findsOneWidget);
  });

  testWidgets('Tapping a category shows its phrases', (WidgetTester tester) async {
    await tester.pumpWidget(const SpeakFastApp());

    await tester.tap(find.text('Basics & Politeness'));
    await tester.pumpAndSettle();

    expect(find.text('Please'), findsOneWidget);
    expect(find.text('Por favor'), findsOneWidget);
  });
}
