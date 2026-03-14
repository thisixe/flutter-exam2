import '../entities/medication.dart';

abstract class MedicationRepository {
  Future<List<Medication>> getAllMedications(String userId);
  Future<Medication?> getMedicationById(int id);
  Future<int> saveMedication(Medication medication);
  Future<void> deleteMedication(int id);
  Future<List<Medication>> getMedicationsWithAllergy(String userId);
}
