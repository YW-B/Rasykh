import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:rasykh/data/backup.dart';
import 'package:rasykh/data/mutasawi_logic.dart';
import 'package:rasykh/data/progress_repository.dart';
import 'package:rasykh/data/quran_repository.dart';
import 'package:rasykh/data/reading_prefs.dart';
import 'package:rasykh/data/recall_questions.dart';
import 'package:rasykh/services/audio_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

Uint8List _file(Map<String, Object?> prefs) => Uint8List.fromList(
  utf8.encode(jsonEncode({'app': 'rasykh', 'version': 1, 'prefs': prefs})),
);

ChunkProgress _part(int surah, int chunk, int ayat) => ChunkProgress(
  surahNumber: surah,
  chunkIndex: chunk,
  ayatCount: ayat,
  lastAyahNumberInsideChunk: ayat,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final pc = ProgressController();
  final quran = QuranRepository();

  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    await quran.init();
    await pc.init();
    await ReadingPrefs().init();
  });

  setUp(() async {
    await (await SharedPreferences.getInstance()).clear();
    pc.reloadFromPrefs();
  });

  test('every font the app uses is bundled', () async {
    GoogleFonts.config.allowRuntimeFetching = false;
    for (final w in [FontWeight.w400, FontWeight.w700]) {
      GoogleFonts.amiri(fontWeight: w);
    }
    for (final w in FontWeight.values.sublist(2, 8)) {
      GoogleFonts.inter(fontWeight: w);
    }
    for (final w in FontWeight.values.sublist(3, 7)) {
      GoogleFonts.scheherazadeNew(fontWeight: w);
    }
    GoogleFonts.interTextTheme();
    await GoogleFonts.pendingFonts(); // throws when a font file is missing
  });

  test('damaged backups are refused and nothing is lost', () async {
    await pc.markKnown([_part(112, 0, 4)]);

    final damaged = <Map<String, Object?>>[
      {
        'streak_days': {'t': 'i', 'v': 'x'},
      },
      {
        'streak_days': {'t': 's', 'v': 'x'},
      },
      {
        'chunk_progress_map_json': {'t': 's', 'v': '{"1:0":'},
      },
      {
        'chunk_progress_map_json': {'t': 's', 'v': '{"1:0":{"surahNumber":1}}'},
      },
      {
        'last_position_json': {
          't': 's',
          'v': '{"surahNumber":999,"chunkIndex":0,"ayahNumber":1}',
        },
      },
      {'streak_days': 5},
      {},
    ];
    for (final prefs in damaged) {
      expect(Backup.parse(_file(prefs)), isNull, reason: '$prefs');
    }
    expect(pc.totalAyatMemorized, 4);
  });

  test('unknown entries in a backup are ignored', () {
    final values = Backup.parse(
      _file({
        'something_else': {'t': 's', 'v': 'x'},
        'streak_days': {'t': 'i', 'v': 3},
      }),
    );
    expect(values, {'streak_days': 3});
  });

  test('stored values of the wrong type never stop the app opening', () async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('streak_days', 'x');
    await prefs.setInt('weak_joins', 1);
    pc.reloadFromPrefs();
    expect(pc.streakDays, 0);
  });

  test('known parts go to review, spread out, and can be undone', () async {
    // A drill already started must survive an undo.
    await pc.saveDrillState(
      surahNumber: 78,
      chunkIndex: 0,
      ayatCount: 10,
      lastAyahNumber: 1,
      completedSections: 0,
      sectionReps: [
        [7],
      ],
    );
    final parts = [
      for (int s = 78; s <= 114; s++)
        for (final c in buildChunks(quran.getSurahAyat(s)))
          _part(s, c.index, c.ayat.length),
    ];
    final previous = await pc.markKnown(parts);

    expect(previous, hasLength(parts.length));
    expect(pc.totalAyatMemorized, 564);
    expect(pc.streakDays, 0);
    expect(pc.ayatMemorizedToday, 0);
    expect(pc.pendingMilestone.value, isNull);
    expect(pc.dueReviewCount, 0, reason: 'nothing due on the first day');
    final perDay = <int, int>{};
    for (final d in pc.dueDays) {
      perDay[d] = (perDay[d] ?? 0) + 1;
    }
    expect(perDay.values.reduce(max), 5);

    // Adding the same parts again changes nothing.
    expect(await pc.markKnown(parts), isEmpty);
    expect(pc.totalAyatMemorized, 564);

    await pc.undoKnown(previous);
    expect(pc.totalAyatMemorized, 0);
    expect(pc.isChunkCompleted(114, 0), isFalse);
    expect(pc.loadChunkProgress(78, 0)!.sectionReps, [
      [7],
    ]);
  });

  test('missing word: every part of the Quran gives sound questions', () {
    var parts = 0, skipped = 0;
    for (final surah in quran.getAllSurahs()) {
      for (final chunk in buildChunks(surah.ayat)) {
        parts++;
        final qs = buildMissingWordQuestions(chunk.ayat, random: Random(1));
        if (qs.isEmpty) skipped++;
        for (final q in qs) {
          final where = '${surah.number}:${q.ayah.number}';
          // The ayah itself is shown word for word, never altered.
          expect(
            q.words.join(' '),
            q.ayah.arabic.trim().split(RegExp(r'\s+')).join(' '),
            reason: where,
          );
          expect(q.options.toSet(), hasLength(3), reason: where);
          expect(q.options, contains(q.answer), reason: where);
        }
      }
    }
    expect(skipped, lessThan(parts ~/ 50), reason: '$skipped of $parts');
  });

  test('random test asks only about memorized ayat', () async {
    expect(pc.canTest, isFalse);
    await pc.markKnown([_part(67, 0, 10), _part(112, 0, 4)]);
    await pc.markWeakJoin(112, 2);
    expect(pc.canTest, isTrue);

    final qs = buildRandomTest();
    expect(qs, hasLength(10));
    for (final q in qs) {
      expect([67, 112], contains(q.surah.number));
      expect(q.next.number, q.prompt.number + 1);
      if (q.surah.number == 67) expect(q.next.number, lessThanOrEqualTo(10));
    }
    expect(
      qs.any((q) => q.surah.number == 112 && q.prompt.number == 2),
      isTrue,
      reason: 'weak joins are always included',
    );
  });

  test('ayah audio points at the right files', () {
    expect(quran.globalAyahNumber(1, 1), 1);
    expect(quran.globalAyahNumber(2, 255), 262);
    expect(quran.globalAyahNumber(81, 29), 5829);
    expect(quran.globalAyahNumber(114, 6), 6236);
    expect(AudioService.ayahUrls(2, 255).last, endsWith('/002255.mp3'));
  });
}
