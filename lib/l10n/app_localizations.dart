import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fa.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_id.dart';
import 'app_localizations_ms.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_sw.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_ur.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('bn'),
    Locale('en'),
    Locale('es'),
    Locale('fa'),
    Locale('fr'),
    Locale('id'),
    Locale('ms'),
    Locale('ru'),
    Locale('sw'),
    Locale('tr'),
    Locale('ur'),
  ];

  /// No description provided for @appNameCaps.
  ///
  /// In en, this message translates to:
  /// **'RASYKH'**
  String get appNameCaps;

  /// No description provided for @navLibrary.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get navLibrary;

  /// No description provided for @navMemorize.
  ///
  /// In en, this message translates to:
  /// **'Memorize'**
  String get navMemorize;

  /// No description provided for @navVoice.
  ///
  /// In en, this message translates to:
  /// **'Voice'**
  String get navVoice;

  /// No description provided for @navProgress.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get navProgress;

  /// No description provided for @dayStreak.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1-DAY STREAK} other{{count}-DAY STREAK}}'**
  String dayStreak(int count);

  /// No description provided for @welcomePrefix.
  ///
  /// In en, this message translates to:
  /// **'Welcome back, '**
  String get welcomePrefix;

  /// No description provided for @welcomeName.
  ///
  /// In en, this message translates to:
  /// **'Hafiz'**
  String get welcomeName;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search surahs…'**
  String get searchHint;

  /// No description provided for @noSearchResults.
  ///
  /// In en, this message translates to:
  /// **'No surah matches your search.'**
  String get noSearchResults;

  /// No description provided for @sectionInProgress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get sectionInProgress;

  /// No description provided for @sectionCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get sectionCompleted;

  /// No description provided for @sectionNotStarted.
  ///
  /// In en, this message translates to:
  /// **'Not started'**
  String get sectionNotStarted;

  /// No description provided for @startMemorizing.
  ///
  /// In en, this message translates to:
  /// **'Start memorizing'**
  String get startMemorizing;

  /// No description provided for @pickSurahToBegin.
  ///
  /// In en, this message translates to:
  /// **'Pick a surah below to begin'**
  String get pickSurahToBegin;

  /// No description provided for @continuePosition.
  ///
  /// In en, this message translates to:
  /// **'Ayah {ayah} • Part {part}'**
  String continuePosition(int ayah, int part);

  /// No description provided for @continueMemorizingCaps.
  ///
  /// In en, this message translates to:
  /// **'CONTINUE MEMORIZING'**
  String get continueMemorizingCaps;

  /// No description provided for @ayatCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 ayah} other{{count} ayat}}'**
  String ayatCount(int count);

  /// No description provided for @ayatWord.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{ayah} other{ayat}}'**
  String ayatWord(int count);

  /// No description provided for @daysWord.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Day} other{Days}}'**
  String daysWord(int count);

  /// No description provided for @surahProgressLine.
  ///
  /// In en, this message translates to:
  /// **'{memorized}/{total} ayat · {done}/{parts} parts'**
  String surahProgressLine(int memorized, int total, int done, int parts);

  /// No description provided for @meccan.
  ///
  /// In en, this message translates to:
  /// **'Meccan'**
  String get meccan;

  /// No description provided for @medinan.
  ///
  /// In en, this message translates to:
  /// **'Medinan'**
  String get medinan;

  /// No description provided for @mutasawiMethodCaps.
  ///
  /// In en, this message translates to:
  /// **'MUTASAWI METHOD'**
  String get mutasawiMethodCaps;

  /// No description provided for @chooseSurahToMemorize.
  ///
  /// In en, this message translates to:
  /// **'Choose a surah to memorize'**
  String get chooseSurahToMemorize;

  /// No description provided for @mutasawiExplainer.
  ///
  /// In en, this message translates to:
  /// **'Each part is split into 3 equal sections for structured review.'**
  String get mutasawiExplainer;

  /// No description provided for @linkSection1.
  ///
  /// In en, this message translates to:
  /// **'Link Section 1'**
  String get linkSection1;

  /// No description provided for @linkSections12.
  ///
  /// In en, this message translates to:
  /// **'Link Sections 1 & 2'**
  String get linkSections12;

  /// No description provided for @linkAllSections.
  ///
  /// In en, this message translates to:
  /// **'Link all 3 sections'**
  String get linkAllSections;

  /// No description provided for @chooseAPartCaps.
  ///
  /// In en, this message translates to:
  /// **'CHOOSE A PART'**
  String get chooseAPartCaps;

  /// No description provided for @partsSummary.
  ///
  /// In en, this message translates to:
  /// **'Ayat: {ayat} · Parts: {parts} (up to 10 ayat each)'**
  String partsSummary(int ayat, int parts);

  /// No description provided for @partN.
  ///
  /// In en, this message translates to:
  /// **'Part {n}'**
  String partN(int n);

  /// No description provided for @sectionN.
  ///
  /// In en, this message translates to:
  /// **'Section {n}'**
  String sectionN(int n);

  /// No description provided for @ayahRange.
  ///
  /// In en, this message translates to:
  /// **'Ayah {start}–{end}'**
  String ayahRange(int start, int end);

  /// No description provided for @recallDone.
  ///
  /// In en, this message translates to:
  /// **'Recall ✓'**
  String get recallDone;

  /// No description provided for @splitIntoThree.
  ///
  /// In en, this message translates to:
  /// **'split into 3 sections'**
  String get splitIntoThree;

  /// No description provided for @emptyRange.
  ///
  /// In en, this message translates to:
  /// **'(empty)'**
  String get emptyRange;

  /// No description provided for @tarmeezTitle.
  ///
  /// In en, this message translates to:
  /// **'Tarmeez (emoji cues)'**
  String get tarmeezTitle;

  /// No description provided for @tarmeezPartEmojis.
  ///
  /// In en, this message translates to:
  /// **'Emojis for part {n}'**
  String tarmeezPartEmojis(int n);

  /// No description provided for @tarmeezCue.
  ///
  /// In en, this message translates to:
  /// **'Memory cue'**
  String get tarmeezCue;

  /// No description provided for @drillTitle.
  ///
  /// In en, this message translates to:
  /// **'Section {section} — Ayah {ayah}'**
  String drillTitle(int section, int ayah);

  /// No description provided for @tapHint.
  ///
  /// In en, this message translates to:
  /// **'Read the ayah, then tap the button once for each reading'**
  String get tapHint;

  /// No description provided for @linkInstructions.
  ///
  /// In en, this message translates to:
  /// **'Recite the completed section(s) together from memory to strengthen the links between ayat.'**
  String get linkInstructions;

  /// No description provided for @completeAndContinue.
  ///
  /// In en, this message translates to:
  /// **'Complete & continue'**
  String get completeAndContinue;

  /// No description provided for @partComplete.
  ///
  /// In en, this message translates to:
  /// **'Part complete!'**
  String get partComplete;

  /// No description provided for @allSectionsLinked.
  ///
  /// In en, this message translates to:
  /// **'All 3 sections memorized & linked.'**
  String get allSectionsLinked;

  /// No description provided for @nextPart.
  ///
  /// In en, this message translates to:
  /// **'Next part'**
  String get nextPart;

  /// No description provided for @repeatMutasawi.
  ///
  /// In en, this message translates to:
  /// **'Memorize again (Mutasawi)'**
  String get repeatMutasawi;

  /// No description provided for @backToSurahs.
  ///
  /// In en, this message translates to:
  /// **'Back to surahs'**
  String get backToSurahs;

  /// No description provided for @startRecallChallenge.
  ///
  /// In en, this message translates to:
  /// **'Start recall challenge'**
  String get startRecallChallenge;

  /// No description provided for @listenFullSurah.
  ///
  /// In en, this message translates to:
  /// **'Listen to the full surah'**
  String get listenFullSurah;

  /// No description provided for @recallTitle.
  ///
  /// In en, this message translates to:
  /// **'Recall – {surah}'**
  String recallTitle(String surah);

  /// No description provided for @stepOrder.
  ///
  /// In en, this message translates to:
  /// **'Order ayat'**
  String get stepOrder;

  /// No description provided for @stepNext.
  ///
  /// In en, this message translates to:
  /// **'Next ayah'**
  String get stepNext;

  /// No description provided for @stepDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get stepDone;

  /// No description provided for @dragToOrder.
  ///
  /// In en, this message translates to:
  /// **'Drag the ayat into the correct order'**
  String get dragToOrder;

  /// No description provided for @outOfOrder.
  ///
  /// In en, this message translates to:
  /// **'Some ayat are out of order. Adjust and try again.'**
  String get outOfOrder;

  /// No description provided for @perfectRecall.
  ///
  /// In en, this message translates to:
  /// **'Perfect recall!'**
  String get perfectRecall;

  /// No description provided for @checkOrder.
  ///
  /// In en, this message translates to:
  /// **'Check order'**
  String get checkOrder;

  /// No description provided for @questionOf.
  ///
  /// In en, this message translates to:
  /// **'Question {n} of {total}'**
  String questionOf(int n, int total);

  /// No description provided for @whatComesNext.
  ///
  /// In en, this message translates to:
  /// **'What comes after this ayah?'**
  String get whatComesNext;

  /// No description provided for @recallComplete.
  ///
  /// In en, this message translates to:
  /// **'Recall complete!'**
  String get recallComplete;

  /// No description provided for @bothGamesDone.
  ///
  /// In en, this message translates to:
  /// **'All games finished successfully.'**
  String get bothGamesDone;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @yourJourney.
  ///
  /// In en, this message translates to:
  /// **'Your Journey'**
  String get yourJourney;

  /// No description provided for @consistencyKey.
  ///
  /// In en, this message translates to:
  /// **'Consistency is the key to Hifz.'**
  String get consistencyKey;

  /// No description provided for @streakStartToday.
  ///
  /// In en, this message translates to:
  /// **'Start the first day of your Hifz journey.'**
  String get streakStartToday;

  /// No description provided for @streakKeepGoing.
  ///
  /// In en, this message translates to:
  /// **'Keep up this blessed rhythm.'**
  String get streakKeepGoing;

  /// No description provided for @currentStreak.
  ///
  /// In en, this message translates to:
  /// **'Current streak'**
  String get currentStreak;

  /// No description provided for @dailyTargetLabel.
  ///
  /// In en, this message translates to:
  /// **'Daily target'**
  String get dailyTargetLabel;

  /// No description provided for @totalAyatMemorized.
  ///
  /// In en, this message translates to:
  /// **'Total ayat memorized'**
  String get totalAyatMemorized;

  /// No description provided for @outOfQuranAyat.
  ///
  /// In en, this message translates to:
  /// **'out of 6,236 ayat in the Qur\'an'**
  String get outOfQuranAyat;

  /// No description provided for @ofQuranCaps.
  ///
  /// In en, this message translates to:
  /// **'OF QUR\'AN'**
  String get ofQuranCaps;

  /// No description provided for @needsReview.
  ///
  /// In en, this message translates to:
  /// **'Needs review'**
  String get needsReview;

  /// No description provided for @surahPartLine.
  ///
  /// In en, this message translates to:
  /// **'{surah} – Part {part}'**
  String surahPartLine(String surah, int part);

  /// No description provided for @startRecall.
  ///
  /// In en, this message translates to:
  /// **'Start recall'**
  String get startRecall;

  /// No description provided for @perSurahProgressCaps.
  ///
  /// In en, this message translates to:
  /// **'PER-SURAH PROGRESS'**
  String get perSurahProgressCaps;

  /// No description provided for @memorizedLabel.
  ///
  /// In en, this message translates to:
  /// **'Memorized'**
  String get memorizedLabel;

  /// No description provided for @partsCompletedLabel.
  ///
  /// In en, this message translates to:
  /// **'Parts completed'**
  String get partsCompletedLabel;

  /// No description provided for @emptyProgress.
  ///
  /// In en, this message translates to:
  /// **'Start your first memorization from the Library tab'**
  String get emptyProgress;

  /// No description provided for @surahN.
  ///
  /// In en, this message translates to:
  /// **'Surah {n}'**
  String surahN(int n);

  /// No description provided for @supportTitle.
  ///
  /// In en, this message translates to:
  /// **'Support Rasykh'**
  String get supportTitle;

  /// No description provided for @supportBody.
  ///
  /// In en, this message translates to:
  /// **'The app is completely free and ad-free. Any donation helps cover development and running costs, and is an ongoing charity (sadaqah jariyah) supporting Qur\'an learning worldwide.'**
  String get supportBody;

  /// No description provided for @bankTransfer.
  ///
  /// In en, this message translates to:
  /// **'Bank transfer'**
  String get bankTransfer;

  /// No description provided for @supportRoadmap.
  ///
  /// In en, this message translates to:
  /// **'Roadmap: once support reaches a certain level, we\'ll add, God willing, cloud sync across devices, a memorization dashboard, and more features to improve your Hifz and review.'**
  String get supportRoadmap;

  /// No description provided for @copied.
  ///
  /// In en, this message translates to:
  /// **'Copied {label}'**
  String copied(String label);

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @deviceLanguage.
  ///
  /// In en, this message translates to:
  /// **'Device language'**
  String get deviceLanguage;

  /// No description provided for @requireRecall.
  ///
  /// In en, this message translates to:
  /// **'Require recall for stats'**
  String get requireRecall;

  /// No description provided for @requireRecallDesc.
  ///
  /// In en, this message translates to:
  /// **'Only count parts with a completed recall challenge in your progress stats.'**
  String get requireRecallDesc;

  /// No description provided for @dailyTargetDesc.
  ///
  /// In en, this message translates to:
  /// **'Number of ayat you aim to memorize each day.'**
  String get dailyTargetDesc;

  /// No description provided for @maqamat.
  ///
  /// In en, this message translates to:
  /// **'Maqamat'**
  String get maqamat;

  /// No description provided for @voiceQuiz.
  ///
  /// In en, this message translates to:
  /// **'Voice quiz'**
  String get voiceQuiz;

  /// No description provided for @voiceQuizSoon.
  ///
  /// In en, this message translates to:
  /// **'Voice quiz coming soon…'**
  String get voiceQuizSoon;

  /// No description provided for @privacyBody.
  ///
  /// In en, this message translates to:
  /// **'Rasykh keeps your memorization progress on your phone. If you have Android\'s own backup turned on, your phone may also save a copy to your Google account. We never collect or see your data. When you play audio, the recitation is streamed from public Quran audio servers.'**
  String get privacyBody;

  /// No description provided for @privacyFullLink.
  ///
  /// In en, this message translates to:
  /// **'To read the full privacy policy, open this link:'**
  String get privacyFullLink;

  /// No description provided for @milestoneReached.
  ///
  /// In en, this message translates to:
  /// **'Milestone reached!'**
  String get milestoneReached;

  /// No description provided for @milestoneShareHint.
  ///
  /// In en, this message translates to:
  /// **'Share your progress and encourage others to memorize.'**
  String get milestoneShareHint;

  /// No description provided for @shareCard.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get shareCard;

  /// No description provided for @shareProgress.
  ///
  /// In en, this message translates to:
  /// **'Share progress'**
  String get shareProgress;

  /// No description provided for @cardStreakCaption.
  ///
  /// In en, this message translates to:
  /// **'Days of consistency with the Quran'**
  String get cardStreakCaption;

  /// No description provided for @cardAyatCaption.
  ///
  /// In en, this message translates to:
  /// **'Ayat memorized from the Holy Quran'**
  String get cardAyatCaption;

  /// No description provided for @cardSurahCaption.
  ///
  /// In en, this message translates to:
  /// **'Surah memorized, alhamdulillah'**
  String get cardSurahCaption;

  /// No description provided for @cardFooter.
  ///
  /// In en, this message translates to:
  /// **'Memorizing with Rasykh'**
  String get cardFooter;

  /// No description provided for @shareMessage.
  ///
  /// In en, this message translates to:
  /// **'I\'m memorizing the Quran with Rasykh 🌿'**
  String get shareMessage;

  /// No description provided for @todayPlan.
  ///
  /// In en, this message translates to:
  /// **'Today\'s plan'**
  String get todayPlan;

  /// No description provided for @todayReviews.
  ///
  /// In en, this message translates to:
  /// **'Parts to review'**
  String get todayReviews;

  /// No description provided for @todayNewAyat.
  ///
  /// In en, this message translates to:
  /// **'New ayat today'**
  String get todayNewAyat;

  /// No description provided for @todayAllReviewed.
  ///
  /// In en, this message translates to:
  /// **'All done'**
  String get todayAllReviewed;

  /// No description provided for @startReview.
  ///
  /// In en, this message translates to:
  /// **'Start review'**
  String get startReview;

  /// No description provided for @hideModeAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get hideModeAuto;

  /// No description provided for @hideModeFull.
  ///
  /// In en, this message translates to:
  /// **'Full'**
  String get hideModeFull;

  /// No description provided for @hideModeHints.
  ///
  /// In en, this message translates to:
  /// **'Hints'**
  String get hideModeHints;

  /// No description provided for @hideModeHidden.
  ///
  /// In en, this message translates to:
  /// **'Hidden'**
  String get hideModeHidden;

  /// No description provided for @hideHint.
  ///
  /// In en, this message translates to:
  /// **'Recite from memory — press and hold the ayah to peek'**
  String get hideHint;

  /// No description provided for @weakJoinsTitle.
  ///
  /// In en, this message translates to:
  /// **'Weak joins'**
  String get weakJoinsTitle;

  /// No description provided for @weakJoinsDesc.
  ///
  /// In en, this message translates to:
  /// **'Joins you missed in the recall game. Read the end of the ayah, recall how the next begins, then tap to check.'**
  String get weakJoinsDesc;

  /// No description provided for @orderMushaf.
  ///
  /// In en, this message translates to:
  /// **'Mushaf order'**
  String get orderMushaf;

  /// No description provided for @orderJuzAmma.
  ///
  /// In en, this message translates to:
  /// **'Juz \'Amma first'**
  String get orderJuzAmma;

  /// No description provided for @quranTextSize.
  ///
  /// In en, this message translates to:
  /// **'Quran text size'**
  String get quranTextSize;

  /// No description provided for @nightReading.
  ///
  /// In en, this message translates to:
  /// **'Night reading'**
  String get nightReading;

  /// No description provided for @nightReadingDesc.
  ///
  /// In en, this message translates to:
  /// **'Warmer, softer text and a still background for reading at night.'**
  String get nightReadingDesc;

  /// No description provided for @backupTitle.
  ///
  /// In en, this message translates to:
  /// **'Backup'**
  String get backupTitle;

  /// No description provided for @backupDesc.
  ///
  /// In en, this message translates to:
  /// **'Your progress is kept on this phone, not on our servers. Save a backup file so you can always restore it on a new phone.'**
  String get backupDesc;

  /// No description provided for @exportBackup.
  ///
  /// In en, this message translates to:
  /// **'Save backup'**
  String get exportBackup;

  /// No description provided for @importBackup.
  ///
  /// In en, this message translates to:
  /// **'Restore backup'**
  String get importBackup;

  /// No description provided for @restoreConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore this backup?'**
  String get restoreConfirmTitle;

  /// No description provided for @restoreConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Your current progress on this phone will be replaced by the backup.'**
  String get restoreConfirmBody;

  /// No description provided for @restoreAction.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get restoreAction;

  /// No description provided for @backupRestored.
  ///
  /// In en, this message translates to:
  /// **'Backup restored'**
  String get backupRestored;

  /// No description provided for @backupInvalid.
  ///
  /// In en, this message translates to:
  /// **'This file isn\'t a Rasykh backup.'**
  String get backupInvalid;

  /// No description provided for @audioUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Audio isn\'t available right now. Check your internet connection — memorizing still works offline.'**
  String get audioUnavailable;

  /// No description provided for @knownOpen.
  ///
  /// In en, this message translates to:
  /// **'I already know some surahs'**
  String get knownOpen;

  /// No description provided for @knownDesc.
  ///
  /// In en, this message translates to:
  /// **'Tick the surahs you have already memorized. They skip the drill and go straight into your review, spread over the coming days.'**
  String get knownDesc;

  /// No description provided for @knownAdd.
  ///
  /// In en, this message translates to:
  /// **'Add to review'**
  String get knownAdd;

  /// No description provided for @knownPart.
  ///
  /// In en, this message translates to:
  /// **'I already know this part'**
  String get knownPart;

  /// No description provided for @knownAdded.
  ///
  /// In en, this message translates to:
  /// **'Added to your review'**
  String get knownAdded;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @juzAmma.
  ///
  /// In en, this message translates to:
  /// **'Juz \'Amma'**
  String get juzAmma;

  /// No description provided for @randomTest.
  ///
  /// In en, this message translates to:
  /// **'Random test'**
  String get randomTest;

  /// No description provided for @randomTestDesc.
  ///
  /// In en, this message translates to:
  /// **'Recite the ayah that comes next from memory, then check yourself.'**
  String get randomTestDesc;

  /// No description provided for @showNext.
  ///
  /// In en, this message translates to:
  /// **'Show the next ayah'**
  String get showNext;

  /// No description provided for @iKnewIt.
  ///
  /// In en, this message translates to:
  /// **'I knew it'**
  String get iKnewIt;

  /// No description provided for @iMissedIt.
  ///
  /// In en, this message translates to:
  /// **'I missed it'**
  String get iMissedIt;

  /// No description provided for @testResult.
  ///
  /// In en, this message translates to:
  /// **'{correct} of {total} correct'**
  String testResult(int correct, int total);

  /// No description provided for @testAgain.
  ///
  /// In en, this message translates to:
  /// **'Test again'**
  String get testAgain;

  /// No description provided for @repeatAyah.
  ///
  /// In en, this message translates to:
  /// **'Repeat this ayah'**
  String get repeatAyah;

  /// No description provided for @stopRepeat.
  ///
  /// In en, this message translates to:
  /// **'Stop repeating'**
  String get stopRepeat;

  /// No description provided for @stepWord.
  ///
  /// In en, this message translates to:
  /// **'Missing word'**
  String get stepWord;

  /// No description provided for @missingWord.
  ///
  /// In en, this message translates to:
  /// **'Which word is missing?'**
  String get missingWord;

  /// No description provided for @reminderTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily reminder'**
  String get reminderTitle;

  /// No description provided for @reminderDesc.
  ///
  /// In en, this message translates to:
  /// **'A quiet notification at the time you choose.'**
  String get reminderDesc;

  /// No description provided for @reminderBody.
  ///
  /// In en, this message translates to:
  /// **'A few minutes with the Quran keep your memorization strong.'**
  String get reminderBody;

  /// No description provided for @reminderDenied.
  ///
  /// In en, this message translates to:
  /// **'Notifications are off for Rasykh. You can allow them in your phone\'s settings.'**
  String get reminderDenied;

  /// No description provided for @backupSaved.
  ///
  /// In en, this message translates to:
  /// **'Backup saved'**
  String get backupSaved;

  /// No description provided for @backupSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'The backup could not be saved. Please try another folder.'**
  String get backupSaveFailed;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'bn',
    'en',
    'es',
    'fa',
    'fr',
    'id',
    'ms',
    'ru',
    'sw',
    'tr',
    'ur',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'bn':
      return AppLocalizationsBn();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fa':
      return AppLocalizationsFa();
    case 'fr':
      return AppLocalizationsFr();
    case 'id':
      return AppLocalizationsId();
    case 'ms':
      return AppLocalizationsMs();
    case 'ru':
      return AppLocalizationsRu();
    case 'sw':
      return AppLocalizationsSw();
    case 'tr':
      return AppLocalizationsTr();
    case 'ur':
      return AppLocalizationsUr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
