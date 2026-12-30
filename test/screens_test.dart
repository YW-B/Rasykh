import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:rasykh/data/mutasawi_logic.dart';
import 'package:rasykh/data/progress_repository.dart';
import 'package:rasykh/data/quran_repository.dart';
import 'package:rasykh/data/reading_prefs.dart';
import 'package:rasykh/l10n/l10n.dart';
import 'package:rasykh/screens/known_surahs_screen.dart';
import 'package:rasykh/screens/library_screen.dart';
import 'package:rasykh/screens/memorize_screen.dart';
import 'package:rasykh/screens/random_test_screen.dart';
import 'package:rasykh/screens/recall_challenge_screen.dart';
import 'package:rasykh/screens/stats_settings_screen.dart';
import 'package:rasykh/services/reminder_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Opens each new or changed screen on a small phone, in a left-to-right and
/// a right-to-left language. Any layout overflow fails the test.
void main() {
  final pc = ProgressController();

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    GoogleFonts.config.allowRuntimeFetching = false;
    SharedPreferences.setMockInitialValues({});
    await QuranRepository().init();
    await pc.init();
    await ReadingPrefs().init();
    await ReminderService().init();
    // Load the real fonts first, so text is measured as on a phone.
    for (final w in FontWeight.values.sublist(3, 7)) {
      GoogleFonts.inter(fontWeight: w);
      GoogleFonts.amiri(fontWeight: w);
      GoogleFonts.scheherazadeNew(fontWeight: w);
    }
    await GoogleFonts.pendingFonts();
    await pc.markKnown([
      for (final n in [112, 67])
        knownPart(
          QuranRepository().getSurah(n)!,
          buildChunks(QuranRepository().getSurahAyat(n)).first,
        ),
    ]);
  });

  Future<void> open(WidgetTester tester, String lang, Widget screen) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        locale: Locale(lang),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: screen),
      ),
    );
    await tester.pump(const Duration(milliseconds: 300));
  }

  for (final lang in ['en', 'ar', 'ru', 'ur']) {
    final l = lookupAppLocalizations(Locale(lang));

    testWidgets('screens fit a small phone ($lang)', (tester) async {
      for (final screen in const [
        KnownSurahsScreen(),
        MemorizeScreen(),
        LibraryScreen(),
        RandomTestScreen(),
        StatsSettingsScreen(),
      ]) {
        await open(tester, lang, screen);
        await tester.pumpWidget(const SizedBox());
      }
    });

    testWidgets('random test runs to the result ($lang)', (tester) async {
      await open(tester, lang, const RandomTestScreen());
      for (int i = 0; i < 10; i++) {
        await tester.ensureVisible(find.text(l.showNext));
        await tester.tap(find.text(l.showNext));
        await tester.pump();
        final answer = find.text(i == 0 ? l.iMissedIt : l.iKnewIt);
        await tester.ensureVisible(answer);
        await tester.tap(answer);
        await tester.pump();
      }
      expect(find.text(l.testResult(9, 10)), findsOneWidget);
      await tester.pumpWidget(const SizedBox());
    });
  }

  testWidgets('a one-ayah part finishes its review and is rescheduled', (
    tester,
  ) async {
    // Al-Isra ends with a part holding a single ayah (111). It has nothing to
    // order or link, so it used to stay due forever.
    final surah = QuranRepository().getSurah(17)!;
    final chunk = buildChunks(surah.ayat).last;
    expect(chunk.ayat, hasLength(1));
    await pc.markKnown([knownPart(surah, chunk)]);

    await open(tester, 'en', RecallChallengeScreen(surah: surah, chunk: chunk));
    final l = lookupAppLocalizations(const Locale('en'));
    await tester.tap(find.text(l.checkOrder));
    await tester.pump(const Duration(seconds: 1));
    expect(find.text(l.missingWord), findsOneWidget);

    // Try every option; only the right one ends the game.
    for (final b in find.byType(OutlinedButton).evaluate().toList()) {
      if (find.text(l.recallComplete).evaluate().isNotEmpty) break;
      await tester.ensureVisible(find.byWidget(b.widget));
      await tester.tap(find.byWidget(b.widget), warnIfMissed: false);
      await tester.pump(const Duration(seconds: 2));
    }
    expect(find.text(l.recallComplete), findsOneWidget);
    // Parts marked as known start at 7 days; any finished review moves that.
    expect(pc.loadChunkProgress(17, chunk.index)!.intervalDays, isNot(7));
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('reminder stays off when notifications are refused', (
    tester,
  ) async {
    const channel = MethodChannel('rasykh/reminder');
    final calls = <String>[];
    var allow = false;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (
      call,
    ) async {
      calls.add(call.method);
      return call.method == 'requestPermission' ? allow : null;
    });
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        channel,
        null,
      ),
    );
    final l = lookupAppLocalizations(const Locale('en'));
    final reminder = ReminderService();

    expect(await reminder.setEnabled(true, l), isFalse);
    expect(reminder.enabled, isFalse);

    allow = true;
    expect(await reminder.setEnabled(true, l), isTrue);
    expect(reminder.enabled, isTrue);
    expect(calls.last, 'sync');
    await reminder.setEnabled(false, l);
  });
}
