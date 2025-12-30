import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:smartjob_finder/main.dart';

void main() {
  testWidgets('SmartJobApp loads and renders', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const SmartJobApp());

    // Verify that the app loads without crashing.
    expect(find.byType(MaterialApp), findsOneWidget);

    // Wait for any async operations to complete
    await tester.pumpAndSettle(const Duration(milliseconds: 100));

    // Verify that the Scaffold widget is present
    expect(find.byType(Scaffold), findsWidgets);
  });
}
