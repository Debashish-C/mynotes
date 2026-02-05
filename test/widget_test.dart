// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:notes_app/main.dart';

void main() {
  testWidgets('Notes app loads with home screen', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the app loads with the Notes App title.
    expect(find.text('Notes App'), findsOneWidget);
    
    // Verify that the search field is present.
    expect(find.byIcon(Icons.search), findsOneWidget);
    
    // Verify that the add floating action button is present.
    expect(find.byIcon(Icons.add), findsOneWidget);
  });
}
