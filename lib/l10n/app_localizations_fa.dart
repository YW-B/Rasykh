// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String get appNameCaps => 'راسخ';

  @override
  String get navLibrary => 'کتابخانه';

  @override
  String get navMemorize => 'حفظ';

  @override
  String get navVoice => 'صدا';

  @override
  String get navProgress => 'پیشرفت';

  @override
  String dayStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count روز پیاپی',
    );
    return '$_temp0';
  }

  @override
  String get welcomePrefix => 'خوش برگشتی، ';

  @override
  String get welcomeName => 'حافظ';

  @override
  String get searchHint => 'جستجوی سوره…';

  @override
  String get noSearchResults => 'سوره‌ای با جستجوی شما مطابقت ندارد.';

  @override
  String get sectionInProgress => 'در حال حفظ';

  @override
  String get sectionCompleted => 'تکمیل‌شده';

  @override
  String get sectionNotStarted => 'شروع نشده';

  @override
  String get startMemorizing => 'حفظ را شروع کن';

  @override
  String get pickSurahToBegin => 'برای شروع، سوره‌ای را از پایین انتخاب کن';

  @override
  String continuePosition(int ayah, int part) {
    return 'آیه $ayah • بخش $part';
  }

  @override
  String get continueMemorizingCaps => 'ادامهٔ حفظ';

  @override
  String ayatCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count آیه',
    );
    return '$_temp0';
  }

  @override
  String ayatWord(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'آیه',
    );
    return '$_temp0';
  }

  @override
  String daysWord(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'روز',
    );
    return '$_temp0';
  }

  @override
  String surahProgressLine(int memorized, int total, int done, int parts) {
    return '$memorized/$total آیه · $done/$parts بخش';
  }

  @override
  String get meccan => 'مکی';

  @override
  String get medinan => 'مدنی';

  @override
  String get mutasawiMethodCaps => 'روش متساوی';

  @override
  String get chooseSurahToMemorize => 'سوره‌ای را برای حفظ انتخاب کن';

  @override
  String get mutasawiExplainer =>
      'هر بخش برای مرور منظم به ۳ قطعهٔ مساوی تقسیم می‌شود.';

  @override
  String get linkSection1 => 'قطعهٔ ۱ را وصل کن';

  @override
  String get linkSections12 => 'قطعه‌های ۱ و ۲ را وصل کن';

  @override
  String get linkAllSections => 'هر ۳ قطعه را وصل کن';

  @override
  String get chooseAPartCaps => 'یک بخش انتخاب کن';

  @override
  String partsSummary(int ayat, int parts) {
    return 'آیات: $ayat · بخش‌ها: $parts (هر بخش حداکثر ۱۰ آیه)';
  }

  @override
  String partN(int n) {
    return 'بخش $n';
  }

  @override
  String sectionN(int n) {
    return 'قطعهٔ $n';
  }

  @override
  String ayahRange(int start, int end) {
    return 'آیات $start–$end';
  }

  @override
  String get recallDone => 'یادآوری ✓';

  @override
  String get splitIntoThree => 'به ۳ قطعه تقسیم شده';

  @override
  String get emptyRange => '(خالی)';

  @override
  String get tarmeezTitle => 'روش ترمیز';

  @override
  String tarmeezPartEmojis(int n) {
    return 'نمادهای بخش $n';
  }

  @override
  String get tarmeezCue => 'ترمیز';

  @override
  String drillTitle(int section, int ayah) {
    return 'قطعهٔ $section — آیهٔ $ayah';
  }

  @override
  String get tapHint => 'آیه را بخوان و برای هر بار خواندن یک بار دکمه را بزن';

  @override
  String get linkInstructions =>
      'برای محکم‌کردن پیوند میان آیات، قطعه‌های تمام‌شده را از حفظ پشت سر هم بخوان.';

  @override
  String get completeAndContinue => 'تمام شد، ادامه';

  @override
  String get partComplete => 'بخش تمام شد!';

  @override
  String get allSectionsLinked => 'هر ۳ قطعه حفظ و به هم وصل شد.';

  @override
  String get nextPart => 'بخش بعدی';

  @override
  String get repeatMutasawi => 'دوباره حفظ کن (متساوی)';

  @override
  String get backToSurahs => 'بازگشت به سوره‌ها';

  @override
  String get startRecallChallenge => 'شروع چالش یادآوری';

  @override
  String get listenFullSurah => 'گوش دادن به کل سوره';

  @override
  String recallTitle(String surah) {
    return 'یادآوری – $surah';
  }

  @override
  String get stepOrder => 'ترتیب';

  @override
  String get stepNext => 'آیهٔ بعدی';

  @override
  String get stepDone => 'پایان';

  @override
  String get dragToOrder => 'آیات را به ترتیب درست بکش';

  @override
  String get outOfOrder =>
      'برخی آیات در جای درست نیستند. اصلاح کن و دوباره امتحان کن.';

  @override
  String get perfectRecall => 'یادآوری عالی!';

  @override
  String get checkOrder => 'بررسی ترتیب';

  @override
  String questionOf(int n, int total) {
    return 'سؤال $n از $total';
  }

  @override
  String get whatComesNext => 'بعد از این آیه کدام آیه است؟';

  @override
  String get recallComplete => 'یادآوری تمام شد!';

  @override
  String get bothGamesDone => 'هر دو بازی با موفقیت تمام شد.';

  @override
  String get privacyPolicy => 'سیاست حریم خصوصی';

  @override
  String get yourJourney => 'مسیر تو';

  @override
  String get consistencyKey => 'استمرار، کلید حفظ است.';

  @override
  String get streakStartToday => 'نخستین روز سفر حفظت را آغاز کن.';

  @override
  String get streakKeepGoing => 'این روند مبارک را ادامه بده.';

  @override
  String get currentStreak => 'زنجیرهٔ فعلی';

  @override
  String get dailyTargetLabel => 'هدف روزانه';

  @override
  String get totalAyatMemorized => 'مجموع آیات حفظ‌شده';

  @override
  String get outOfQuranAyat => 'از ۶۲۳۶ آیهٔ قرآن';

  @override
  String get ofQuranCaps => 'از قرآن';

  @override
  String get needsReview => 'نیاز به مرور';

  @override
  String surahPartLine(String surah, int part) {
    return 'سورهٔ $surah – بخش $part';
  }

  @override
  String get startRecall => 'شروع یادآوری';

  @override
  String get perSurahProgressCaps => 'پیشرفت هر سوره';

  @override
  String get memorizedLabel => 'حفظ‌شده';

  @override
  String get partsCompletedLabel => 'بخش‌های تمام‌شده';

  @override
  String get emptyProgress => 'نخستین حفظت را از زبانهٔ کتابخانه شروع کن';

  @override
  String surahN(int n) {
    return 'سورهٔ $n';
  }

  @override
  String get supportTitle => 'حمایت از راسخ';

  @override
  String get supportBody =>
      'این برنامه کاملاً رایگان و بدون تبلیغات است. هر کمکی، به اذن خدا، صرف هزینه‌های توسعه و خدمات برنامه و صدقهٔ جاریه برای آموزش قرآن در سراسر جهان می‌شود.';

  @override
  String get bankTransfer => 'انتقال بانکی';

  @override
  String get supportRoadmap =>
      'نقشهٔ راه: وقتی حمایت‌ها به حد مشخصی برسد، به اذن خدا همگام‌سازی ابری بین دستگاه‌ها، داشبورد پیگیری حفظ و امکانات دیگری برای بهبود حفظ و مرور اضافه می‌کنیم.';

  @override
  String copied(String label) {
    return '$label کپی شد';
  }

  @override
  String get settings => 'تنظیمات';

  @override
  String get language => 'زبان';

  @override
  String get deviceLanguage => 'زبان دستگاه';

  @override
  String get requireRecall => 'الزام یادآوری برای آمار';

  @override
  String get requireRecallDesc =>
      'فقط بخش‌هایی که چالش یادآوری‌شان تمام شده در آمار شمرده شوند.';

  @override
  String get dailyTargetDesc => 'تعداد آیاتی که می‌خواهی هر روز حفظ کنی.';

  @override
  String get maqamat => 'مقامات';

  @override
  String get voiceQuiz => 'آزمون صوتی';

  @override
  String get voiceQuizSoon => 'آزمون صوتی به‌زودی…';

  @override
  String get privacyBody =>
      'راسخ پیشرفت حفظ تو را فقط روی دستگاه خودت ذخیره می‌کند. ما هیچ دادهٔ شخصی‌ای از تو جمع‌آوری یا ذخیره نمی‌کنیم و به هیچ سرور خارجی نمی‌فرستیم.';

  @override
  String get privacyFullLink =>
      'برای خواندن کامل سیاست حریم خصوصی، این پیوند را باز کن:';

  @override
  String get milestoneReached => 'دستاورد تازه!';

  @override
  String get milestoneShareHint =>
      'پیشرفتت را به اشتراک بگذار و دیگران را به حفظ تشویق کن.';

  @override
  String get shareCard => 'اشتراک‌گذاری';

  @override
  String get shareProgress => 'اشتراک پیشرفت';

  @override
  String get cardStreakCaption => 'روزهای استمرار با قرآن';

  @override
  String get cardAyatCaption => 'آیه‌های حفظ‌شده از قرآن کریم';

  @override
  String get cardSurahCaption => 'حفظ سوره تمام شد، الحمدلله';

  @override
  String get cardFooter => 'با راسخ حفظ می‌کنم';

  @override
  String get shareMessage => 'با راسخ قرآن حفظ می‌کنم 🌿';

  @override
  String get todayPlan => 'برنامهٔ امروز';

  @override
  String get todayReviews => 'بخش‌های مرور';

  @override
  String get todayNewAyat => 'آیه‌های جدید امروز';

  @override
  String get todayAllReviewed => 'انجام شد';

  @override
  String get startReview => 'شروع مرور';

  @override
  String get hideModeAuto => 'خودکار';

  @override
  String get hideModeFull => 'کامل';

  @override
  String get hideModeHints => 'اشاره';

  @override
  String get hideModeHidden => 'پنهان';

  @override
  String get hideHint => 'از حفظ بخوانید — برای دیدن، آیه را نگه دارید';

  @override
  String get weakJoinsTitle => 'پیوندهای ضعیف';

  @override
  String get weakJoinsDesc =>
      'جاهایی که در بازی یادآوری اشتباه کردید. پایان آیه را بخوانید، آغاز آیهٔ بعد را به یاد آورید، سپس برای بررسی بزنید.';

  @override
  String get orderMushaf => 'ترتیب مصحف';

  @override
  String get orderJuzAmma => 'اول جزء عمّ';

  @override
  String get quranTextSize => 'اندازهٔ متن قرآن';

  @override
  String get nightReading => 'مطالعهٔ شبانه';

  @override
  String get nightReadingDesc =>
      'متن گرم‌تر و آرام‌تر و پس‌زمینهٔ ثابت برای خواندن در شب.';

  @override
  String get backupTitle => 'پشتیبان‌گیری';

  @override
  String get backupDesc =>
      'پیشرفت شما فقط روی همین گوشی ذخیره می‌شود. یک فایل پشتیبان ذخیره کنید تا روی گوشی جدید بازیابی شود.';

  @override
  String get exportBackup => 'ذخیرهٔ پشتیبان';

  @override
  String get importBackup => 'بازیابی پشتیبان';

  @override
  String get restoreConfirmTitle => 'این پشتیبان بازیابی شود؟';

  @override
  String get restoreConfirmBody =>
      'پیشرفت فعلی شما روی این گوشی با پشتیبان جایگزین می‌شود.';

  @override
  String get restoreAction => 'بازیابی';

  @override
  String get backupRestored => 'پشتیبان بازیابی شد';

  @override
  String get backupInvalid => 'این فایل پشتیبان راسخ نیست.';

  @override
  String get audioUnavailable =>
      'صدا اکنون در دسترس نیست. اتصال اینترنت را بررسی کنید — حفظ بدون اینترنت هم کار می‌کند.';
}
