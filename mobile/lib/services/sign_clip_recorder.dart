// Conditional export: real file-based recorder on native platforms, stub on web.
export 'sign_clip_recorder_stub.dart'
    if (dart.library.io) 'sign_clip_recorder_io.dart';
