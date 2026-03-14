import '../entities/scan_result.dart';
import '../repositories/ai_repository.dart';

class ScanLabel {
  final AIRepository _repository;

  ScanLabel(this._repository);

  Future<ScanResult> call(String imagePath) {
    return _repository.scanImage(imagePath);
  }
}
