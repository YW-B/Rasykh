import 'package:just_audio/just_audio.dart';

import '../data/quran_repository.dart';

class AudioService {
  AudioService._internal();
  static final AudioService instance = AudioService._internal();

  final AudioPlayer _player = AudioPlayer();

  /// Mishary Alafasy whole-surah recitations. The second server is a
  /// fallback so audio keeps working if one of them goes away.
  static List<String> _surahUrls(int surah) => [
    'https://cdn.islamic.network/quran/audio-surah/128/ar.alafasy/$surah.mp3',
    'https://server8.mp3quran.net/afs/${_pad(surah)}.mp3',
  ];

  /// The same reciter, one small file per ayah. The first server numbers
  /// ayat 1–6236 through the whole Quran, the second by surah and ayah.
  static List<String> ayahUrls(int surah, int ayah) => [
    'https://cdn.islamic.network/quran/audio/128/ar.alafasy/'
        '${QuranRepository().globalAyahNumber(surah, ayah)}.mp3',
    'https://everyayah.com/data/Alafasy_128kbps/${_pad(surah)}${_pad(ayah)}.mp3',
  ];

  static String _pad(int n) => n.toString().padLeft(3, '0');

  int? _loadedSurah;
  (int, int)? _loadedAyah;

  /// Counts load requests, so a slow one that was replaced is ignored.
  int _request = 0;

  /// The surah currently loaded in the player, if any.
  int? get loadedSurah => _loadedSurah;

  /// The (surah, ayah) currently loaded for repeating, if any.
  (int, int)? get loadedAyah => _loadedAyah;

  /// Starts (or resumes) the surah. Returns false when no server could be
  /// reached, e.g. without an internet connection.
  Future<bool> playSurah(int surahNumber) async {
    if (_loadedSurah == surahNumber && _player.audioSource != null) {
      _player.play();
      return true;
    }
    _loadedSurah = surahNumber;
    _loadedAyah = null;
    return _load(_surahUrls(surahNumber), LoopMode.off);
  }

  /// Plays one ayah over and over until [stop].
  Future<bool> loopAyah(int surahNumber, int ayahNumber) {
    _loadedSurah = null;
    _loadedAyah = (surahNumber, ayahNumber);
    return _load(ayahUrls(surahNumber, ayahNumber), LoopMode.one);
  }

  Future<bool> _load(List<String> urls, LoopMode loop) async {
    final request = ++_request;
    for (final url in urls) {
      try {
        await _player.setLoopMode(loop);
        await _player.setUrl(url);
        if (request != _request) return true;
        _player.play();
        return true;
      } catch (_) {
        // Replaced by a newer request: that one reports its own result.
        if (request != _request) return true;
        // Otherwise try the next server.
      }
    }
    _loadedSurah = null;
    _loadedAyah = null;
    return false;
  }

  Future<void> pause() => _player.pause();

  Future<void> stop() {
    _request++;
    _loadedSurah = null;
    _loadedAyah = null;
    return _player.stop();
  }

  /// Stops only if a single ayah is being repeated.
  Future<void> stopAyah() async {
    if (_loadedAyah != null) await stop();
  }

  AudioPlayer get player => _player;
}
