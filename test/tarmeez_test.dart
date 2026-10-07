import 'package:flutter_test/flutter_test.dart';
import 'package:rasykh/data/quran_repository.dart';
import 'package:rasykh/data/tarmeez_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    await QuranRepository().init();
    await TarmeezRepository().init();
  });

  test('every ayah of every surah has exactly one tarmeez emoji', () {
    final quran = QuranRepository();
    final tarmeez = TarmeezRepository();
    expect(quran.surahCount, 114);

    for (final surah in quran.getAllSurahs()) {
      for (final ayah in surah.ayat) {
        final emoji = tarmeez.emojiFor(surah.number, ayah.number);
        expect(
          emoji,
          isNotNull,
          reason: 'missing emoji for ${surah.number}:${ayah.number}',
        );
        expect(emoji, isNotEmpty);
      }
      // Nothing beyond the last ayah.
      expect(tarmeez.emojiFor(surah.number, surah.ayat.length + 1), isNull);
    }
  });

  test('spot checks', () {
    final tarmeez = TarmeezRepository();
    expect(tarmeez.emojiFor(1, 1), '📖');
    expect(tarmeez.emojiFor(2, 255), '☝️');
    expect(tarmeez.emojiFor(18, 18), '🐕');
    expect(tarmeez.emojiFor(81, 1), '☀️');
    expect(tarmeez.emojiFor(112, 1), '☝️');
    expect(tarmeez.emojiFor(999, 1), isNull);
  });
}
