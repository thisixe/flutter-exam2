import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/entities/medication.dart';
import '../../../domain/repositories/medication_repository.dart';
import '../../../domain/repositories/auth_repository.dart';
import 'history_state.dart';

class HistoryCubit extends Cubit<HistoryState> {
  final MedicationRepository _repository;
  final AuthRepository _authRepository;

  HistoryCubit(this._repository, this._authRepository) : super(HistoryLoading());

  Future<void> addOrUpdateMedication(Medication medication) async {
    await _repository.saveMedication(medication);
    await loadMedications();
  }

  Future<void> loadMedications() async {
    try {
      emit(HistoryLoading());
      final user = await _authRepository.getCurrentUser();
      if (user == null) {
        emit(HistoryError('User not logged in'));
        return;
      }
      final medications = await _repository.getAllMedications(user.id);

      if (medications.isEmpty) {
        emit(HistoryEmpty());
      } else {
        emit(HistoryLoaded(
          medications: medications,
          filtered: medications,
        ));
      }
    } catch (e) {
      emit(HistoryError(e.toString()));
    }
  }

  void filterMedications(String filterType) {
    if (state is HistoryLoaded) {
      final current = state as HistoryLoaded;
      List<dynamic> filtered;

      switch (filterType) {
        case 'allergy':
          filtered = current.medications.where((m) => m.hasAllergy).toList();
          break;
        case 'safe':
          filtered = current.medications.where((m) => !m.hasAllergy).toList();
          break;
        default:
          filtered = current.medications;
      }

      emit(HistoryLoaded(
        medications: current.medications,
        filtered: filtered.cast(),
        filterType: filterType,
      ));
    }
  }

  Future<void> deleteMedication(int id) async {
    await _repository.deleteMedication(id);
    await loadMedications();
  }
}
