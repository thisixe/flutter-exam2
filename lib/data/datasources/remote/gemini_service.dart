import 'dart:convert';
import 'package:google_generative_ai/google_generative_ai.dart';
import '../../../core/config/env_config.dart';

class GeminiService {
  late final GenerativeModel _model;
  bool _initialized = false;

  void init() {
    if (!EnvConfig.hasGeminiKey) {
      throw Exception('Gemini API key not configured. Add it to .env file.');
    }

    _model = GenerativeModel(
      model: 'gemini-2.0-flash',
      apiKey: EnvConfig.geminiApiKey,
      generationConfig: GenerationConfig(
        temperature: 0.3,
        maxOutputTokens: 2048,
        responseMimeType: 'application/json',
      ),
    );
    _initialized = true;
  }

  Future<Map<String, dynamic>> analyzeMedication({
    required String ocrText,
    required List<String> userAllergies,
  }) async {
    if (!_initialized) init();

    final prompt = _buildPrompt(ocrText, userAllergies);

    try {
      final response = await _model.generateContent([Content.text(prompt)]);
      final text = response.text;

      if (text == null || text.isEmpty) {
        throw Exception('Empty response from Gemini');
      }

      return jsonDecode(text) as Map<String, dynamic>;
    } catch (e) {
      throw Exception('Gemini analysis failed: $e');
    }
  }

  String _buildPrompt(String ocrText, List<String> allergies) {
    return '''
You are a medication analysis assistant. Analyze the following medication label text and provide structured information.

MEDICATION LABEL TEXT:
$ocrText

USER'S KNOWN ALLERGIES:
${allergies.isEmpty ? 'None' : allergies.join(', ')}

Please respond in JSON format with the following structure:
{
  "name": "medication name",
  "dosage": "dosage information (e.g., 500mg tablet)",
  "frequency": "how often to take (e.g., Once daily, Three times daily)",
  "instructions": "clear, simple instructions on how to take this medication in Thai and English",
  "warnings": ["list of warnings and side effects"],
  "substances": ["list of active chemical substances in this medication"],
  "hasAllergy": true/false (if any of the user's allergies match),
  "allergyReason": "explanation of why there is an allergy risk (if hasAllergy is true, otherwise empty string)",
  "summary": "brief summary of what this medication is for"
}

IMPORTANT:
- If the user has allergies, check if any active substances belong to the same drug family
- Penicillin allergies should flag: amoxicillin, ampicillin, and related drugs
- Be conservative: flag potential risks even if uncertain
- Instructions should be practical: "กินหลังอาหาร 1 เม็ด เช้า-เย็น" style
''';
  }
}
