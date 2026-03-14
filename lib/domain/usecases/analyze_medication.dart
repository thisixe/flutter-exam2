import '../entities/medication.dart';
import '../repositories/ai_repository.dart';

class AnalyzeMedication {
  final AIRepository _repository;

  AnalyzeMedication(this._repository);

  Future<Medication> call({
    required String userId,
    required String ocrText,
    required List<String> userAllergies,
  }) {
    return _repository.analyzeMedication(
      userId: userId,
      ocrText: ocrText,
      userAllergies: userAllergies,
    );
  }
}
