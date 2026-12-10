// Conditional export: real native pipeline on mobile/desktop, stub on web.
export 'camera_landmark_extractor_service_stub.dart'
    if (dart.library.io) 'camera_landmark_extractor_service_io.dart';
