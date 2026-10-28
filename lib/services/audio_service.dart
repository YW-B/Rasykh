import 'package:just_audio/just_audio.dart';

class AudioService {
  AudioService._internal();
  static final AudioService instance = AudioService._internal();

  final AudioPlayer _player = AudioPlayer();

  /// Mishary Alafasy whole-surah recitations. The second server is a
  /// fallback so audio keeps working if one of them goes away.
  static List<String> _urlsFor(int surah) => [
    'https://cdn.islamic.network/quran/audio-surah/128/ar.alafasy/$surah.mp3',
    'https://server8.mp3quran.net/afs/${surah.toString().padLeft(3, '0')}.mp3',
  ];

  int? _loadedSurah;

  /// The surah currently loaded in the player, if any.
  int? get loadedSurah => _loadedSurah;

  /// Starts (or resumes) the surah. Returns false when no server could be
  /// reached, e.g. without an internet connection.
  Future<bool> playSurah(int surahNumber) async {
    if (_loadedSurah == surahNumber && _player.audioSource != null) {
      _player.play();
      return true;
    }
    for (final url in _urlsFor(surahNumber)) {
      try {
        _loadedSurah = surahNumber;
        await _player.setUrl(url);
        _player.play();
        return true;
      } catch (_) {
        // Try the next server.
      }
    }
    _loadedSurah = null;
    return false;
  }

  Future<void> pause() => _player.pause();

  Future<void> stop() => _player.stop();

  AudioPlayer get player => _player;
}
