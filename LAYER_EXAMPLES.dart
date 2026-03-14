// Example code for Domain and Data layers
// Copy these into proper lib/domain/ and lib/data/ directory structures

import 'dart:async';

// lib/domain/entities/medication.dart
class Medication {
  final String id;
  final String name;
  final String dosage;
  final String frequency;
  final String instructions;
  final List<String> warnings;
  final List<String> sideEffects;
  final DateTime scannedDate;
  final bool hasAllergy;
  final String? allergyReason;
  final String? rawOcrText;

  Medication({
    required this.id,
    required this.name,
    required this.dosage,
    required this.frequency,
    required this.instructions,
    required this.warnings,
    required this.sideEffects,
    required this.scannedDate,
    required this.hasAllergy,
    this.allergyReason,
    this.rawOcrText,
  });

  factory Medication.fromGeminiResponse({
    required String medicationText,
    required Map<String, dynamic> analysisResult,
    required List<String> userAllergies,
  }) {
    final hasAllergy = analysisResult['hasAllergy'] as bool;
    return Medication(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: analysisResult['name'] ?? 'Unknown',
      dosage: analysisResult['dosage'] ?? '',
      frequency: analysisResult['frequency'] ?? '',
      instructions: analysisResult['instructions'] ?? '',
      warnings: List<String>.from(analysisResult['warnings'] ?? []),
      sideEffects: List<String>.from(analysisResult['sideEffects'] ?? []),
      scannedDate: DateTime.now(),
      hasAllergy: hasAllergy,
      allergyReason: analysisResult['allergyReason'],
      rawOcrText: medicationText,
    );
  }
}

// lib/domain/entities/user_profile.dart
class UserProfile {
  final String id;
  final String name;
  final List<String> allergies;
  final DateTime createdAt;
  final DateTime updatedAt;

  UserProfile({
    required this.id,
    required this.name,
    required this.allergies,
    required this.createdAt,
    required this.updatedAt,
  });
}

// lib/domain/repositories/medication_repository.dart
abstract class MedicationRepository {
  Future<Medication> analyzeMedication({
    required String ocrText,
    required List<String> userAllergies,
  });

  Future<List<Medication>> getHistory();
  Future<void> saveMedication(Medication medication);
  Future<void> deleteMedication(String id);
  Future<Medication?> getMedicationById(String id);
}

// lib/domain/repositories/user_repository.dart
abstract class UserRepository {
  Future<UserProfile?> getUserProfile();
  Future<void> updateUserProfile(UserProfile profile);
  Future<void> addAllergy(String allergy);
  Future<void> removeAllergy(String allergy);
}

// lib/domain/usecases/analyze_medication_usecase.dart
class AnalyzeMedicationUseCase {
  final MedicationRepository medicationRepository;
  final UserRepository userRepository;

  AnalyzeMedicationUseCase({
    required this.medicationRepository,
    required this.userRepository,
  });

  Future<Medication> call({
    required String ocrText,
  }) async {
    // Get user allergies
    final profile = await userRepository.getUserProfile();
    final userAllergies = profile?.allergies ?? [];

    // Analyze with Gemini
    final medication = await medicationRepository.analyzeMedication(
      ocrText: ocrText,
      userAllergies: userAllergies,
    );

    return medication;
  }
}

// lib/domain/usecases/get_medication_history_usecase.dart
class GetMedicationHistoryUseCase {
  final MedicationRepository medicationRepository;

  GetMedicationHistoryUseCase({required this.medicationRepository});

  Future<List<Medication>> call() async {
    return medicationRepository.getHistory();
  }
}

// lib/data/models/medication_model.dart
class MedicationModel extends Medication {
  MedicationModel({
    required String id,
    required String name,
    required String dosage,
    required String frequency,
    required String instructions,
    required List<String> warnings,
    required List<String> sideEffects,
    required DateTime scannedDate,
    required bool hasAllergy,
    String? allergyReason,
    String? rawOcrText,
  }) : super(
    id: id,
    name: name,
    dosage: dosage,
    frequency: frequency,
    instructions: instructions,
    warnings: warnings,
    sideEffects: sideEffects,
    scannedDate: scannedDate,
    hasAllergy: hasAllergy,
    allergyReason: allergyReason,
    rawOcrText: rawOcrText,
  );

  factory MedicationModel.fromJson(Map<String, dynamic> json) {
    return MedicationModel(
      id: json['id'],
      name: json['name'],
      dosage: json['dosage'],
      frequency: json['frequency'],
      instructions: json['instructions'],
      warnings: List<String>.from(json['warnings'] ?? []),
      sideEffects: List<String>.from(json['sideEffects'] ?? []),
      scannedDate: DateTime.parse(json['scannedDate']),
      hasAllergy: json['hasAllergy'],
      allergyReason: json['allergyReason'],
      rawOcrText: json['rawOcrText'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'dosage': dosage,
      'frequency': frequency,
      'instructions': instructions,
      'warnings': warnings,
      'sideEffects': sideEffects,
      'scannedDate': scannedDate.toIso8601String(),
      'hasAllergy': hasAllergy,
      'allergyReason': allergyReason,
      'rawOcrText': rawOcrText,
    };
  }
}

// lib/data/datasources/remote_medication_datasource.dart
abstract class RemoteMedicationDataSource {
  Future<Map<String, dynamic>> analyzeMedicationWithGemini({
    required String ocrText,
    required List<String> userAllergies,
  });
}

class RemoteMedicationDataSourceImpl implements RemoteMedicationDataSource {
  final String geminiApiKey;

