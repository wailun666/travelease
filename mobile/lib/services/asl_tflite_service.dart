// Conditional export: real FFI-based service on native platforms, stub on web.
export 'asl_tflite_service_stub.dart'
    if (dart.library.io) 'asl_tflite_service_io.dart';
