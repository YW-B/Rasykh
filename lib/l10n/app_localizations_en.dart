// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appNameCaps => 'RASYKH';

  @override
  String get navLibrary => 'Library';

  @override
  String get navMemorize => 'Memorize';

  @override
  String get navVoice => 'Voice';

  @override
  String get navProgress => 'Progress';

  @override
  String dayStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-DAY STREAK',
      one: '1-DAY STREAK',
    );
    return '$_temp0';
  }

  @override
  String get welcomePrefix => 'Welcome back, ';

  @override
  String get welcomeName => 'Hafiz';

  @override
  String get searchHint => 'Search surahs…';

  @override
  String get noSearchResults => 'No surah matches your search.';

  @override
  String get sectionInProgress => 'In progress';

  @override
  String get sectionCompleted => 'Completed';

  @override
  String get sectionNotStarted => 'Not started';

  @override
  String get startMemorizing => 'Start memorizing';

  @override
  String get pickSurahToBegin => 'Pick a surah below to begin';

  @override
  String continuePosition(int ayah, int part) {
    return 'Ayah $ayah • Part $part';
  }

  @override
  String get continueMemorizingCaps => 'CONTINUE MEMORIZING';

  @override
  String ayatCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ayat',
      one: '1 ayah',
    );
    return '$_temp0';
  }

  @override
  String ayatWord(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ayat',
      one: 'ayah',
    );
    return '$_temp0';
  }

  @override
  String daysWord(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Days',
      one: 'Day',
    );
    return '$_temp0';
  }

  @override
  String surahProgressLine(int memorized, int total, int done, int parts) {
    return '$memorized/$total ayat · $done/$parts parts';
  }

  @override
  String get meccan => 'Meccan';

  @override
  String get medinan => 'Medinan';

  @override
  String get mutasawiMethodCaps => 'MUTASAWI METHOD';

  @override
  String get chooseSurahToMemorize => 'Choose a surah to memorize';

  @override
  String get mutasawiExplainer =>
      'Each part is split into 3 equal sections for structured review.';

  @override
  String get linkSection1 => 'Link Section 1';

  @override
  String get linkSections12 => 'Link Sections 1 & 2';

  @override
  String get linkAllSections => 'Link all 3 sections';

  @override
  String get chooseAPartCaps => 'CHOOSE A PART';

  @override
  String partsSummary(int ayat, int parts) {
    return 'Ayat: $ayat · Parts: $parts (up to 10 ayat each)';
  }

  @override
  String partN(int n) {
    return 'Part $n';
  }

  @override
  String sectionN(int n) {
    return 'Section $n';
  }

  @override
  String ayahRange(int start, int end) {
    return 'Ayah $start–$end';
  }

  @override
  String get recallDone => 'Recall ✓';

  @override
  String get splitIntoThree => 'split into 3 sections';

  @override
  String get emptyRange => '(empty)';

  @override
  String get tarmeezTitle => 'Tarmeez (emoji cues)';

  @override
  String tarmeezPartEmojis(int n) {
    return 'Emojis for part $n';
  }

  @override
  String get tarmeezCue => 'Memory cue';

  @override
  String drillTitle(int section, int ayah) {
    return 'Section $section — Ayah $ayah';
  }

  @override
  String get tapHint =>
      'Read the ayah, then tap the button once for each reading';

  @override
  String get linkInstructions =>
      'Recite the completed section(s) together from memory to strengthen the links between ayat.';

  @override
  String get completeAndContinue => 'Complete & continue';

  @override
  String get partComplete => 'Part complete!';

  @override
  String get allSectionsLinked => 'All 3 sections memorized & linked.';

  @override
  String get nextPart => 'Next part';

  @override
  String get repeatMutasawi => 'Memorize again (Mutasawi)';

  @override
  String get backToSurahs => 'Back to surahs';

  @override
  String get startRecallChallenge => 'Start recall challenge';

  @override
  String get listenFullSurah => 'Listen to the full surah';

  @override
  String recallTitle(String surah) {
    return 'Recall – $surah';
  }

  @override
  String get stepOrder => 'Order ayat';

  @override
  String get stepNext => 'Next ayah';

  @override
  String get stepDone => 'Done';

  @override
  String get dragToOrder => 'Drag the ayat into the correct order';

  @override
  String get outOfOrder => 'Some ayat are out of order. Adjust and try again.';

  @override
  String get perfectRecall => 'Perfect recall!';

  @override
  String get checkOrder => 'Check order';

  @override
  String questionOf(int n, int total) {
    return 'Question $n of $total';
  }

  @override
  String get whatComesNext => 'What comes after this ayah?';

  @override
  String get recallComplete => 'Recall complete!';

  @override
  String get bothGamesDone => 'All games finished successfully.';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get yourJourney => 'Your Journey';

  @override
  String get consistencyKey => 'Consistency is the key to Hifz.';

  @override
  String get streakStartToday => 'Start the first day of your Hifz journey.';

  @override
  String get streakKeepGoing => 'Keep up this blessed rhythm.';

  @override
  String get currentStreak => 'Current streak';

  @override
  String get dailyTargetLabel => 'Daily target';

  @override
  String get totalAyatMemorized => 'Total ayat memorized';

  @override
  String get outOfQuranAyat => 'out of 6,236 ayat in the Qur\'an';

  @override
  String get ofQuranCaps => 'OF QUR\'AN';

  @override
  String get needsReview => 'Needs review';

  @override
  String surahPartLine(String surah, int part) {
    return '$surah – Part $part';
  }

  @override
  String get startRecall => 'Start recall';

  @override
  String get perSurahProgressCaps => 'PER-SURAH PROGRESS';

  @override
  String get memorizedLabel => 'Memorized';

  @override
  String get partsCompletedLabel => 'Parts completed';

  @override
  String get emptyProgress =>
      'Start your first memorization from the Library tab';

  @override
  String surahN(int n) {
    return 'Surah $n';
  }

  @override
  String get supportTitle => 'Support Rasykh';

  @override
  String get supportBody =>
      'The app is completely free and ad-free. Any donation helps cover development and running costs, and is an ongoing charity (sadaqah jariyah) supporting Qur\'an learning worldwide.';

  @override
  String get bankTransfer => 'Bank transfer';

  @override
  String get supportRoadmap =>
      'Roadmap: once support reaches a certain level, we\'ll add, God willing, cloud sync across devices, a memorization dashboard, and more features to improve your Hifz and review.';

  @override
  String copied(String label) {
    return 'Copied $label';
  }

  @override
  String get settings => 'Settings';

  @override
  String get language => 'Language';

  @override
  String get deviceLanguage => 'Device language';

  @override
  String get requireRecall => 'Require recall for stats';

  @override
  String get requireRecallDesc =>
      'Only count parts with a completed recall challenge in your progress stats.';

  @override
  String get dailyTargetDesc => 'Number of ayat you aim to memorize each day.';

  @override
  String get maqamat => 'Maqamat';

  @override
  String get voiceQuiz => 'Voice quiz';

  @override
  String get voiceQuizSoon => 'Voice quiz coming soon…';

  @override
  String get privacyBody =>
      'Rasykh keeps your memorization progress on your phone. If you have Android\'s own backup turned on, your phone may also save a copy to your Google account. We never collect or see your data. When you play audio, the recitation is streamed from public Quran audio servers.';

  @override
  String get privacyFullLink =>
      'To read the full privacy policy, open this link:';

  @override
  String get milestoneReached => 'Milestone reached!';

  @override
  String get milestoneShareHint =>
      'Share your progress and encourage others to memorize.';

  @override
  String get shareCard => 'Share';

  @override
  String get shareProgress => 'Share progress';

  @override
  String get cardStreakCaption => 'Days of consistency with the Quran';

  @override
  String get cardAyatCaption => 'Ayat memorized from the Holy Quran';

  @override
  String get cardSurahCaption => 'Surah memorized, alhamdulillah';

  @override
  String get cardFooter => 'Memorizing with Rasykh';

  @override
  String get shareMessage => 'I\'m memorizing the Quran with Rasykh 🌿';

  @override
  String get todayPlan => 'Today\'s plan';

  @override
  String get todayReviews => 'Parts to review';

  @override
  String get todayNewAyat => 'New ayat today';

  @override
  String get todayAllReviewed => 'All done';

  @override
  String get startReview => 'Start review';

  @override
  String get hideModeAuto => 'Auto';

  @override
  String get hideModeFull => 'Full';

  @override
  String get hideModeHints => 'Hints';

  @override
  String get hideModeHidden => 'Hidden';

  @override
  String get hideHint => 'Recite from memory — press and hold the ayah to peek';

  @override
  String get weakJoinsTitle => 'Weak joins';

  @override
  String get weakJoinsDesc =>
      'Joins you missed in the recall game. Read the end of the ayah, recall how the next begins, then tap to check.';

  @override
  String get orderMushaf => 'Mushaf order';

  @override
  String get orderJuzAmma => 'Juz \'Amma first';

  @override
  String get quranTextSize => 'Quran text size';

  @override
  String get nightReading => 'Night reading';

  @override
  String get nightReadingDesc =>
      'Warmer, softer text and a still background for reading at night.';

  @override
  String get backupTitle => 'Backup';

  @override
  String get backupDesc =>
      'Your progress is kept on this phone, not on our servers. Save a backup file so you can always restore it on a new phone.';

  @override
  String get exportBackup => 'Save backup';

  @override
  String get importBackup => 'Restore backup';

  @override
  String get restoreConfirmTitle => 'Restore this backup?';

  @override
  String get restoreConfirmBody =>
      'Your current progress on this phone will be replaced by the backup.';

  @override
  String get restoreAction => 'Restore';

  @override
  String get backupRestored => 'Backup restored';

  @override
  String get backupInvalid => 'This file isn\'t a Rasykh backup.';

  @override
  String get audioUnavailable =>
      'Audio isn\'t available right now. Check your internet connection — memorizing still works offline.';

  @override
  String get knownOpen => 'I already know some surahs';

  @override
  String get knownDesc =>
      'Tick the surahs you have already memorized. They skip the drill and go straight into your review, spread over the coming days.';

  @override
  String get knownAdd => 'Add to review';

  @override
  String get knownPart => 'I already know this part';

  @override
  String get knownAdded => 'Added to your review';

  @override
  String get undo => 'Undo';

  @override
  String get juzAmma => 'Juz \'Amma';

  @override
  String get randomTest => 'Random test';

  @override
  String get randomTestDesc =>
      'Recite the ayah that comes next from memory, then check yourself.';

  @override
  String get showNext => 'Show the next ayah';

  @override
  String get iKnewIt => 'I knew it';

  @override
  String get iMissedIt => 'I missed it';

  @override
  String testResult(int correct, int total) {
    return '$correct of $total correct';
  }

  @override
  String get testAgain => 'Test again';

  @override
  String get repeatAyah => 'Repeat this ayah';

  @override
  String get stopRepeat => 'Stop repeating';

  @override
  String get stepWord => 'Missing word';

  @override
  String get missingWord => 'Which word is missing?';

  @override
  String get reminderTitle => 'Daily reminder';

  @override
  String get reminderDesc => 'A quiet notification at the time you choose.';

  @override
  String get reminderBody =>
      'A few minutes with the Quran keep your memorization strong.';

  @override
  String get reminderDenied =>
      'Notifications are off for Rasykh. You can allow them in your phone\'s settings.';

  @override
  String get backupSaved => 'Backup saved';

  @override
  String get backupSaveFailed =>
      'The backup could not be saved. Please try another folder.';
}
