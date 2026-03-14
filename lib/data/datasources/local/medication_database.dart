import 'dart:convert';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'dart:io';
import 'medication_table.dart';
import '../../../domain/entities/medication.dart';

part 'medication_database.g.dart';

@DriftDatabase(tables: [MedicationEntries])
class MedicationDatabase extends _$MedicationDatabase {
  MedicationDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (m) async {
        await m.createAll();
      },
      onUpgrade: (m, from, to) async {
        if (from < 2) {
          // Add userId column if migrating from version 1
          await m.addColumn(medicationEntries, medicationEntries.userId);
        }
      },
    );
  }

  // -- CRUD Operations --

  Future<List<Medication>> getAllMedications(String userId) async {
    final entries = await (select(medicationEntries)
          ..where((t) => t.userId.equals(userId))
          ..orderBy([(t) => OrderingTerm.desc(t.scannedDate)]))
        .get();
    return entries.map(_entryToMedication).toList();
  }

  Future<Medication?> getMedicationById(int id) async {
    final entry = await (select(medicationEntries)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    return entry != null ? _entryToMedication(entry) : null;
  }

  Future<int> insertMedication(Medication medication) async {
    return into(medicationEntries).insert(
      MedicationEntriesCompanion.insert(
        userId: medication.userId,
        name: medication.name,
        dosage: medication.dosage,
        frequency: medication.frequency,
        instructions: Value(medication.instructions),
        warnings: Value(jsonEncode(medication.warnings)),
        scannedDate: medication.scannedDate,
        hasAllergy: Value(medication.hasAllergy),
        allergyReason: Value(medication.allergyReason),
        ocrText: Value(medication.ocrText),
        aiAnalysis: Value(medication.aiAnalysis),
        imagePath: Value(medication.imagePath),
      ),
    );
  }

  Future<void> removeMedication(int id) async {
    await (delete(medicationEntries)..where((t) => t.id.equals(id))).go();
  }

  Future<List<Medication>> getMedicationsWithAllergy(String userId) async {
    final entries = await (select(medicationEntries)
          ..where((t) => t.userId.equals(userId) & t.hasAllergy.equals(true))
          ..orderBy([(t) => OrderingTerm.desc(t.scannedDate)]))
        .get();
    return entries.map(_entryToMedication).toList();
  }

  // -- Helpers --

  Medication _entryToMedication(MedicationEntry entry) {
    List<String> warnings = [];
    try {
      warnings = List<String>.from(jsonDecode(entry.warnings));
    } catch (_) {}

    return Medication(
      id: entry.id,
      userId: entry.userId,
      name: entry.name,
      dosage: entry.dosage,
      frequency: entry.frequency,
      instructions: entry.instructions,
      warnings: warnings,
      scannedDate: entry.scannedDate,
      hasAllergy: entry.hasAllergy,
      allergyReason: entry.allergyReason,
      ocrText: entry.ocrText,
      aiAnalysis: entry.aiAnalysis,
      imagePath: entry.imagePath,
    );
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'medications.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
