// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swahili (`sw`).
class AppLocalizationsSw extends AppLocalizations {
  AppLocalizationsSw([String locale = 'sw']) : super(locale);

  @override
  String get appNameCaps => 'RASYKH';

  @override
  String get navLibrary => 'Maktaba';

  @override
  String get navMemorize => 'Kuhifadhi';

  @override
  String get navVoice => 'Sauti';

  @override
  String get navProgress => 'Maendeleo';

  @override
  String dayStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'SIKU $count MFULULIZO',
    );
    return '$_temp0';
  }

  @override
  String get welcomePrefix => 'Karibu tena, ';

  @override
  String get welcomeName => 'Hafidh';

  @override
  String get searchHint => 'Tafuta sura…';

  @override
  String get noSearchResults => 'Hakuna sura inayolingana na utafutaji wako.';

  @override
  String get sectionInProgress => 'Inaendelea';

  @override
  String get sectionCompleted => 'Imekamilika';

  @override
  String get sectionNotStarted => 'Haijaanza';

  @override
  String get startMemorizing => 'Anza kuhifadhi';

  @override
  String get pickSurahToBegin => 'Chagua sura hapa chini ili kuanza';

  @override
  String continuePosition(int ayah, int part) {
    return 'Aya $ayah • Sehemu $part';
  }

  @override
  String get continueMemorizingCaps => 'ENDELEA KUHIFADHI';

  @override
  String ayatCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'aya $count',
      one: 'aya 1',
    );
    return '$_temp0';
  }

  @override
  String ayatWord(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'aya',
    );
    return '$_temp0';
  }

  @override
  String daysWord(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'siku',
    );
    return '$_temp0';
  }

  @override
  String surahProgressLine(int memorized, int total, int done, int parts) {
    return 'aya $memorized/$total · sehemu $done/$parts';
  }

  @override
  String get meccan => 'ya Makka';

  @override
  String get medinan => 'ya Madina';

  @override
  String get mutasawiMethodCaps => 'MBINU YA MUTASAWI';

  @override
  String get chooseSurahToMemorize => 'Chagua sura ya kuhifadhi';

  @override
  String get mutasawiExplainer =>
      'Kila sehemu imegawanywa katika vipande 3 sawa kwa marudio yaliyopangwa.';

  @override
  String get linkSection1 => 'Unganisha kipande 1';

  @override
  String get linkSections12 => 'Unganisha vipande 1 na 2';

  @override
  String get linkAllSections => 'Unganisha vipande vyote 3';

  @override
  String get chooseAPartCaps => 'CHAGUA SEHEMU';

  @override
  String partsSummary(int ayat, int parts) {
    return 'Aya: $ayat · Sehemu: $parts (hadi aya 10 kila moja)';
  }

  @override
  String partN(int n) {
    return 'Sehemu $n';
  }

  @override
  String sectionN(int n) {
    return 'Kipande $n';
  }

  @override
  String ayahRange(int start, int end) {
    return 'Aya $start–$end';
  }

  @override
  String get recallDone => 'Kukumbuka ✓';

  @override
  String get splitIntoThree => 'zimegawanywa katika vipande 3';

  @override
  String get emptyRange => '(tupu)';

  @override
  String get tarmeezTitle => 'Tarmeez (vidokezo vya emoji)';

  @override
  String tarmeezPartEmojis(int n) {
    return 'Emoji za sehemu $n';
  }

  @override
  String get tarmeezCue => 'Kidokezo';

  @override
  String drillTitle(int section, int ayah) {
    return 'Kipande $section — Aya $ayah';
  }

  @override
  String get tapHint =>
      'Soma aya, kisha bonyeza kitufe mara moja kwa kila usomaji';

  @override
  String get linkInstructions =>
      'Soma kwa moyo vipande vilivyokamilika pamoja ili kuimarisha muunganiko kati ya aya.';

  @override
  String get completeAndContinue => 'Kamilisha na endelea';

  @override
  String get partComplete => 'Sehemu imekamilika!';

  @override
  String get allSectionsLinked =>
      'Vipande vyote 3 vimehifadhiwa na kuunganishwa.';

  @override
  String get nextPart => 'Sehemu inayofuata';

  @override
  String get repeatMutasawi => 'Hifadhi tena (Mutasawi)';

  @override
  String get backToSurahs => 'Rudi kwenye sura';

  @override
  String get startRecallChallenge => 'Anza changamoto ya kukumbuka';

  @override
  String get listenFullSurah => 'Sikiliza sura nzima';

  @override
  String recallTitle(String surah) {
    return 'Kukumbuka – $surah';
  }

  @override
  String get stepOrder => 'Panga';

  @override
  String get stepNext => 'Aya inayofuata';

  @override
  String get stepDone => 'Imekwisha';

  @override
  String get dragToOrder => 'Buruta aya kwenye mpangilio sahihi';

  @override
  String get outOfOrder =>
      'Baadhi ya aya hazipo kwenye mpangilio. Rekebisha ujaribu tena.';

  @override
  String get perfectRecall => 'Umekumbuka kikamilifu!';

  @override
  String get checkOrder => 'Kagua mpangilio';

  @override
  String questionOf(int n, int total) {
    return 'Swali $n kati ya $total';
  }

  @override
  String get whatComesNext => 'Ni aya gani inayofuata hii?';

  @override
  String get recallComplete => 'Kukumbuka kumekamilika!';

  @override
  String get bothGamesDone => 'Michezo yote imekamilika kwa mafanikio.';

  @override
  String get privacyPolicy => 'Sera ya Faragha';

  @override
  String get yourJourney => 'Safari yako';

  @override
  String get consistencyKey => 'Uthabiti ndio ufunguo wa kuhifadhi.';

  @override
  String get streakStartToday =>
      'Anza siku ya kwanza ya safari yako ya kuhifadhi.';

  @override
  String get streakKeepGoing => 'Endelea na mwendo huu uliobarikiwa.';

  @override
  String get currentStreak => 'Mfululizo wa sasa';

  @override
  String get dailyTargetLabel => 'Lengo la kila siku';

  @override
  String get totalAyatMemorized => 'Jumla ya aya zilizohifadhiwa';

  @override
  String get outOfQuranAyat => 'kati ya aya 6,236 za Qur\'an';

  @override
  String get ofQuranCaps => 'YA QUR\'AN';

  @override
  String get needsReview => 'Inahitaji marudio';

  @override
  String surahPartLine(String surah, int part) {
    return '$surah – Sehemu $part';
  }

  @override
  String get startRecall => 'Anza kukumbuka';

  @override
  String get perSurahProgressCaps => 'MAENDELEO KWA KILA SURA';

  @override
  String get memorizedLabel => 'Imehifadhiwa';

  @override
  String get partsCompletedLabel => 'Sehemu zilizokamilika';

  @override
  String get emptyProgress =>
      'Anza kuhifadhi kwa mara ya kwanza kutoka kichupo cha Maktaba';

  @override
  String surahN(int n) {
    return 'Sura $n';
  }

  @override
  String get supportTitle => 'Saidia Rasykh';

  @override
  String get supportBody =>
      'Programu hii ni bure kabisa na haina matangazo. Mchango wowote utasaidia gharama za uundaji na huduma, na ni sadaka inayoendelea kwa ajili ya kufundisha Qur\'an duniani kote.';

  @override
  String get bankTransfer => 'Uhamisho wa benki';

  @override
  String get supportRoadmap =>
      'Mpango ujao: msaada ukifikia kiwango fulani, Mungu akipenda tutaongeza usawazishaji wa wingu kati ya vifaa, dashibodi ya kuhifadhi na vipengele vingine vya kuboresha kuhifadhi na marudio yako.';

  @override
  String copied(String label) {
    return '$label imenakiliwa';
  }

  @override
  String get settings => 'Mipangilio';

  @override
  String get language => 'Lugha';

  @override
  String get deviceLanguage => 'Lugha ya kifaa';

  @override
  String get requireRecall => 'Hitaji kukumbuka kwa takwimu';

  @override
  String get requireRecallDesc =>
      'Hesabu kwenye takwimu sehemu zilizokamilisha changamoto ya kukumbuka pekee.';

  @override
  String get dailyTargetDesc => 'Idadi ya aya unazolenga kuhifadhi kila siku.';

  @override
  String get maqamat => 'Maqamat';

  @override
  String get voiceQuiz => 'Jaribio la sauti';

  @override
  String get voiceQuizSoon => 'Jaribio la sauti linakuja hivi karibuni…';

  @override
  String get privacyBody =>
      'Rasykh huhifadhi maendeleo yako kwenye simu yako. Ikiwa nakala rudufu ya Android imewashwa, simu yako inaweza pia kuhifadhi nakala kwenye akaunti yako ya Google. Hatukusanyi wala kuona data yako kamwe. Unapocheza sauti, usomaji hutoka kwenye seva za umma za sauti za Qur\'ani.';

  @override
  String get privacyFullLink =>
      'Kusoma sera kamili ya faragha, fungua kiungo hiki:';

  @override
  String get milestoneReached => 'Hatua mpya!';

  @override
  String get milestoneShareHint =>
      'Shiriki maendeleo yako na uwahamasishe wengine kuhifadhi.';

  @override
  String get shareCard => 'Shiriki';

  @override
  String get shareProgress => 'Shiriki maendeleo';

  @override
  String get cardStreakCaption => 'Siku za kudumu na Qur\'ani';

  @override
  String get cardAyatCaption => 'Aya za Qur\'ani Tukufu ulizohifadhi';

  @override
  String get cardSurahCaption => 'Sura imehifadhiwa, alhamdulillah';

  @override
  String get cardFooter => 'Nahifadhi na Rasykh';

  @override
  String get shareMessage => 'Ninahifadhi Qur\'ani na Rasykh 🌿';

  @override
  String get todayPlan => 'Mpango wa leo';

  @override
  String get todayReviews => 'Sehemu za kurudia';

  @override
  String get todayNewAyat => 'Aya mpya leo';

  @override
  String get todayAllReviewed => 'Imekamilika';

  @override
  String get startReview => 'Anza kurudia';

  @override
  String get hideModeAuto => 'Otomatiki';

  @override
  String get hideModeFull => 'Kamili';

  @override
  String get hideModeHints => 'Vidokezo';

  @override
  String get hideModeHidden => 'Imefichwa';

  @override
  String get hideHint => 'Soma kwa moyo — bonyeza na ushikilie aya ili kuona';

  @override
  String get weakJoinsTitle => 'Viungo dhaifu';

  @override
  String get weakJoinsDesc =>
      'Viungo ulivyokosea katika mchezo wa kukumbuka. Soma mwisho wa aya, kumbuka mwanzo wa inayofuata, kisha gusa ili kuhakiki.';

  @override
  String get orderMushaf => 'Mpangilio wa msahafu';

  @override
  String get orderJuzAmma => 'Juzuu \'Amma kwanza';

  @override
  String get quranTextSize => 'Ukubwa wa maandishi ya Qur\'ani';

  @override
  String get nightReading => 'Kusoma usiku';

  @override
  String get nightReadingDesc =>
      'Maandishi laini zaidi na mandharinyuma tulivu kwa kusoma usiku.';

  @override
  String get backupTitle => 'Nakala rudufu';

  @override
  String get backupDesc =>
      'Maendeleo yako yako kwenye simu hii, si kwenye seva zetu. Hifadhi faili ya nakala ili uweze kuyarejesha kwenye simu mpya.';

  @override
  String get exportBackup => 'Hifadhi nakala';

  @override
  String get importBackup => 'Rejesha nakala';

  @override
  String get restoreConfirmTitle => 'Rejesha nakala hii?';

  @override
  String get restoreConfirmBody =>
      'Maendeleo yako ya sasa kwenye simu hii yatabadilishwa.';

  @override
  String get restoreAction => 'Rejesha';

  @override
  String get backupRestored => 'Nakala imerejeshwa';

  @override
  String get backupInvalid => 'Faili hii si nakala ya Rasykh.';

  @override
  String get audioUnavailable =>
      'Sauti haipatikani sasa. Angalia muunganisho wa intaneti — kuhifadhi kunafanya kazi bila intaneti.';

  @override
  String get knownOpen => 'Tayari ninajua baadhi ya sura';

  @override
  String get knownDesc =>
      'Weka alama kwenye sura ulizohifadhi. Zitaingia moja kwa moja kwenye marudio, zikigawanywa katika siku zijazo.';

  @override
  String get knownAdd => 'Ongeza kwenye marudio';

  @override
  String get knownPart => 'Tayari ninajua sehemu hii';

  @override
  String get knownAdded => 'Imeongezwa kwenye marudio yako';

  @override
  String get undo => 'Tendua';

  @override
  String get juzAmma => 'Juzuu \'Amma';

  @override
  String get randomTest => 'Jaribio la nasibu';

  @override
  String get randomTestDesc => 'Soma aya inayofuata kwa moyo, kisha ujihakiki.';

  @override
  String get showNext => 'Onyesha aya inayofuata';

  @override
  String get iKnewIt => 'Niliijua';

  @override
  String get iMissedIt => 'Nilikosea';

  @override
  String testResult(int correct, int total) {
    return '$correct kati ya $total sahihi';
  }

  @override
  String get testAgain => 'Jaribu tena';

  @override
  String get repeatAyah => 'Rudia aya hii';

  @override
  String get stopRepeat => 'Acha kurudia';

  @override
  String get stepWord => 'Neno lililokosekana';

  @override
  String get missingWord => 'Neno gani limekosekana?';

  @override
  String get reminderTitle => 'Kikumbusho cha kila siku';

  @override
  String get reminderDesc => 'Arifa tulivu kwa wakati unaochagua.';

  @override
  String get reminderBody =>
      'Dakika chache na Qur\'ani huimarisha hifadhi yako.';

  @override
  String get reminderDenied =>
      'Arifa za Rasykh zimezimwa. Unaweza kuziruhusu kwenye mipangilio ya simu.';

  @override
  String get backupSaved => 'Nakala imehifadhiwa';

  @override
  String get backupSaveFailed =>
      'Nakala haikuweza kuhifadhiwa. Jaribu folda nyingine.';
}
