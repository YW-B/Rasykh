// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get appNameCaps => 'রাসিখ';

  @override
  String get navLibrary => 'লাইব্রেরি';

  @override
  String get navMemorize => 'মুখস্থ';

  @override
  String get navVoice => 'কণ্ঠ';

  @override
  String get navProgress => 'অগ্রগতি';

  @override
  String dayStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'টানা $count দিন',
    );
    return '$_temp0';
  }

  @override
  String get welcomePrefix => 'আবার স্বাগতম, ';

  @override
  String get welcomeName => 'হাফিজ';

  @override
  String get searchHint => 'সূরা খুঁজুন…';

  @override
  String get noSearchResults => 'আপনার অনুসন্ধানের সাথে কোনো সূরা মেলেনি।';

  @override
  String get sectionInProgress => 'মুখস্থ চলছে';

  @override
  String get sectionCompleted => 'সম্পন্ন';

  @override
  String get sectionNotStarted => 'শুরু হয়নি';

  @override
  String get startMemorizing => 'মুখস্থ শুরু করুন';

  @override
  String get pickSurahToBegin => 'শুরু করতে নিচ থেকে একটি সূরা বেছে নিন';

  @override
  String continuePosition(int ayah, int part) {
    return 'আয়াত $ayah • অংশ $part';
  }

  @override
  String get continueMemorizingCaps => 'মুখস্থ চালিয়ে যান';

  @override
  String ayatCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি আয়াত',
    );
    return '$_temp0';
  }

  @override
  String ayatWord(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'আয়াত',
    );
    return '$_temp0';
  }

  @override
  String daysWord(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'দিন',
    );
    return '$_temp0';
  }

  @override
  String surahProgressLine(int memorized, int total, int done, int parts) {
    return '$memorized/$total আয়াত · $done/$parts অংশ';
  }

  @override
  String get meccan => 'মাক্কী';

  @override
  String get medinan => 'মাদানী';

  @override
  String get mutasawiMethodCaps => 'মুতাসাউয়ি পদ্ধতি';

  @override
  String get chooseSurahToMemorize => 'মুখস্থ করার জন্য একটি সূরা বেছে নিন';

  @override
  String get mutasawiExplainer =>
      'প্রতিটি অংশ সুশৃঙ্খল পুনরাবৃত্তির জন্য ৩টি সমান খণ্ডে ভাগ করা হয়।';

  @override
  String get linkSection1 => 'খণ্ড ১ যুক্ত করুন';

  @override
  String get linkSections12 => 'খণ্ড ১ ও ২ যুক্ত করুন';

  @override
  String get linkAllSections => 'তিনটি খণ্ডই যুক্ত করুন';

  @override
  String get chooseAPartCaps => 'একটি অংশ বেছে নিন';

  @override
  String partsSummary(int ayat, int parts) {
    return 'আয়াত: $ayat · অংশ: $parts (প্রতি অংশে সর্বোচ্চ ১০টি আয়াত)';
  }

  @override
  String partN(int n) {
    return 'অংশ $n';
  }

  @override
  String sectionN(int n) {
    return 'খণ্ড $n';
  }

  @override
  String ayahRange(int start, int end) {
    return 'আয়াত $start–$end';
  }

  @override
  String get recallDone => 'স্মরণ ✓';

  @override
  String get splitIntoThree => '৩টি খণ্ডে ভাগ করা';

  @override
  String get emptyRange => '(খালি)';

  @override
  String get tarmeezTitle => 'তারমিজ (ইমোজি সংকেত)';

  @override
  String tarmeezPartEmojis(int n) {
    return 'অংশ $n-এর ইমোজি';
  }

  @override
  String get tarmeezCue => 'স্মৃতি-সংকেত';

  @override
  String drillTitle(int section, int ayah) {
    return 'খণ্ড $section — আয়াত $ayah';
  }

  @override
  String get tapHint => 'আয়াতটি পড়ুন, প্রতিবার পড়ার পর বোতামটি একবার চাপুন';

  @override
  String get linkInstructions =>
      'আয়াতগুলোর মধ্যে সংযোগ দৃঢ় করতে সম্পন্ন খণ্ডগুলো মুখস্থ থেকে একসাথে পড়ুন।';

  @override
  String get completeAndContinue => 'সম্পন্ন করে এগিয়ে যান';

  @override
  String get partComplete => 'অংশ সম্পন্ন!';

  @override
  String get allSectionsLinked => 'তিনটি খণ্ডই মুখস্থ ও যুক্ত হয়েছে।';

  @override
  String get nextPart => 'পরের অংশ';

  @override
  String get repeatMutasawi => 'আবার মুখস্থ করুন (মুতাসাউয়ি)';

  @override
  String get backToSurahs => 'সূরার তালিকায় ফিরুন';

  @override
  String get startRecallChallenge => 'স্মরণ চ্যালেঞ্জ শুরু করুন';

  @override
  String get listenFullSurah => 'পুরো সূরা শুনুন';

  @override
  String recallTitle(String surah) {
    return 'স্মরণ – $surah';
  }

  @override
  String get stepOrder => 'সাজান';

  @override
  String get stepNext => 'পরের আয়াত';

  @override
  String get stepDone => 'সম্পন্ন';

  @override
  String get dragToOrder => 'আয়াতগুলো সঠিক ক্রমে টেনে আনুন';

  @override
  String get outOfOrder => 'কিছু আয়াত ক্রমে নেই। ঠিক করে আবার চেষ্টা করুন।';

  @override
  String get perfectRecall => 'চমৎকার স্মরণ!';

  @override
  String get checkOrder => 'ক্রম যাচাই করুন';

  @override
  String questionOf(int n, int total) {
    return 'প্রশ্ন $n/$total';
  }

  @override
  String get whatComesNext => 'এই আয়াতের পরে কোনটি?';

  @override
  String get recallComplete => 'স্মরণ সম্পন্ন!';

  @override
  String get bothGamesDone => 'সব খেলা সফলভাবে শেষ হয়েছে।';

  @override
  String get privacyPolicy => 'গোপনীয়তা নীতি';

  @override
  String get yourJourney => 'আপনার যাত্রা';

  @override
  String get consistencyKey => 'ধারাবাহিকতাই হিফজের চাবিকাঠি।';

  @override
  String get streakStartToday => 'আজই হিফজ যাত্রার প্রথম দিন শুরু করুন।';

  @override
  String get streakKeepGoing => 'এই বরকতময় ধারা বজায় রাখুন।';

  @override
  String get currentStreak => 'চলমান ধারাবাহিকতা';

  @override
  String get dailyTargetLabel => 'দৈনিক লক্ষ্য';

  @override
  String get totalAyatMemorized => 'মোট মুখস্থ আয়াত';

  @override
  String get outOfQuranAyat => 'কুরআনের ৬২৩৬টি আয়াতের মধ্যে';

  @override
  String get ofQuranCaps => 'কুরআনের';

  @override
  String get needsReview => 'পুনরাবৃত্তি প্রয়োজন';

  @override
  String surahPartLine(String surah, int part) {
    return '$surah – অংশ $part';
  }

  @override
  String get startRecall => 'স্মরণ শুরু করুন';

  @override
  String get perSurahProgressCaps => 'সূরাভিত্তিক অগ্রগতি';

  @override
  String get memorizedLabel => 'মুখস্থ';

  @override
  String get partsCompletedLabel => 'সম্পন্ন অংশ';

  @override
  String get emptyProgress => 'লাইব্রেরি ট্যাব থেকে প্রথম মুখস্থ শুরু করুন';

  @override
  String surahN(int n) {
    return 'সূরা $n';
  }

  @override
  String get supportTitle => 'রাসিখকে সহায়তা করুন';

  @override
  String get supportBody =>
      'অ্যাপটি সম্পূর্ণ বিনামূল্যে ও বিজ্ঞাপনমুক্ত। যেকোনো অনুদান ইনশাআল্লাহ উন্নয়ন ও পরিচালনার খরচে এবং বিশ্বজুড়ে কুরআন শিক্ষায় সদকায়ে জারিয়া হিসেবে ব্যয় হবে।';

  @override
  String get bankTransfer => 'ব্যাংক ট্রান্সফার';

  @override
  String get supportRoadmap =>
      'পরিকল্পনা: সহায়তা একটি নির্দিষ্ট পর্যায়ে পৌঁছালে ইনশাআল্লাহ আমরা ডিভাইসগুলোর মধ্যে ক্লাউড সিঙ্ক, হিফজের ড্যাশবোর্ড এবং হিফজ ও পুনরাবৃত্তি উন্নত করার আরও সুবিধা যোগ করব।';

  @override
  String copied(String label) {
    return '$label কপি হয়েছে';
  }

  @override
  String get settings => 'সেটিংস';

  @override
  String get language => 'ভাষা';

  @override
  String get deviceLanguage => 'ডিভাইসের ভাষা';

  @override
  String get requireRecall => 'পরিসংখ্যানে স্মরণ আবশ্যক';

  @override
  String get requireRecallDesc =>
      'শুধু সেই অংশগুলো গণনা করুন যেগুলোর স্মরণ চ্যালেঞ্জ সম্পন্ন হয়েছে।';

  @override
  String get dailyTargetDesc => 'প্রতিদিন যত আয়াত মুখস্থ করতে চান।';

  @override
  String get maqamat => 'মাকামাত';

  @override
  String get voiceQuiz => 'ভয়েস কুইজ';

  @override
  String get voiceQuizSoon => 'ভয়েস কুইজ শিগগিরই আসছে…';

  @override
  String get privacyBody =>
      'রাসিখ আপনার হিফজের অগ্রগতি আপনার ফোনেই রাখে। অ্যান্ড্রয়েডের নিজস্ব ব্যাকআপ চালু থাকলে ফোনটি আপনার Google অ্যাকাউন্টেও একটি কপি রাখতে পারে। আমরা কখনো আপনার তথ্য সংগ্রহ করি না বা দেখি না। অডিও চালালে তিলাওয়াত সর্বজনীন কুরআন অডিও সার্ভার থেকে আসে।';

  @override
  String get privacyFullLink =>
      'সম্পূর্ণ গোপনীয়তা নীতি পড়তে এই লিংকটি খুলুন:';

  @override
  String get milestoneReached => 'নতুন মাইলফলক!';

  @override
  String get milestoneShareHint =>
      'আপনার অগ্রগতি শেয়ার করুন এবং অন্যদের হিফজে উৎসাহ দিন।';

  @override
  String get shareCard => 'শেয়ার';

  @override
  String get shareProgress => 'অগ্রগতি শেয়ার করুন';

  @override
  String get cardStreakCaption => 'কুরআনের সাথে নিয়মিত থাকার দিন';

  @override
  String get cardAyatCaption => 'কুরআন কারিমের মুখস্থ আয়াত';

  @override
  String get cardSurahCaption => 'সূরা মুখস্থ হয়েছে, আলহামদুলিল্লাহ';

  @override
  String get cardFooter => 'রাসিখের সাথে হিফজ করছি';

  @override
  String get shareMessage => 'আমি রাসিখ দিয়ে কুরআন মুখস্থ করছি 🌿';

  @override
  String get todayPlan => 'আজকের পরিকল্পনা';

  @override
  String get todayReviews => 'রিভিউয়ের অংশ';

  @override
  String get todayNewAyat => 'আজকের নতুন আয়াত';

  @override
  String get todayAllReviewed => 'সম্পন্ন';

  @override
  String get startReview => 'রিভিউ শুরু করুন';

  @override
  String get hideModeAuto => 'স্বয়ংক্রিয়';

  @override
  String get hideModeFull => 'পূর্ণ';

  @override
  String get hideModeHints => 'ইঙ্গিত';

  @override
  String get hideModeHidden => 'লুকানো';

  @override
  String get hideHint => 'মুখস্থ থেকে পড়ুন — দেখতে আয়াতটি চেপে ধরুন';

  @override
  String get weakJoinsTitle => 'দুর্বল সংযোগ';

  @override
  String get weakJoinsDesc =>
      'স্মরণ খেলায় যেসব সংযোগে ভুল হয়েছে। আয়াতের শেষ পড়ুন, পরেরটির শুরু মনে করুন, তারপর যাচাই করতে ট্যাপ করুন।';

  @override
  String get orderMushaf => 'মুসহাফের ক্রম';

  @override
  String get orderJuzAmma => 'আগে আম্মা পারা';

  @override
  String get quranTextSize => 'কুরআনের লেখার আকার';

  @override
  String get nightReading => 'রাতের পাঠ';

  @override
  String get nightReadingDesc =>
      'রাতে পড়ার জন্য নরম উষ্ণ লেখা ও স্থির পটভূমি।';

  @override
  String get backupTitle => 'ব্যাকআপ';

  @override
  String get backupDesc =>
      'আপনার অগ্রগতি এই ফোনে থাকে, আমাদের সার্ভারে নয়। নতুন ফোনে ফিরিয়ে আনতে একটি ব্যাকআপ ফাইল সংরক্ষণ করুন।';

  @override
  String get exportBackup => 'ব্যাকআপ সংরক্ষণ';

  @override
  String get importBackup => 'ব্যাকআপ ফেরত আনুন';

  @override
  String get restoreConfirmTitle => 'এই ব্যাকআপ ফেরত আনবেন?';

  @override
  String get restoreConfirmBody =>
      'এই ফোনে আপনার বর্তমান অগ্রগতি ব্যাকআপ দিয়ে প্রতিস্থাপিত হবে।';

  @override
  String get restoreAction => 'ফেরত আনুন';

  @override
  String get backupRestored => 'ব্যাকআপ ফেরত আনা হয়েছে';

  @override
  String get backupInvalid => 'এটি রাসিখের ব্যাকআপ ফাইল নয়।';

  @override
  String get audioUnavailable =>
      'এখন অডিও পাওয়া যাচ্ছে না। ইন্টারনেট সংযোগ দেখুন — মুখস্থ অফলাইনেও চলে।';

  @override
  String get knownOpen => 'কিছু সূরা আমার আগেই মুখস্থ';

  @override
  String get knownDesc =>
      'যেসব সূরা মুখস্থ আছে সেগুলোতে টিক দিন। সেগুলো সরাসরি রিভিউতে যাবে এবং আগামী দিনগুলোতে ভাগ হবে।';

  @override
  String get knownAdd => 'রিভিউতে যোগ করুন';

  @override
  String get knownPart => 'এই অংশ আমার আগেই মুখস্থ';

  @override
  String get knownAdded => 'আপনার রিভিউতে যোগ হয়েছে';

  @override
  String get undo => 'ফিরিয়ে নিন';

  @override
  String get juzAmma => 'আম্মা পারা';

  @override
  String get randomTest => 'এলোমেলো পরীক্ষা';

  @override
  String get randomTestDesc =>
      'পরের আয়াতটি মুখস্থ পড়ুন, তারপর নিজে যাচাই করুন।';

  @override
  String get showNext => 'পরের আয়াত দেখান';

  @override
  String get iKnewIt => 'আমার মনে ছিল';

  @override
  String get iMissedIt => 'আমার ভুল হয়েছে';

  @override
  String testResult(int correct, int total) {
    return '$totalটির মধ্যে $correctটি সঠিক';
  }

  @override
  String get testAgain => 'আবার পরীক্ষা';

  @override
  String get repeatAyah => 'এই আয়াত পুনরাবৃত্তি করুন';

  @override
  String get stopRepeat => 'পুনরাবৃত্তি থামান';

  @override
  String get stepWord => 'অনুপস্থিত শব্দ';

  @override
  String get missingWord => 'কোন শব্দটি নেই?';

  @override
  String get reminderTitle => 'দৈনিক স্মরণ';

  @override
  String get reminderDesc => 'আপনার পছন্দের সময়ে একটি শান্ত বিজ্ঞপ্তি।';

  @override
  String get reminderBody => 'কুরআনের সাথে কয়েক মিনিট আপনার হিফজ মজবুত রাখে।';

  @override
  String get reminderDenied =>
      'রাসিখের বিজ্ঞপ্তি বন্ধ আছে। ফোনের সেটিংস থেকে অনুমতি দিতে পারেন।';

  @override
  String get backupSaved => 'ব্যাকআপ সংরক্ষিত হয়েছে';

  @override
  String get backupSaveFailed =>
      'ব্যাকআপ সংরক্ষণ করা যায়নি। অন্য ফোল্ডার চেষ্টা করুন।';
}
