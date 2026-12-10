// Web stub for the sign-language clip recorder.
// The real implementation (sign_clip_recorder_io.dart) writes files via
// dart:io / path_provider, which do not exist on the web. Recording is
// disabled in the browser; mobile/desktop use the real version via the
// conditional export in sign_clip_recorder.dart.

import 'sign_frame_data.dart';

class SignClip {
  const SignClip({required this.label, required this.frames});

  final String label;
  final List<SignFrameData> frames;

  static SignClip fromJson(Map<String, dynamic> j) => SignClip(
        label: (j['label'] as String?) ?? '',
        frames: (j['frames'] as List<dynamic>? ?? const [])
            .whereType<Map<String, dynamic>>()
            .map(SignFrameData.fromJson)
            .toList(growable: false),
      );
}

class SignClipRecorder {
  void startClip(String label) {}

  int captureClip(String label, List<SignFrameData> frames) => 0;

  SignClip? endClip() => null;

  int countFor(String label) => 0;

  String exportJson() => '';

  Future<int> copyToClipboard() async => 0;

  Future<String> exportToFile() async => '';
}
