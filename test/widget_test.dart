// This is a basic Flutter widget test for the Pomodoro Timer app.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility that Flutter provides. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:icofont_flutter/icofont_flutter.dart';

import 'package:pomodoro_timer/main.dart';

void main() {
  testWidgets('Pomodoro Timer initial state test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(MyApp());

    // Verify that the timer starts at 25:00.
    expect(find.text('25:00'), findsOneWidget);
    
    // Verify that the play button is present.
    expect(find.byIcon(Icons.play_arrow), findsOneWidget);
    
    // Verify that the restart button is present.
    expect(find.byIcon(Icons.refresh), findsOneWidget);
    
    // Verify that the tomato icon is present.
    expect(find.byIcon(IcoFontIcons.tomato), findsOneWidget);
  });
}
