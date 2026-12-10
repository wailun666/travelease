// Web stub for the camera landmark extractor.
// The real implementation (camera_landmark_extractor_service_io.dart) uses
// hand_landmarker (native JNI) and ML Kit pose detection, which do not run
// on the web. Sign translation is unavailable in the browser; the rest of
// the app works. Mobile/desktop use the real service via the conditional
// export in camera_landmark_extractor_service.dart.

import 'package:camera/camera.dart';

import 'sign_clip_recorder.dart';
import 'sign_frame_data.dart';

class CameraLandmarkExtractorService {
  final SignClipRecorder clipRecorder = SignClipRecorder();

  bool _bimMode = false;

  bool get bimMode => _bimMode;

  set bimMode(bool value) => _bimMode = value;

  void Function(List<SignFrameData> window)? onGestureWindowClosed;

  Future<void> initialize() async {
    // No-op on web.
  }

  void noteFrameDropped() {}

  Future<Map<String, dynamic>?> processCameraFrame(
    CameraImage image,
    CameraDescription camera,
  ) async {
    return null;
  }

  void startClipRecording(String label) {}

  SignClip? stopClipRecording() => null;

  Future<int> copyRecordingsToClipboard() async => 0;

  Future<String> exportRecordingsToFile() async => '';

  void dispose() {}
}
