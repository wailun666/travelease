// Conditional export: real tflite-based detector on native platforms, stub on web.
export 'environment_sound_detector_stub.dart'
    if (dart.library.io) 'environment_sound_detector_io.dart';
