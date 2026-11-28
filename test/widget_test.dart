// Basic Flutter widget test for the SyNentry app.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:synentry_app/app/app.dart';

void main() {
  testWidgets('App launches without errors', (WidgetTester tester) async {
    await tester.pumpWidget(const SyNentryApp());

    // Verify the app renders a MaterialApp
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
