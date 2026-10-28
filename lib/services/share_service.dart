import 'package:flutter/services.dart';

/// Android share sheet and file picker (see MainActivity.kt).
class ShareService {
  static const _channel = MethodChannel('rasykh/share');

  static Future<void> shareImage(
    Uint8List pngBytes, {
    required String fileName,
    String? text,
  }) => shareFile(pngBytes, fileName: fileName, mime: 'image/png', text: text);

  static Future<void> shareFile(
    Uint8List bytes, {
    required String fileName,
    required String mime,
    String? text,
  }) {
    return _channel.invokeMethod<void>('shareFile', {
      'bytes': bytes,
      'name': fileName,
      'mime': mime,
      'text': text,
    });
  }

  /// Opens the system file picker; returns the chosen file's bytes or null.
  static Future<Uint8List?> pickFile() =>
      _channel.invokeMethod<Uint8List>('pickFile');
}
