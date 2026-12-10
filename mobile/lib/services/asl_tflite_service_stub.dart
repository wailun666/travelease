// Web stub for the on-device ASL model (see bim_tflite_service_stub.dart).
// Mobile/desktop builds use asl_tflite_service_io.dart via the conditional
// export in asl_tflite_service.dart.

class AslTfliteService {
  bool get isModelLoaded => false;

  Future<void> initialize() async {
    // No-op on web: the native model cannot load in the browser.
  }

  Map<String, dynamic> predictGesture(List<double> landmarks) => const {};

  Map<String, dynamic> predictFrames(List<List<double>> frames) => const {};

  void dispose() {}
}
