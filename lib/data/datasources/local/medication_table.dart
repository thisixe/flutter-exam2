import 'package:drift/drift.dart';

// Table definition for Drift
class MedicationEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get userId => text()();
  TextColumn get name => text()();
  TextColumn get dosage => text()();
  TextColumn get frequency => text()();
  TextColumn get instructions => text().withDefault(const Constant(''))();
  TextColumn get warnings => text().withDefault(const Constant('[]'))(); // JSON array
  DateTimeColumn get scannedDate => dateTime()();
  BoolColumn get hasAllergy => boolean().withDefault(const Constant(false))();
  TextColumn get allergyReason => text().nullable()();
  TextColumn get ocrText => text().nullable()();
  TextColumn get aiAnalysis => text().nullable()();
  TextColumn get imagePath => text().nullable()();
}
