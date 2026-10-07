import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;

/// Offline Tarmeez (طريقة الترميز) data: one memory-cue emoji per ayah.
///
/// Loaded from a bundled asset shaped like `{"1": ["📖", "🌍", ...], ...}`,
/// where each list is indexed by ayah number − 1.
class TarmeezRepository {
  // Singleton
  static final TarmeezRepository _instance = TarmeezRepository._();
  factory TarmeezRepository() => _instance;
  TarmeezRepository._();

  Map<int, List<String>> _emojis = {};
  bool _loaded = false;

  /// Call once at app startup (e.g. in main()).
  Future<void> init() async {
    if (_loaded) return;

    final jsonStr = await rootBundle.loadString('assets/quran/tarmeez.json');
    final Map<String, dynamic> root = json.decode(jsonStr);
    _emojis = root.map(
      (k, v) => MapEntry(int.parse(k), List<String>.from(v as List)),
    );

    _loaded = true;
  }

  /// The emoji for a single ayah, or `null` if none is available.
  String? emojiFor(int surahNumber, int ayahNumber) {
    final list = _emojis[surahNumber];
    if (list == null || ayahNumber < 1 || ayahNumber > list.length) {
      return null;
    }
    return list[ayahNumber - 1];
  }
}
