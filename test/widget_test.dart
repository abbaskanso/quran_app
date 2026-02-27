// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:quran_app/main.dart';

void main() {
  testWidgets('App shows bottom navigation with two tabs',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Bottom bar should exist with our two labels
    expect(find.text('ملفات'), findsOneWidget);
    expect(find.text('مستقبل'), findsOneWidget);

    // Tap on the second tab and verify page change
    await tester.tap(find.text('مستقبل'));
    await tester.pumpAndSettle();

    // The placeholder text from FuturePage should appear
    expect(find.text('صفحة مستقبل'), findsOneWidget);
  });
}
