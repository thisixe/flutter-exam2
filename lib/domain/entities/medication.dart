import 'package:equatable/equatable.dart';

class Medication extends Equatable {
  final int? id;
  final String userId;
  final String name;
  final String dosage;
  final String frequency;
  final String instructions;
  final List<String> warnings;
  final DateTime scannedDate;
  final bool hasAllergy;
  final String? allergyReason;
  final String? ocrText;
  final String? aiAnalysis;
  final String? imagePath;

  const Medication({
    this.id,
    required this.userId,
    required this.name,
    required this.dosage,
    required this.frequency,
    this.instructions = '',
    this.warnings = const [],
    required this.scannedDate,
    this.hasAllergy = false,
    this.allergyReason,
    this.ocrText,
    this.aiAnalysis,
    this.imagePath,
  });

  Medication copyWith({
    int? id,
    String? userId,
    String? name,
    String? dosage,
    String? frequency,
    String? instructions,
    List<String>? warnings,
    DateTime? scannedDate,
    bool? hasAllergy,
    String? allergyReason,
    String? ocrText,
    String? aiAnalysis,
    String? imagePath,
  }) {
    return Medication(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      dosage: dosage ?? this.dosage,
      frequency: frequency ?? this.frequency,
      instructions: instructions ?? this.instructions,
      warnings: warnings ?? this.warnings,
      scannedDate: scannedDate ?? this.scannedDate,
      hasAllergy: hasAllergy ?? this.hasAllergy,
      allergyReason: allergyReason ?? this.allergyReason,
      ocrText: ocrText ?? this.ocrText,
      aiAnalysis: aiAnalysis ?? this.aiAnalysis,
      imagePath: imagePath ?? this.imagePath,
    );
  }

  @override
  List<Object?> get props => [
        id, userId, name, dosage, frequency, instructions,
        warnings, scannedDate, hasAllergy, allergyReason,
        ocrText, aiAnalysis, imagePath,
      ];
}
