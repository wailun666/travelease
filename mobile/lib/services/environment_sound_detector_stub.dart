// Web stub for the environment sound detector.
// The real implementation (environment_sound_detector_io.dart) runs a
// tflite model over the microphone, which does not work on the web. Sound
// alerts simply never fire in the browser; mobile/desktop use the real
// service via the conditional export in environment_sound_detector.dart.

import 'dart:async';

import '../models/entities/environment_sound.dart';

class EnvironmentSoundException implements Exception {
  final String message;

  const EnvironmentSoundException(this.message);

  @override
  String toString() => message;
}

class EnvironmentSoundDetector {
  factory EnvironmentSoundDetector() => _instance;

  EnvironmentSoundDetector._();

  static final EnvironmentSoundDetector _instance =
      EnvironmentSoundDetector._();

  final StreamController<SoundDetectionSnapshot> _snapshots =
      StreamController<SoundDetectionSnapshot>.broadcast();
  final StreamController<EnvironmentSoundDetection> _alerts =
      StreamController<EnvironmentSoundDetection>.broadcast();
  final StreamController<String> _errors = StreamController<String>.broadcast();

  Stream<SoundDetectionSnapshot> get snapshots => _snapshots.stream;

  Stream<EnvironmentSoundDetection> get alerts => _alerts.stream;

  Stream<String> get errors => _errors.stream;

  bool get isMonitoring => false;

  Future<void> initializeMonitoring() async {
    // No-op on web.
  }

  Future<void> initialize() async {
    // No-op on web.
  }

  Future<void> start({
    required Set<EnvironmentSoundType> enabledTypes,
    required SoundSensitivity sensitivity,
  }) async {
    // No-op on web: alerts are never emitted.
  }

  void updateConfiguration({
    required Set<EnvironmentSoundType> enabledTypes,
    required SoundSensitivity sensitivity,
  }) {}

  Future<void> stop() async {}

  Future<void> dispose() async {
    await _snapshots.close();
    await _alerts.close();
    await _errors.close();
  }
}
