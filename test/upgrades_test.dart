import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:rasykh/data/backup.dart';
import 'package:rasykh/data/progress_repository.dart';
import 'package:rasykh/data/reading_prefs.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('first-letter hints keep one letter (with its marks) per word', () {
    expect(firstLetterHints('قُلْ هُوَ اللَّهُ أَحَدٌ'), 'قُـ هُـ ا أَ');
    // Words with no Arabic letter (pause marks) are kept as they are.
    expect(firstLetterHints('ذَٰلِكَ ۚ'), 'ذَٰ ۚ');
  });

  test(
    'drill state, repeat protection, weak joins, daily count, backup',
    () async {
      SharedPreferences.setMockInitialValues({});
      final pc = ProgressController();
      await pc.init();
      await ReadingPrefs().init();

      // Taps mid-section are saved and come back.
      await pc.saveDrillState(
        surahNumber: 112,
        chunkIndex: 0,
        ayatCount: 4,
        lastAyahNumber: 1,
        completedSections: 0,
        sectionReps: [
          [12, 0],
          [0],
          [0],
        ],
      );
      expect(pc.loadChunkProgress(112, 0)!.sectionReps, [
        [12, 0],
        [0],
        [0],
      ]);

      // Finishing the part counts its ayat once, including today.
      await pc.markChunkCompleted(
        surahNumber: 112,
        chunkIndex: 0,
        ayatCount: 4,
        lastAyahNumber: 4,
      );
      expect(pc.totalAyatMemorized, 4);
      expect(pc.ayatMemorizedToday, 4);
      final due = pc.loadChunkProgress(112, 0)!.dueDate;

      // "Repeat" re-drills a finished part: it must stay finished, keep its
      // review date, and finishing again must not double-count.
      await pc.saveDrillState(
        surahNumber: 112,
        chunkIndex: 0,
        ayatCount: 4,
        lastAyahNumber: 1,
        completedSections: 0,
        sectionReps: [
          [3, 0],
          [0],
          [0],
        ],
      );
      expect(pc.isChunkCompleted(112, 0), isTrue);
      expect(pc.loadChunkProgress(112, 0)!.dueDate, due);
      await pc.markChunkCompleted(
        surahNumber: 112,
        chunkIndex: 0,
        ayatCount: 4,
        lastAyahNumber: 4,
      );
      expect(pc.totalAyatMemorized, 4);

      // Weak joins are remembered and cleared.
      await pc.markWeakJoin(112, 2);
      expect(pc.isWeakJoin(112, 2), isTrue);

      // Backup round-trip: wipe, restore, everything is back.
      await ReadingPrefs().setQuranScale(1.2);
      final bytes = await Backup.create();
      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();
      pc.reloadFromPrefs();
      expect(pc.totalAyatMemorized, 0);

      final values = Backup.parse(bytes);
      expect(values, isNotNull);
      await Backup.restore(values!);
      expect(pc.totalAyatMemorized, 4);
      expect(pc.isChunkCompleted(112, 0), isTrue);
      expect(pc.isWeakJoin(112, 2), isTrue);
      expect(ReadingPrefs().quranScale, 1.2);

      await pc.clearWeakJoin(112, 2);
      expect(pc.isWeakJoin(112, 2), isFalse);

      // Anything that isn't a Rasykh backup is rejected.
      expect(Backup.parse(bytesOf('{"app":"other"}')), isNull);
      expect(Backup.parse(bytesOf('not json')), isNull);
    },
  );
}

Uint8List bytesOf(String s) => Uint8List.fromList(utf8.encode(s));
