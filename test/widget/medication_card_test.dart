import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_app/presentation/widgets/medication_card.dart';

void main() {
  group('MedicationCard Widget Test', () {
    testWidgets('should display medication info correctly', (WidgetTester tester) async {
      bool tapped = false;
      bool deleted = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: MedicationCard(
              medicationName: 'Aspirin',
              dosage: '100mg',
              frequency: 'Daily',
              scannedDate: DateTime(2024, 1, 1),
              hasAllergy: false,
              onTap: () => tapped = true,
              onDelete: () => deleted = true,
            ),
          ),
        ),
      );

      expect(find.text('Aspirin'), findsOneWidget);
      expect(find.text('100mg • Daily'), findsOneWidget);
      expect(find.byIcon(Icons.medication_rounded), findsOneWidget);

      await tester.tap(find.byType(InkWell).first);
      expect(tapped, true);

      await tester.tap(find.byIcon(Icons.delete_outline_rounded));
      expect(deleted, true);
    });

    testWidgets('should show warning icon when hasAllergy is true', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: MedicationCard(
              medicationName: 'Penicillin',
              dosage: '500mg',
              frequency: 'Twice daily',
              scannedDate: DateTime(2024, 1, 1),
              hasAllergy: true,
              onTap: () {},
              onDelete: () {},
            ),
          ),
        ),
      );

      expect(find.byIcon(Icons.warning_rounded), findsOneWidget);
    });
  });
}
