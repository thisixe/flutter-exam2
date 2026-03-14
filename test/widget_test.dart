// This is a basic Flutter widget test.

import 'package:flutter_test/flutter_test.dart';

import 'package:my_app/main.dart';

void main() {
  testWidgets('Medication Scanner App loads HomeScreen',
      (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MedicationScannerApp());

    // Verify that HomeScreen appears
    expect(find.text('Welcome Back'), findsOneWidget);
    expect(find.text('Medication Scanner'), findsOneWidget);
    expect(find.text('Scan Medication'), findsOneWidget);
  });
}
