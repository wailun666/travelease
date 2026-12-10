// Web stub for the on-device BIM sign-language model.
//
// The real implementation (bim_tflite_service_io.dart) uses dart:ffi and
// tflite_flutter, which do not exist on the web. This stub keeps the app
// compiling and running on web — sign translation simply reports that it is
// unavailable. Mobile/desktop builds use the real service via the
// conditional export in bim_tflite_service.dart.

import 'sign_frame_data.dart';

class BimSignRecognition {
  const BimSignRecognition({
    required this.word,
    required this.confidence,
    required this.glosses,
    required this.malay,
    required this.chinese,
    required this.english,
    required this.matched,
  });

  final String word;
  final double confidence;
  final List<String> glosses;
  final String malay;
  final String chinese;
  final String english;
  final bool matched;

  factory BimSignRecognition.fromJson(Map<String, dynamic> json) {
    return BimSignRecognition(
      word: json['word'] as String? ?? '',
      confidence: (json['confidence'] as num?)?.toDouble() ?? 0,
      glosses: (json['glosses'] as List<dynamic>? ?? const [])
          .whereType<String>()
          .toList(growable: false),
      malay: json['malay'] as String? ?? '',
      chinese: json['chinese'] as String? ?? '',
      english: json['english'] as String? ?? '',
      matched: json['matched'] as bool? ?? false,
    );
  }
}

class BimSignRecognitionException implements Exception {
  const BimSignRecognitionException(this.message);

  final String message;

  @override
  String toString() => 'BimSignRecognitionException: $message';
}

class BimTfliteService {
  bool get isModelLoaded => false;

  int get glossCount => 0;

  double lastMargin = 0;

  Future<void> initialize() async {
    // No-op on web: the native model cannot load in the browser.
  }

  Future<BimSignRecognition> recognizeClip(
    List<SignFrameData> frames, {
    required List<String> previousGlosses,
  }) async {
    throw const BimSignRecognitionException(
      'Sign translation is not available on the web.',
    );
  }

  void dispose() {}
}
