import 'package:equatable/equatable.dart';

class ScanResult extends Equatable {
  final String ocrText;
  final String? imagePath;
  final DateTime timestamp;

  const ScanResult({
    required this.ocrText,
    this.imagePath,
    required this.timestamp,
  });

  @override
  List<Object?> get props => [ocrText, imagePath, timestamp];
}
