// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get appNameCaps => 'راسخ';

  @override
  String get navLibrary => 'لائبریری';

  @override
  String get navMemorize => 'حفظ';

  @override
  String get navVoice => 'آواز';

  @override
  String get navProgress => 'پیش رفت';

  @override
  String dayStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'مسلسل $count دن',
    );
    return '$_temp0';
  }

  @override
  String get welcomePrefix => 'خوش آمدید، ';

  @override
  String get welcomeName => 'حافظ';

  @override
  String get searchHint => 'سورت تلاش کریں…';

  @override
  String get noSearchResults => 'آپ کی تلاش سے کوئی سورت نہیں ملی۔';

  @override
  String get sectionInProgress => 'زیرِ حفظ';

  @override
  String get sectionCompleted => 'مکمل';

  @override
  String get sectionNotStarted => 'ابھی شروع نہیں ہوا';

  @override
  String get startMemorizing => 'حفظ شروع کریں';

  @override
  String get pickSurahToBegin => 'شروع کرنے کے لیے نیچے سے سورت منتخب کریں';

  @override
  String continuePosition(int ayah, int part) {
    return 'آیت $ayah • حصہ $part';
  }

  @override
  String get continueMemorizingCaps => 'حفظ جاری رکھیں';

  @override
  String ayatCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count آیات',
      one: '1 آیت',
    );
    return '$_temp0';
  }

  @override
  String ayatWord(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'آیات',
      one: 'آیت',
    );
    return '$_temp0';
  }

  @override
  String daysWord(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'دن',
    );
    return '$_temp0';
  }

  @override
  String surahProgressLine(int memorized, int total, int done, int parts) {
    return '$memorized/$total آیات · $done/$parts حصے';
  }

  @override
  String get meccan => 'مکی';

  @override
  String get medinan => 'مدنی';

  @override
  String get mutasawiMethodCaps => 'متساوی طریقہ';

  @override
  String get chooseSurahToMemorize => 'حفظ کے لیے سورت منتخب کریں';

  @override
  String get mutasawiExplainer =>
      'ہر حصہ منظم دہرائی کے لیے 3 برابر مقطعوں میں تقسیم ہوتا ہے۔';

  @override
  String get linkSection1 => 'پہلے مقطع کو جوڑیں';

  @override
  String get linkSections12 => 'پہلے اور دوسرے مقطع کو جوڑیں';

  @override
  String get linkAllSections => 'تینوں مقطعوں کو جوڑیں';

  @override
  String get chooseAPartCaps => 'ایک حصہ منتخب کریں';

  @override
  String partsSummary(int ayat, int parts) {
    return 'آیات: $ayat · حصے: $parts (ہر حصے میں زیادہ سے زیادہ 10 آیات)';
  }

  @override
  String partN(int n) {
    return 'حصہ $n';
  }

  @override
  String sectionN(int n) {
    return 'مقطع $n';
  }

  @override
  String ayahRange(int start, int end) {
    return 'آیات $start–$end';
  }

  @override
  String get recallDone => 'دہرائی ✓';

  @override
  String get splitIntoThree => '3 مقطعوں میں تقسیم';

  @override
  String get emptyRange => '(خالی)';

  @override
  String get tarmeezTitle => 'ترمیز کا طریقہ';

  @override
  String tarmeezPartEmojis(int n) {
    return 'حصہ $n کے رموز';
  }

  @override
  String get tarmeezCue => 'ترمیز';

  @override
  String drillTitle(int section, int ayah) {
    return 'مقطع $section — آیت $ayah';
  }

  @override
  String get tapHint => 'آیت پڑھیں اور ہر بار پڑھنے پر بٹن صرف ایک دفعہ دبائیں';

  @override
  String get linkInstructions =>
      'آیات کے باہمی ربط کو مضبوط کرنے کے لیے مکمل شدہ مقطعوں کو زبانی ایک ساتھ پڑھیں۔';

  @override
  String get completeAndContinue => 'مکمل کریں اور آگے بڑھیں';

  @override
  String get partComplete => 'حصہ مکمل!';

  @override
  String get allSectionsLinked => 'تینوں مقطع حفظ ہو کر جڑ گئے۔';

  @override
  String get nextPart => 'اگلا حصہ';

  @override
  String get repeatMutasawi => 'دوبارہ حفظ کریں (متساوی)';

  @override
  String get backToSurahs => 'سورتوں پر واپس';

  @override
  String get startRecallChallenge => 'دہرائی کا چیلنج شروع کریں';

  @override
  String get listenFullSurah => 'پوری سورت سنیں';

  @override
  String recallTitle(String surah) {
    return 'دہرائی – $surah';
  }

  @override
  String get stepOrder => 'ترتیب';

  @override
  String get stepNext => 'اگلی آیت';

  @override
  String get stepDone => 'مکمل';

  @override
  String get dragToOrder => 'آیات کو صحیح ترتیب میں گھسیٹیں';

  @override
  String get outOfOrder =>
      'کچھ آیات ترتیب میں نہیں ہیں۔ درست کر کے دوبارہ کوشش کریں۔';

  @override
  String get perfectRecall => 'بہترین یادداشت!';

  @override
  String get checkOrder => 'ترتیب جانچیں';

  @override
  String questionOf(int n, int total) {
    return '$total میں سے سوال $n';
  }

  @override
  String get whatComesNext => 'اس آیت کے بعد کون سی آیت ہے؟';

  @override
  String get recallComplete => 'دہرائی مکمل!';

  @override
  String get bothGamesDone => 'تمام کھیل کامیابی سے مکمل ہو گئے۔';

  @override
  String get privacyPolicy => 'رازداری کی پالیسی';

  @override
  String get yourJourney => 'آپ کا سفر';

  @override
  String get consistencyKey => 'پابندی ہی حفظ کی کنجی ہے۔';

  @override
  String get streakStartToday => 'حفظ کے سفر کا پہلا دن آج شروع کریں۔';

  @override
  String get streakKeepGoing => 'اس مبارک معمول کو جاری رکھیں۔';

  @override
  String get currentStreak => 'موجودہ تسلسل';

  @override
  String get dailyTargetLabel => 'روزانہ ہدف';

  @override
  String get totalAyatMemorized => 'کل حفظ شدہ آیات';

  @override
  String get outOfQuranAyat => 'قرآن کی 6236 آیات میں سے';

  @override
  String get ofQuranCaps => 'قرآن کا';

  @override
  String get needsReview => 'دہرائی درکار';

  @override
  String surahPartLine(String surah, int part) {
    return 'سورۃ $surah – حصہ $part';
  }

  @override
  String get startRecall => 'دہرائی شروع کریں';

  @override
  String get perSurahProgressCaps => 'ہر سورت کی پیش رفت';

  @override
  String get memorizedLabel => 'حفظ شدہ';

  @override
  String get partsCompletedLabel => 'مکمل حصے';

  @override
  String get emptyProgress => 'لائبریری ٹیب سے اپنا پہلا حفظ شروع کریں';

  @override
  String surahN(int n) {
    return 'سورت $n';
  }

  @override
  String get supportTitle => 'راسخ کی مدد کریں';

  @override
  String get supportBody =>
      'یہ ایپ مکمل طور پر مفت اور اشتہارات سے پاک ہے۔ آپ کا ہر عطیہ ان شاء اللہ ایپ کی تیاری اور خدمات کے اخراجات میں اور دنیا بھر میں قرآن کی تعلیم کے لیے صدقۂ جاریہ کے طور پر خرچ ہوگا۔';

  @override
  String get bankTransfer => 'بینک ٹرانسفر';

  @override
  String get supportRoadmap =>
      'آئندہ منصوبہ: تعاون ایک خاص حد تک پہنچنے پر ان شاء اللہ ہم ڈیوائسز کے درمیان کلاؤڈ ہم آہنگی، حفظ کا ڈیش بورڈ اور حفظ و دہرائی کو بہتر بنانے والی مزید سہولیات شامل کریں گے۔';

  @override
  String copied(String label) {
    return '$label کاپی ہو گیا';
  }

  @override
  String get settings => 'ترتیبات';

  @override
  String get language => 'زبان';

  @override
  String get deviceLanguage => 'ڈیوائس کی زبان';

  @override
  String get requireRecall => 'اعداد و شمار کے لیے دہرائی لازمی';

  @override
  String get requireRecallDesc =>
      'اعداد و شمار میں صرف وہ حصے شمار ہوں جن کا دہرائی چیلنج مکمل ہو۔';

  @override
  String get dailyTargetDesc => 'روزانہ حفظ کرنے کے لیے آیات کی تعداد۔';

  @override
  String get maqamat => 'مقامات';

  @override
  String get voiceQuiz => 'صوتی کوئز';

  @override
  String get voiceQuizSoon => 'صوتی کوئز جلد آ رہا ہے…';

  @override
  String get privacyBody =>
      'راسخ آپ کی حفظ کی پیش رفت آپ کے فون پر رکھتا ہے۔ اگر اینڈرائیڈ کا اپنا بیک اپ آن ہے تو آپ کا فون اس کی ایک نقل آپ کے Google اکاؤنٹ میں بھی محفوظ کر سکتا ہے۔ ہم آپ کا ڈیٹا نہ جمع کرتے ہیں نہ دیکھتے ہیں۔ آڈیو چلانے پر تلاوت قرآن کے عوامی آڈیو سرورز سے آتی ہے۔';

  @override
  String get privacyFullLink =>
      'مکمل رازداری پالیسی پڑھنے کے لیے یہ لنک کھولیں:';

  @override
  String get milestoneReached => 'نیا سنگِ میل!';

  @override
  String get milestoneShareHint =>
      'اپنی پیش رفت شیئر کریں اور دوسروں کو حفظ کی ترغیب دیں۔';

  @override
  String get shareCard => 'شیئر کریں';

  @override
  String get shareProgress => 'پیش رفت شیئر کریں';

  @override
  String get cardStreakCaption => 'قرآن کے ساتھ پابندی کے دن';

  @override
  String get cardAyatCaption => 'قرآنِ کریم کی حفظ شدہ آیات';

  @override
  String get cardSurahCaption => 'سورت حفظ ہو گئی، الحمد للہ';

  @override
  String get cardFooter => 'راسخ کے ساتھ حفظ';

  @override
  String get shareMessage => 'میں راسخ کے ساتھ قرآن حفظ کر رہا ہوں 🌿';

  @override
  String get todayPlan => 'آج کا منصوبہ';

  @override
  String get todayReviews => 'دہرانے کے حصے';

  @override
  String get todayNewAyat => 'آج کی نئی آیات';

  @override
  String get todayAllReviewed => 'مکمل';

  @override
  String get startReview => 'دہرائی شروع کریں';

  @override
  String get hideModeAuto => 'خودکار';

  @override
  String get hideModeFull => 'مکمل';

  @override
  String get hideModeHints => 'اشارے';

  @override
  String get hideModeHidden => 'پوشیدہ';

  @override
  String get hideHint => 'یاد سے پڑھیں — دیکھنے کے لیے آیت کو دبائے رکھیں';

  @override
  String get weakJoinsTitle => 'کمزور جوڑ';

  @override
  String get weakJoinsDesc =>
      'یاد دہانی کے کھیل میں جن جوڑوں میں غلطی ہوئی۔ آیت کا آخر پڑھیں، اگلی کی ابتدا یاد کریں، پھر دیکھنے کے لیے ٹیپ کریں۔';

  @override
  String get orderMushaf => 'مصحف کی ترتیب';

  @override
  String get orderJuzAmma => 'پہلے پارہ عمّ';

  @override
  String get quranTextSize => 'قرآنی متن کا سائز';

  @override
  String get nightReading => 'رات کا مطالعہ';

  @override
  String get nightReadingDesc =>
      'رات کو پڑھنے کے لیے نرم اور گرم متن اور ساکن پس منظر۔';

  @override
  String get backupTitle => 'بیک اپ';

  @override
  String get backupDesc =>
      'آپ کی پیش رفت اسی فون پر محفوظ ہے، ہمارے سرورز پر نہیں۔ بیک اپ فائل محفوظ کریں تاکہ نئے فون پر بحال کر سکیں۔';

  @override
  String get exportBackup => 'بیک اپ محفوظ کریں';

  @override
  String get importBackup => 'بیک اپ بحال کریں';

  @override
  String get restoreConfirmTitle => 'یہ بیک اپ بحال کریں؟';

  @override
  String get restoreConfirmBody =>
      'اس فون پر آپ کی موجودہ پیش رفت بیک اپ سے بدل جائے گی۔';

  @override
  String get restoreAction => 'بحال کریں';

  @override
  String get backupRestored => 'بیک اپ بحال ہو گیا';

  @override
  String get backupInvalid => 'یہ فائل راسخ کا بیک اپ نہیں ہے۔';

  @override
  String get audioUnavailable =>
      'آڈیو ابھی دستیاب نہیں۔ انٹرنیٹ کنکشن چیک کریں — حفظ آف لائن بھی چلتا ہے۔';

  @override
  String get knownOpen => 'مجھے کچھ سورتیں پہلے سے یاد ہیں';

  @override
  String get knownDesc =>
      'جو سورتیں آپ کو یاد ہیں ان پر نشان لگائیں۔ وہ براہِ راست دہرائی میں شامل ہوں گی اور آنے والے دنوں میں تقسیم ہوں گی۔';

  @override
  String get knownAdd => 'دہرائی میں شامل کریں';

  @override
  String get knownPart => 'یہ حصہ مجھے پہلے سے یاد ہے';

  @override
  String get knownAdded => 'آپ کی دہرائی میں شامل ہو گیا';

  @override
  String get undo => 'واپس لیں';

  @override
  String get juzAmma => 'پارہ عمّ';

  @override
  String get randomTest => 'بے ترتیب امتحان';

  @override
  String get randomTestDesc => 'اگلی آیت زبانی پڑھیں، پھر خود جانچیں۔';

  @override
  String get showNext => 'اگلی آیت دکھائیں';

  @override
  String get iKnewIt => 'مجھے یاد تھی';

  @override
  String get iMissedIt => 'مجھ سے غلطی ہوئی';

  @override
  String testResult(int correct, int total) {
    return '$total میں سے $correct درست';
  }

  @override
  String get testAgain => 'دوبارہ امتحان';

  @override
  String get repeatAyah => 'یہ آیت دہرائیں';

  @override
  String get stopRepeat => 'دہرانا روکیں';

  @override
  String get stepWord => 'گمشدہ لفظ';

  @override
  String get missingWord => 'کون سا لفظ غائب ہے؟';

  @override
  String get reminderTitle => 'روزانہ یاد دہانی';

  @override
  String get reminderDesc => 'آپ کے منتخب وقت پر ایک خاموش اطلاع۔';

  @override
  String get reminderBody =>
      'قرآن کے ساتھ چند منٹ آپ کے حفظ کو مضبوط رکھتے ہیں۔';

  @override
  String get reminderDenied =>
      'راسخ کے لیے اطلاعات بند ہیں۔ آپ فون کی سیٹنگز میں اجازت دے سکتے ہیں۔';

  @override
  String get backupSaved => 'بیک اپ محفوظ ہو گیا';

  @override
  String get backupSaveFailed =>
      'بیک اپ محفوظ نہیں ہو سکا۔ کوئی اور فولڈر آزمائیں۔';
}
