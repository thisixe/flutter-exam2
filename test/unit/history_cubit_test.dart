import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:my_app/domain/entities/medication.dart';
import 'package:my_app/domain/repositories/medication_repository.dart';
import 'package:my_app/domain/repositories/auth_repository.dart';
import 'package:my_app/domain/entities/app_user.dart';
import 'package:my_app/presentation/blocs/history/history_cubit.dart';
import 'package:my_app/presentation/blocs/history/history_state.dart';

class MockMedicationRepository extends Mock implements MedicationRepository {}
class MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late HistoryCubit cubit;
  late MockMedicationRepository mockRepository;
  late MockAuthRepository mockAuthRepository;

  final tUser = const AppUser(id: 'user123', email: 'test@example.com', name: 'Test User');

  setUp(() {
    mockRepository = MockMedicationRepository();
    mockAuthRepository = MockAuthRepository();
    cubit = HistoryCubit(mockRepository, mockAuthRepository);

    when(() => mockAuthRepository.getCurrentUser()).thenAnswer((_) async => tUser);
  });

  tearDown(() {
    cubit.close();
  });

  final tMedications = [
    Medication(
      id: 1,
      userId: 'user123',
      name: 'Med 1',
      dosage: '10mg',
      frequency: 'Daily',
      scannedDate: DateTime(2024, 1, 1),
      hasAllergy: false,
    ),
    Medication(
      id: 2,
      userId: 'user123',
      name: 'Med 2',
      dosage: '20mg',
      frequency: 'twice daily',
      scannedDate: DateTime(2024, 1, 2),
      hasAllergy: true,
    ),
  ];

  group('HistoryCubit', () {
    test('initial state should be HistoryLoading', () {
      expect(cubit.state, HistoryLoading());
    });

    blocTest<HistoryCubit, HistoryState>(
      'should emit [HistoryLoading, HistoryLoaded] when medications are loaded successfully',
      build: () {
        when(() => mockRepository.getAllMedications(any())).thenAnswer((_) async => tMedications);
        return cubit;
      },
      act: (cubit) => cubit.loadMedications(),
      expect: () => [
        HistoryLoading(),
        HistoryLoaded(medications: tMedications, filtered: tMedications),
      ],
    );

    blocTest<HistoryCubit, HistoryState>(
      'should emit [HistoryLoading, HistoryEmpty] when no medications exist',
      build: () {
        when(() => mockRepository.getAllMedications(any())).thenAnswer((_) async => []);
        return cubit;
      },
      act: (cubit) => cubit.loadMedications(),
      expect: () => [
        HistoryLoading(),
        HistoryEmpty(),
      ],
    );

    blocTest<HistoryCubit, HistoryState>(
      'should emit [HistoryLoading, HistoryError] when loading fails',
      build: () {
        when(() => mockRepository.getAllMedications(any())).thenThrow(Exception('Load failed'));
        return cubit;
      },
      act: (cubit) => cubit.loadMedications(),
      expect: () => [
        HistoryLoading(),
        const HistoryError('Exception: Load failed'),
      ],
    );

    blocTest<HistoryCubit, HistoryState>(
      'should emit HistoryLoaded with filtered medications when filterMedications is called',
      build: () => cubit,
      seed: () => HistoryLoaded(medications: tMedications, filtered: tMedications),
      act: (cubit) => cubit.filterMedications('allergy'),
      expect: () => [
        HistoryLoaded(
          medications: tMedications,
          filtered: [tMedications[1]],
          filterType: 'allergy',
        ),
      ],
    );

    blocTest<HistoryCubit, HistoryState>(
      'should reload medications after deleting one',
      build: () {
        when(() => mockRepository.deleteMedication(any())).thenAnswer((_) async => {});
        when(() => mockRepository.getAllMedications(any())).thenAnswer((_) async => [tMedications[1]]);
        return cubit;
      },
      act: (cubit) => cubit.deleteMedication(1),
      expect: () => [
        HistoryLoading(),
        HistoryLoaded(medications: [tMedications[1]], filtered: [tMedications[1]]),
      ],
      verify: (_) {
        verify(() => mockRepository.deleteMedication(1)).called(1);
      },
    );
  });
}