  RemoteMedicationDataSourceImpl({required this.geminiApiKey});

  @override
  Future<Map<String, dynamic>> analyzeMedicationWithGemini({
    required String ocrText,
    required List<String> userAllergies,
  }) async {
    // TODO: Implement call to google_generative_ai package
    // Example response structure:
    // {
    //   "name": "Amoxicillin Trihydrate",
    //   "dosage": "250mg capsule",
    //   "frequency": "Three times daily",
    //   "instructions": "Take with water...",
    //   "warnings": ["May cause allergic reactions..."],
    //   "sideEffects": ["Nausea", "Diarrhea"],
    //   "hasAllergy": true,
    //   "allergyReason": "Contains Penicillin"
    // }
    throw UnimplementedError();
  }
}

// lib/data/datasources/local_medication_datasource.dart
abstract class LocalMedicationDataSource {
  Future<List<Map<String, dynamic>>> getHistory();
  Future<void> saveMedication(Map<String, dynamic> medicationJson);
  Future<void> deleteMedication(String id);
  Future<Map<String, dynamic>?> getMedicationById(String id);
}

class LocalMedicationDataSourceImpl implements LocalMedicationDataSource {
  // TODO: Implement with Isar database
  // final Isar isar;
  
  @override
  Future<List<Map<String, dynamic>>> getHistory() {
    throw UnimplementedError();
  }

  @override
  Future<void> saveMedication(Map<String, dynamic> medicationJson) {
    throw UnimplementedError();
  }

  @override
  Future<void> deleteMedication(String id) {
    throw UnimplementedError();
  }

  @override
  Future<Map<String, dynamic>?> getMedicationById(String id) {
    throw UnimplementedError();
  }
}

// lib/data/repositories/medication_repository_impl.dart
class MedicationRepositoryImpl implements MedicationRepository {
  final RemoteMedicationDataSource remoteDataSource;
  final LocalMedicationDataSource localDataSource;

  MedicationRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Medication> analyzeMedication({
    required String ocrText,
    required List<String> userAllergies,
  }) async {
    try {
      // Get analysis from Gemini
      final analysisResult = await remoteDataSource.analyzeMedicationWithGemini(
        ocrText: ocrText,
        userAllergies: userAllergies,
      );

      // Convert to entity
      final medication = Medication.fromGeminiResponse(
        medicationText: ocrText,
        analysisResult: analysisResult,
        userAllergies: userAllergies,
      );

      // Cache locally
      final model = MedicationModel(
        id: medication.id,
        name: medication.name,
        dosage: medication.dosage,
        frequency: medication.frequency,
        instructions: medication.instructions,
        warnings: medication.warnings,
        sideEffects: medication.sideEffects,
        scannedDate: medication.scannedDate,
        hasAllergy: medication.hasAllergy,
        allergyReason: medication.allergyReason,
        rawOcrText: medication.rawOcrText,
      );

      await localDataSource.saveMedication(model.toJson());

      return medication;
    } catch (e) {
      throw Exception('Failed to analyze medication: $e');
    }
  }

  @override
  Future<List<Medication>> getHistory() async {
    try {
      final jsonList = await localDataSource.getHistory();
      return jsonList
          .map((json) => MedicationModel.fromJson(json))
          .cast<Medication>()
          .toList();
    } catch (e) {
      throw Exception('Failed to get history: $e');
    }
  }

  @override
  Future<void> saveMedication(Medication medication) async {
    try {
      final model = MedicationModel(
        id: medication.id,
        name: medication.name,
        dosage: medication.dosage,
        frequency: medication.frequency,
        instructions: medication.instructions,
        warnings: medication.warnings,
        sideEffects: medication.sideEffects,
        scannedDate: medication.scannedDate,
        hasAllergy: medication.hasAllergy,
        allergyReason: medication.allergyReason,
        rawOcrText: medication.rawOcrText,
      );
      await localDataSource.saveMedication(model.toJson());
    } catch (e) {
      throw Exception('Failed to save medication: $e');
    }
  }

  @override
  Future<void> deleteMedication(String id) async {
    try {
      await localDataSource.deleteMedication(id);
    } catch (e) {
      throw Exception('Failed to delete medication: $e');
    }
  }

  @override
  Future<Medication?> getMedicationById(String id) async {
    try {
      final json = await localDataSource.getMedicationById(id);
      return json != null ? MedicationModel.fromJson(json) : null;
    } catch (e) {
      throw Exception('Failed to get medication: $e');
    }
  }
}
