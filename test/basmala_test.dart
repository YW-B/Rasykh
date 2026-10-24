import 'package:flutter_test/flutter_test.dart';
import 'package:rasykh/data/quran_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    await QuranRepository().init();
  });

  final marks = RegExp('[ً-ٰٟـۖ-ۭ]');
  String bare(String s) => s.replaceAll(marks, '');

  test('Al-Fatiha ayah 1 is still the Basmala', () {
    final text = QuranRepository().getAyah(1, 1)!.arabic;
    expect(bare(text), 'بسم الله الرحمن الرحيم');
  });

  test('Al-Baqarah ayah 1 is only Alif-Lam-Mim', () {
    final text = QuranRepository().getAyah(2, 1)!.arabic;
    expect(text, 'الم');
  });

  test('no ayah 1 in surahs 2-114 starts with the Basmala', () {
    final quran = QuranRepository();
    for (var s = 2; s <= 114; s++) {
      final text = quran.getAyah(s, 1)!.arabic;
      expect(text.trim(), isNotEmpty, reason: 'surah $s');
      expect(bare(text).startsWith('بسم'), isFalse, reason: 'surah $s');
    }
  });

  test('ayah counts are unchanged', () {
    final quran = QuranRepository();
    expect(quran.surahCount, 114);
    final total = quran.getAllSurahs().fold<int>(0, (n, s) => n + s.verses);
    expect(total, 6236);
    expect(quran.getSurah(2)!.verses, 286);
  });

  test('ayat beyond the first are untouched', () {
    expect(
      QuranRepository.stripBasmala(
        2,
        'بِسْمِ اللَّهِ الرَّحْمَـٰنِ الرَّحِيمِ الم',
      ),
      'الم',
    );
    expect(
      QuranRepository.stripBasmala(
        1,
        'بِسْمِ اللَّهِ الرَّحْمَـٰنِ الرَّحِيمِ',
      ),
      'بِسْمِ اللَّهِ الرَّحْمَـٰنِ الرَّحِيمِ',
    );
    // An-Naml 27:30 contains the Basmala mid-ayah; only a leading one goes.
    expect(QuranRepository().getAyah(27, 30)!.arabic, contains('بِسْمِ'));
  });
}
