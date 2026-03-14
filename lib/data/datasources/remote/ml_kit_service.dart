import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import '../../../domain/entities/scan_result.dart';

class MlKitService {
  final TextRecognizer _textRecognizer = TextRecognizer();

  Future<ScanResult> recognizeText(String imagePath) async {
    try {
      final inputImage = InputImage.fromFilePath(imagePath);
      final recognizedText = await _textRecognizer.processImage(inputImage);

      final fullText = recognizedText.text;

      if (fullText.isEmpty) {
        throw Exception('No text found in the image');
      }

      return ScanResult(
        ocrText: fullText,
        imagePath: imagePath,
        timestamp: DateTime.now(),
      );
    } catch (e) {
      throw Exception('Failed to scan text: $e');
    }
  }

  void dispose() {
    _textRecognizer.close();
  }
}
