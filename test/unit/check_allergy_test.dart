import 'package:flutter_test/flutter_test.dart';
import 'package:my_app/domain/entities/user_profile.dart';
import 'package:my_app/domain/usecases/check_allergy.dart';

void main() {
  late CheckAllergy useCase;

  setUp(() {
    useCase = CheckAllergy();
  });

  group('CheckAllergy UseCase', () {
    test('should return warning for exact match (case-insensitive)', () {
      final userProfile = UserProfile(name: 'Test', allergies: ['aspirin']);
      final substances = ['ASPIRIN'];

      final results = useCase(medicationSubstances: substances, userProfile: userProfile);

      expect(results.isNotEmpty, true);
      expect(results.first.toLowerCase(), contains('aspirin'));
    });

    test('should return warning for drug family match (Penicillin allergy -> Amoxicillin)', () {
      final userProfile = UserProfile(name: 'Test', allergies: ['Penicillin']);
      final substances = ['Amoxicillin'];

      final results = useCase(medicationSubstances: substances, userProfile: userProfile);

      expect(results.isNotEmpty, true);
      expect(results.first.toLowerCase(), contains('penicillin'));
      expect(results.first.toLowerCase(), contains('amoxicillin'));
    });

    test('should return warning for cross-NSAID allergy (Aspirin allergy -> Ibuprofen)', () {
      final userProfile = UserProfile(name: 'Test', allergies: ['Aspirin']);
      final substances = ['Ibuprofen'];

      final results = useCase(medicationSubstances: substances, userProfile: userProfile);

      // Both Aspirin and Ibuprofen are in the 'nsaid' family
      expect(results.isNotEmpty, true);
      expect(results.first.toLowerCase(), contains('aspirin'));
      expect(results.first.toLowerCase(), contains('ibuprofen'));
    });

    test('should return empty list when no substances match allergies or families', () {
      final userProfile = UserProfile(name: 'Test', allergies: ['Penicillin']);
      final substances = ['Paracetamol', 'Water'];

      final results = useCase(medicationSubstances: substances, userProfile: userProfile);

      expect(results.isEmpty, true);
    });

    test('should handle empty lists safely', () {
      final userProfile = UserProfile(name: 'Test', allergies: []);
      final substances = ['Penicillin'];

      final results = useCase(medicationSubstances: substances, userProfile: userProfile);

      expect(results.isEmpty, true);
    });
  });
}
