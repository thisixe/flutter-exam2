import '../../domain/entities/medication.dart';
import '../../domain/repositories/medication_repository.dart';
import '../datasources/local/medication_database.dart';

class MedicationRepositoryImpl implements MedicationRepository {
  final MedicationDatabase _database;

  MedicationRepositoryImpl(this._database);

  @override
  Future<List<Medication>> getAllMedications(String userId) {
    return _database.getAllMedications(userId);
  }

  @override
  Future<Medication?> getMedicationById(int id) {
    return _database.getMedicationById(id);
  }

  @override
  Future<int> saveMedication(Medication medication) {
    return _database.insertMedication(medication);
  }

  @override
  Future<void> deleteMedication(int id) {
    return _database.removeMedication(id);
  }

  @override
  Future<List<Medication>> getMedicationsWithAllergy(String userId) {
    return _database.getMedicationsWithAllergy(userId);
  }
}
