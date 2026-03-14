import '../entities/medication.dart';
import '../entities/scan_result.dart';

abstract class AIRepository {
  /// Scan image with ML Kit OCR and return extracted text
  Future<ScanResult> scanImage(String imagePath);

  /// Analyze medication text with Gemini AI
  /// Returns a full Medication entity with AI-generated fields
  Future<Medication> analyzeMedication({
    required String userId,
    required String ocrText,
    required List<String> userAllergies,
  });
}
