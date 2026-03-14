import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:my_app/domain/entities/medication.dart';
import 'package:my_app/domain/repositories/ai_repository.dart';
import 'package:my_app/domain/usecases/analyze_medication.dart';

class MockAIRepository extends Mock implements AIRepository {}

void main() {
  late AnalyzeMedication useCase;
  late MockAIRepository mockRepository;

  setUp(() {
    mockRepository = MockAIRepository();
    useCase = AnalyzeMedication(mockRepository);
  });

  final tMedication = Medication(
    id: 1,
    userId: 'user123',
    name: 'Paracetamol',
    dosage: '500mg',
    frequency: 'Every 4-6 hours',
    instructions: 'Take one tablet after meals',
    scannedDate: DateTime(2024, 1, 1),
    ocrText: 'Paracetamol 500mg tablet...',
  );

  const tUserId = 'user123';
  const tOcrText = 'Paracetamol 500mg tablet...';
  const tUserAllergies = ['Penicillin'];

  test('should call analyzeMedication from repository', () async {
    // Arrange
    when(() => mockRepository.analyzeMedication(
          userId: any(named: 'userId'),
          ocrText: any(named: 'ocrText'),
          userAllergies: any(named: 'userAllergies'),
        )).thenAnswer((_) async => tMedication);

    // Act
    final result = await useCase(
      userId: tUserId,
      ocrText: tOcrText,
      userAllergies: tUserAllergies,
    );

    // Assert
    expect(result, tMedication);
    verify(() => mockRepository.analyzeMedication(
          userId: tUserId,
          ocrText: tOcrText,
          userAllergies: tUserAllergies,
        )).called(1);
    verifyNoMoreInteractions(mockRepository);
  });
}
