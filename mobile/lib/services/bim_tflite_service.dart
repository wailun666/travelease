// Conditional export: real FFI-based service on native platforms, stub on web.
export 'bim_tflite_service_stub.dart'
    if (dart.library.io) 'bim_tflite_service_io.dart';
