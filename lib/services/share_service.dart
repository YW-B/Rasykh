import 'package:flutter/services.dart';

/// Opens the Android share sheet for an image (see MainActivity.kt).
class ShareService {
  static const _channel = MethodChannel('rasykh/share');

  static Future<void> shareImage(
    Uint8List pngBytes, {
    required String fileName,
    String? text,
  }) {
    return _channel.invokeMethod<void>('shareImage', {
      'bytes': pngBytes,
      'name': fileName,
      'text': text,
    });
  }
}
