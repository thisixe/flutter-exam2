import 'package:equatable/equatable.dart';
import '../../../domain/entities/medication.dart';

abstract class ScannerState extends Equatable {
  const ScannerState();

  @override
  List<Object?> get props => [];
}

class ScannerInitial extends ScannerState {}

class ScannerCapturing extends ScannerState {}

class ScannerProcessingOCR extends ScannerState {}

class ScannerAnalyzingAI extends ScannerState {
  final String ocrText;
  const ScannerAnalyzingAI(this.ocrText);

  @override
  List<Object?> get props => [ocrText];
}

class ScannerSuccess extends ScannerState {
  final Medication medication;
  const ScannerSuccess(this.medication);

  @override
  List<Object?> get props => [medication];
}

class ScannerFailure extends ScannerState {
  final String error;
  const ScannerFailure(this.error);

  @override
  List<Object?> get props => [error];
}

class ScannerSaved extends ScannerState {}
