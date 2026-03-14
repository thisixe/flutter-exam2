import '../../domain/entities/medication.dart';
import '../../domain/entities/scan_result.dart';
import '../../domain/repositories/ai_repository.dart';
import '../datasources/remote/gemini_service.dart';
import '../datasources/remote/ml_kit_service.dart';
import '../datasources/local/hive_cache.dart';

class AIRepositoryImpl implements AIRepository {
  final GeminiService _geminiService;
  final MlKitService _mlKitService;
  final HiveCache _cache;

  AIRepositoryImpl(this._geminiService, this._mlKitService, this._cache);

  @override
  Future<ScanResult> scanImage(String imagePath) {
    return _mlKitService.recognizeText(imagePath);
  }

  @override
  Future<Medication> analyzeMedication({
    required String userId,
    required String ocrText,
    required List<String> userAllergies,
  }) async {
    // Check cache first
    final cached = _cache.getCachedAnalysisAsMap(ocrText);
    if (cached != null) {
      return _parseAnalysis(cached, userId);
    }

    // Call Gemini API
    final result = await _geminiService.analyzeMedication(
      ocrText: ocrText,
      userAllergies: userAllergies,
    );

    // Cache the result
    await _cache.cacheAnalysis(ocrText, result);

    return _parseAnalysis(result, userId);
  }

  Medication _parseAnalysis(Map<String, dynamic> json, String userId) {
    return Medication(
      userId: userId,
      name: json['name'] as String? ?? 'Unknown Medication',
      dosage: json['dosage'] as String? ?? '',
      frequency: json['frequency'] as String? ?? '',
      instructions: json['instructions'] as String? ?? '',
      warnings: (json['warnings'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      scannedDate: DateTime.now(),
      hasAllergy: json['hasAllergy'] as bool? ?? false,
      allergyReason: json['allergyReason'] as String?,
      ocrText: null,
      aiAnalysis: json['summary'] as String?,
    );
  }
}
