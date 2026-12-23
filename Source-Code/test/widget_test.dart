// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:speedread_trainer/app.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('opens on the training dashboard', (tester) async {
    await tester.pumpWidget(const SpeedReadTrainerApp());
    await tester.pumpAndSettle();

    expect(find.text('Your daily goal'), findsOneWidget);
    expect(find.text('Start adaptive session'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
  });

  testWidgets('bottom navigation opens the offline library', (tester) async {
    await tester.pumpWidget(const SpeedReadTrainerApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Library'));
    await tester.pumpAndSettle();

    expect(find.text('Practice library'), findsOneWidget);
    expect(
      find.text('A complete offline library, ready whenever you are.'),
      findsOneWidget,
    );
  });

  testWidgets('focus drill can be switched to word recognition', (
    tester,
  ) async {
    await tester.pumpWidget(const SpeedReadTrainerApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Drills'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Focus words'));
    await tester.pump();
    await tester.tap(find.text('3 × 3 Schulte grid'));
    await tester.pumpAndSettle();

    expect(find.text('Tap the words in order'), findsOneWidget);
    expect(find.textContaining('Next:'), findsOneWidget);
  });
}
