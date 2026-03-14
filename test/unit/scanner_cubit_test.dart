import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:my_app/domain/entities/medication.dart';
import 'package:my_app/domain/entities/scan_result.dart';
import 'package:my_app/domain/entities/user_profile.dart';
import 'package:my_app/domain/repositories/medication_repository.dart';
import 'package:my_app/domain/repositories/auth_repository.dart';
import 'package:my_app/domain/entities/app_user.dart';
import 'package:my_app/domain/repositories/user_repository.dart';
import 'package:my_app/domain/usecases/analyze_medication.dart';
import 'package:my_app/domain/usecases/scan_label.dart';
import 'package:my_app/presentation/blocs/scanner/scanner_cubit.dart';
import 'package:my_app/presentation/blocs/scanner/scanner_state.dart';

class MockScanLabel extends Mock implements ScanLabel {}
class MockAnalyzeMedication extends Mock implements AnalyzeMedication {}
class MockMedicationRepository extends Mock implements MedicationRepository {}
class MockUserRepository extends Mock implements UserRepository {}
class MockAuthRepository extends Mock implements AuthRepository {}

class MedicationFake extends Fake implements Medication {}

void main() {
  setUpAll(() {
    registerFallbackValue(MedicationFake());
  });

  late ScannerCubit cubit;
  late MockScanLabel mockScanLabel;
  late MockAnalyzeMedication mockAnalyzeMedication;
  late MockMedicationRepository mockMedicationRepository;
  late MockUserRepository mockUserRepository;
  late MockAuthRepository mockAuthRepository;

  final tUser = const AppUser(id: 'user123', email: 'test@example.com', name: 'Test User');

  setUp(() {
    mockScanLabel = MockScanLabel();
    mockAnalyzeMedication = MockAnalyzeMedication();
    mockMedicationRepository = MockMedicationRepository();
    mockUserRepository = MockUserRepository();
    mockAuthRepository = MockAuthRepository();

    cubit = ScannerCubit(
      scanLabel: mockScanLabel,
      analyzeMedication: mockAnalyzeMedication,
      medicationRepository: mockMedicationRepository,
      userRepository: mockUserRepository,
      authRepository: mockAuthRepository,
    );

    when(() => mockAuthRepository.getCurrentUser()).thenAnswer((_) async => tUser);
  });

  tearDown(() {
    cubit.close();
  });

  final tScanResult = ScanResult(
    ocrText: 'Label Text',
    imagePath: 'path/to/image.jpg',
    timestamp: DateTime(2024, 1, 1),
  );

  final tUserProfile = UserProfile(name: 'Test', allergies: ['Aspirin']);

  final tMedication = Medication(
    userId: 'user123',
    name: 'Aspirin',
    dosage: '100mg',
    frequency: 'Daily',
    scannedDate: DateTime(2024, 1, 1),
  );

  group('ScannerCubit', () {
    test('initial state should be ScannerInitial', () {
      expect(cubit.state, ScannerInitial());
    });

    blocTest<ScannerCubit, ScannerState>(
      'should emit [ScannerProcessingOCR, ScannerAnalyzingAI, ScannerSuccess] when scan and analyze is successful',
      build: () {
        when(() => mockScanLabel(any())).thenAnswer((_) async => tScanResult);
        when(() => mockUserRepository.getUserProfile(any())).thenAnswer((_) async => tUserProfile);
        when(() => mockAnalyzeMedication(
              userId: any(named: 'userId'),
              ocrText: any(named: 'ocrText'),
              userAllergies: any(named: 'userAllergies'),
            )).thenAnswer((_) async => tMedication);
        return cubit;
      },
      act: (cubit) => cubit.scanAndAnalyze('path/to/image.jpg'),
      expect: () => [
        ScannerProcessingOCR(),
        const ScannerAnalyzingAI('Label Text'),
        ScannerSuccess(tMedication.copyWith(
          ocrText: 'Label Text',
          imagePath: 'path/to/image.jpg',
        )),
      ],
    );

    blocTest<ScannerCubit, ScannerState>(
      'should emit [ScannerProcessingOCR, ScannerFailure] when OCR fails',
      build: () {
        when(() => mockScanLabel(any())).thenThrow(Exception('OCR Failed'));
        return cubit;
      },
      act: (cubit) => cubit.scanAndAnalyze('path/to/image.jpg'),
      expect: () => [
        ScannerProcessingOCR(),
        const ScannerFailure('Exception: OCR Failed'),
      ],
    );

    blocTest<ScannerCubit, ScannerState>(
      'should emit ScannerSaved when saveMedication is called in ScannerSuccess state',
      build: () => cubit,
      seed: () => ScannerSuccess(tMedication),
      act: (cubit) {
        when(() => mockMedicationRepository.saveMedication(any())).thenAnswer((_) async => 1);
        return cubit.saveMedication();
      },
      expect: () => [ScannerSaved()],
      verify: (_) {
        verify(() => mockMedicationRepository.saveMedication(tMedication)).called(1);
      },
    );

    test('reset should emit ScannerInitial', () {
      cubit.reset();
      expect(cubit.state, ScannerInitial());
    });
  });
}
