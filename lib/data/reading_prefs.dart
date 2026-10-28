import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// How the ayah is shown while drilling.
///
/// [auto] shows the full ayah for the first half of the reps, then only the
/// first letter of each word, then nothing — so the last readings are
/// recited from memory.
enum HideMode { auto, full, hints, hidden }

/// Reader-facing display preferences, persisted on device.
class ReadingPrefs extends ChangeNotifier {
  static final ReadingPrefs _instance = ReadingPrefs._();
  factory ReadingPrefs() => _instance;
  ReadingPrefs._();

  static const _kScale = 'quran_text_scale';
  static const _kNight = 'night_reading';
  static const _kHide = 'drill_hide_mode';
  static const _kJuzAmma = 'juz_amma_first';

  /// Quran text sizes offered in Settings.
  static const List<double> scales = [0.85, 1.0, 1.2, 1.4];

  SharedPreferences? _prefs;
  double quranScale = 1.0;
  bool night = false;
  HideMode hideMode = HideMode.auto;
  bool juzAmmaFirst = false;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    reload();
  }

  /// Re-reads every value (used after restoring a backup).
  void reload() {
    final p = _prefs;
    if (p == null) return;
    final s = p.getDouble(_kScale) ?? 1.0;
    quranScale = scales.contains(s) ? s : 1.0;
    night = p.getBool(_kNight) ?? false;
    final h = p.getString(_kHide);
    hideMode = HideMode.values.firstWhere(
      (m) => m.name == h,
      orElse: () => HideMode.auto,
    );
    juzAmmaFirst = p.getBool(_kJuzAmma) ?? false;
    notifyListeners();
  }

  Future<void> setQuranScale(double v) async {
    quranScale = v;
    notifyListeners();
    await _prefs?.setDouble(_kScale, v);
  }

  Future<void> setNight(bool v) async {
    night = v;
    notifyListeners();
    await _prefs?.setBool(_kNight, v);
  }

  Future<void> setHideMode(HideMode v) async {
    hideMode = v;
    notifyListeners();
    await _prefs?.setString(_kHide, v.name);
  }

  Future<void> setJuzAmmaFirst(bool v) async {
    juzAmmaFirst = v;
    notifyListeners();
    await _prefs?.setBool(_kJuzAmma, v);
  }

  /// Quran text in the reader's chosen size and colour.
  TextStyle quranStyle(double baseSize) => GoogleFonts.amiri(
    color: night ? const Color(0xFFE9DFC7) : Colors.white,
    fontSize: baseSize * quranScale,
    height: 2.2,
  );
}

/// Arabic letters that never join to the following letter.
const _nonJoining = 'اأإآٱدذرزوؤءةى';

/// The first letter of each word (with its diacritics), the rest of the word
/// replaced by a tatweel so the word's shape is hinted, not shown.
String firstLetterHints(String ayah) {
  final words = ayah.split(RegExp(r'\s+')).where((w) => w.isNotEmpty);
  return words.map(_hintWord).join(' ');
}

String _hintWord(String word) {
  final runes = word.runes.toList();
  final first = runes.indexWhere(_isArabicLetter);
  if (first == -1) return word; // a pause mark or similar, keep as is
  final buf = StringBuffer(String.fromCharCode(runes[first]));
  var i = first + 1;
  while (i < runes.length && _isMark(runes[i])) {
    buf.writeCharCode(runes[i]);
    i++;
  }
  final hasMore = runes.skip(i).any(_isArabicLetter);
  if (hasMore && !_nonJoining.contains(String.fromCharCode(runes[first]))) {
    buf.write('ـ');
  }
  return buf.toString();
}

bool _isArabicLetter(int c) =>
    (c >= 0x0621 && c <= 0x064A && c != 0x0640) || c == 0x0671;

bool _isMark(int c) =>
    (c >= 0x064B && c <= 0x065F) || c == 0x0670 || (c >= 0x06D6 && c <= 0x06ED);
