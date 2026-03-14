abstract class Failure {
  final String message;
  const Failure(this.message);
}

class ServerFailure extends Failure {
  const ServerFailure([String message = 'Server error occurred']) : super(message);
}

class CacheFailure extends Failure {
  const CacheFailure([String message = 'Cache error occurred']) : super(message);
}

class ScanFailure extends Failure {
  const ScanFailure([String message = 'Failed to scan image']) : super(message);
}

class AIAnalysisFailure extends Failure {
  const AIAnalysisFailure([String message = 'AI analysis failed']) : super(message);
}

class NetworkFailure extends Failure {
  const NetworkFailure([String message = 'No internet connection']) : super(message);
}
