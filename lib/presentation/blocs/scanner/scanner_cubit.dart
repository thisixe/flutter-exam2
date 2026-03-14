import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/scan_label.dart';
import '../../../domain/usecases/analyze_medication.dart';
import '../../../domain/repositories/medication_repository.dart';
import '../../../domain/repositories/user_repository.dart';
import '../../../domain/repositories/auth_repository.dart';
import 'scanner_state.dart';

class ScannerCubit extends Cubit<ScannerState> {
  final ScanLabel _scanLabel;
  final AnalyzeMedication _analyzeMedication;
  final MedicationRepository _medicationRepository;
  final UserRepository _userRepository;
  final AuthRepository _authRepository;

  ScannerCubit({
    required ScanLabel scanLabel,
    required AnalyzeMedication analyzeMedication,
    required MedicationRepository medicationRepository,
    required UserRepository userRepository,
    required AuthRepository authRepository,
  })  : _scanLabel = scanLabel,
        _analyzeMedication = analyzeMedication,
        _medicationRepository = medicationRepository,
        _userRepository = userRepository,
        _authRepository = authRepository,
        super(ScannerInitial());

  /// Full scan flow: image → OCR → AI analysis
  Future<void> scanAndAnalyze(String imagePath) async {
    try {
      // Step 1: OCR
      emit(ScannerProcessingOCR());
      final scanResult = await _scanLabel(imagePath);

      // Step 2: AI Analysis
      emit(ScannerAnalyzingAI(scanResult.ocrText));
      final user = await _authRepository.getCurrentUser();
      if (user == null) throw Exception('User not logged in');
      
      final userProfile = await _userRepository.getUserProfile(user.id);

      final medication = await _analyzeMedication(
        userId: user.id,
        ocrText: scanResult.ocrText,
        userAllergies: userProfile.allergies,
      );

      // Add OCR text, image path, and userId to the medication
      final fullMedication = medication.copyWith(
        ocrText: scanResult.ocrText,
        imagePath: imagePath,
        userId: user.id,
      );

      emit(ScannerSuccess(fullMedication));
    } catch (e) {
      emit(ScannerFailure(e.toString()));
    }
  }

  /// Save the analyzed medication to local database
  Future<void> saveMedication() async {
    if (state is ScannerSuccess) {
      final medication = (state as ScannerSuccess).medication;
      await _medicationRepository.saveMedication(medication);
      emit(ScannerSaved());
    }
  }

  /// Reset scanner to initial state
  void reset() {
    emit(ScannerInitial());
  }
}
