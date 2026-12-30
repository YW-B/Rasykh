import 'dart:math';

import 'mutasawi_logic.dart';
import 'progress_repository.dart';
import 'quran_repository.dart';

/// One ayah with a single word hidden and three words to choose from.
class MissingWordQuestion {
  final Ayah ayah;
  final List<String> words;
  final int hiddenIndex;
  final List<String> options;

  const MissingWordQuestion({
    required this.ayah,
    required this.words,
    required this.hiddenIndex,
    required this.options,
  });

  String get answer => _withoutPauseMarks(words[hiddenIndex]);
}

final _pauseMarks = RegExp('[\u06D6-\u06DC\u06DE\u06E9]');
final _notLetters = RegExp('[^\u0621-\u063A\u0641-\u064A\u0671]');

String _withoutPauseMarks(String word) => word.replaceAll(_pauseMarks, '');

/// The bare letters of a word, to compare words regardless of diacritics.
String _letters(String word) => word.replaceAll(_notLetters, '');

/// Up to [count] questions from [ayat], in their order. Both wrong options
/// are other words of the same part.
List<MissingWordQuestion> buildMissingWordQuestions(
  List<Ayah> ayat, {
  int count = 5,
  Random? random,
}) {
  final rng = random ?? Random();
  final pool = <String, String>{}; // letters → word as shown
  final wordsOf = <int, List<String>>{};
  for (final a in ayat) {
    final words = a.arabic
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty)
        .toList();
    wordsOf[a.number] = words;
    for (final w in words) {
      final letters = _letters(w);
      if (letters.length >= 3) {
        pool.putIfAbsent(letters, () => _withoutPauseMarks(w));
      }
    }
  }

  final questions = <MissingWordQuestion>[];
  for (final a in List.of(ayat)..shuffle(rng)) {
    if (questions.length == count) break;
    final words = wordsOf[a.number]!;
    final candidates = [
      for (int i = 0; i < words.length; i++)
        if (_letters(words[i]).length >= 3) i,
    ];
    if (candidates.isEmpty || words.length < 2) continue;
    final hidden = candidates[rng.nextInt(candidates.length)];
    final wrong = [
      for (final e in pool.entries)
        if (e.key != _letters(words[hidden])) e.value,
    ]..shuffle(rng);
    if (wrong.length < 2) continue;
    questions.add(
      MissingWordQuestion(
        ayah: a,
        words: words,
        hiddenIndex: hidden,
        options: [_withoutPauseMarks(words[hidden]), ...wrong.take(2)]
          ..shuffle(rng),
      ),
    );
  }
  return questions..sort((a, b) => a.ayah.number.compareTo(b.ayah.number));
}

/// "Continue from here": an ayah the user knows and the one after it.
class ContinueQuestion {
  final Surah surah;
  final Ayah prompt;
  final Ayah next;

  const ContinueQuestion({
    required this.surah,
    required this.prompt,
    required this.next,
  });
}

/// Random questions from everything memorized. Weak joins fill up to half.
List<ContinueQuestion> buildRandomTest({int count = 10, Random? random}) {
  final rng = random ?? Random();
  final pc = ProgressController();
  final weak = <ContinueQuestion>[];
  final strong = <ContinueQuestion>[];

  for (final surah in QuranRepository().getAllSurahs()) {
    final chunks = buildChunks(surah.ayat);
    final known = [
      for (final c in chunks)
        if (pc.isChunkCompleted(surah.number, c.index)) ...c.ayat,
    ];
    if (known.length < 2) continue;

    // Skip ayat repeated within the surah (e.g. in Ar-Rahman): more than one
    // answer would be right.
    final seen = <String, int>{};
    for (final a in surah.ayat) {
      seen[a.arabic] = (seen[a.arabic] ?? 0) + 1;
    }
    for (int i = 0; i < known.length - 1; i++) {
      final a = known[i], b = known[i + 1];
      if (b.number != a.number + 1 || seen[a.arabic]! > 1) continue;
      final q = ContinueQuestion(surah: surah, prompt: a, next: b);
      (pc.isWeakJoin(surah.number, a.number) ? weak : strong).add(q);
    }
  }

  weak.shuffle(rng);
  strong.shuffle(rng);
  final fromWeak = max(count ~/ 2, count - strong.length);
  final picked = weak.take(fromWeak).toList();
  picked.addAll(strong.take(count - picked.length));
  return picked..shuffle(rng);
}
