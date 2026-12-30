// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appNameCaps => 'راسخ';

  @override
  String get navLibrary => 'المكتبة';

  @override
  String get navMemorize => 'الحفظ';

  @override
  String get navVoice => 'الصوت';

  @override
  String get navProgress => 'التقدم';

  @override
  String dayStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count يوم متتالٍ',
      many: '$count يومًا متتاليًا',
      few: '$count أيام متتالية',
      two: 'يومان متتاليان',
      one: 'يوم واحد متتالٍ',
      zero: '$count يوم متتالٍ',
    );
    return '$_temp0';
  }

  @override
  String get welcomePrefix => 'أهلًا بعودتك يا ';

  @override
  String get welcomeName => 'حافظ';

  @override
  String get searchHint => 'ابحث عن سورة…';

  @override
  String get noSearchResults => 'لا توجد سورة مطابقة لبحثك.';

  @override
  String get sectionInProgress => 'قيد الحفظ';

  @override
  String get sectionCompleted => 'مكتمل';

  @override
  String get sectionNotStarted => 'لم يبدأ بعد';

  @override
  String get startMemorizing => 'ابدأ الحفظ';

  @override
  String get pickSurahToBegin => 'اختر سورة من الأسفل للبدء';

  @override
  String continuePosition(int ayah, int part) {
    return 'الآية $ayah • الجزء $part';
  }

  @override
  String get continueMemorizingCaps => 'تابع الحفظ';

  @override
  String ayatCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count آية',
      many: '$count آية',
      few: '$count آيات',
      two: 'آيتان',
      one: 'آية واحدة',
      zero: '$count آية',
    );
    return '$_temp0';
  }

  @override
  String ayatWord(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'آية',
      many: 'آية',
      few: 'آيات',
      two: 'آيتان',
      one: 'آية',
      zero: 'آية',
    );
    return '$_temp0';
  }

  @override
  String daysWord(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يوم',
      many: 'يومًا',
      few: 'أيام',
      two: 'يومان',
      one: 'يوم',
      zero: 'يوم',
    );
    return '$_temp0';
  }

  @override
  String surahProgressLine(int memorized, int total, int done, int parts) {
    return '$memorized/$total آية · $done/$parts أجزاء';
  }

  @override
  String get meccan => 'مكية';

  @override
  String get medinan => 'مدنية';

  @override
  String get mutasawiMethodCaps => 'طريقة المتساوي';

  @override
  String get chooseSurahToMemorize => 'اختر سورة لحفظها';

  @override
  String get mutasawiExplainer =>
      'يُقسَّم كل جزء إلى ثلاثة مقاطع متساوية لمراجعة منظَّمة.';

  @override
  String get linkSection1 => 'اربط المقطع الأول';

  @override
  String get linkSections12 => 'اربط المقطعين الأول والثاني';

  @override
  String get linkAllSections => 'اربط المقاطع الثلاثة';

  @override
  String get chooseAPartCaps => 'اختر جزءًا';

  @override
  String partsSummary(int ayat, int parts) {
    return 'عدد الآيات: $ayat · عدد الأجزاء: $parts (حتى ١٠ آيات لكل جزء)';
  }

  @override
  String partN(int n) {
    return 'الجزء $n';
  }

  @override
  String sectionN(int n) {
    return 'المقطع $n';
  }

  @override
  String ayahRange(int start, int end) {
    return 'الآيات $start–$end';
  }

  @override
  String get recallDone => 'التذكّر ✓';

  @override
  String get splitIntoThree => 'مقسَّمة إلى ثلاثة مقاطع';

  @override
  String get emptyRange => '(فارغ)';

  @override
  String get tarmeezTitle => 'طريقة الترميز';

  @override
  String tarmeezPartEmojis(int n) {
    return 'رموز الجزء $n';
  }

  @override
  String get tarmeezCue => 'الترميز';

  @override
  String drillTitle(int section, int ayah) {
    return 'المقطع $section — الآية $ayah';
  }

  @override
  String get tapHint => 'اقرأ الآية واضغط على الزر مرة واحدة فقط في كل قراءة';

  @override
  String get linkInstructions =>
      'اقرأ المقاطع المكتملة معًا من حفظك لتقوية الربط بين الآيات.';

  @override
  String get completeAndContinue => 'تم، تابع';

  @override
  String get partComplete => 'اكتمل الجزء!';

  @override
  String get allSectionsLinked => 'حُفظت المقاطع الثلاثة ورُبطت.';

  @override
  String get nextPart => 'الجزء التالي';

  @override
  String get repeatMutasawi => 'إعادة الحفظ بطريقة المتساوي';

  @override
  String get backToSurahs => 'العودة إلى السور';

  @override
  String get startRecallChallenge => 'ابدأ تحدي التذكّر';

  @override
  String get listenFullSurah => 'استمع للسورة كاملة';

  @override
  String recallTitle(String surah) {
    return 'التذكّر – $surah';
  }

  @override
  String get stepOrder => 'رتّب الآيات';

  @override
  String get stepNext => 'الآية التالية';

  @override
  String get stepDone => 'تم';

  @override
  String get dragToOrder => 'اسحب الآيات إلى ترتيبها الصحيح';

  @override
  String get outOfOrder =>
      'بعض الآيات ليست في ترتيبها الصحيح. عدّلها وحاول مجددًا.';

  @override
  String get perfectRecall => 'تذكّر ممتاز!';

  @override
  String get checkOrder => 'تحقّق من الترتيب';

  @override
  String questionOf(int n, int total) {
    return 'السؤال $n من $total';
  }

  @override
  String get whatComesNext => 'ما الآية التي تلي هذه؟';

  @override
  String get recallComplete => 'اكتمل التذكّر!';

  @override
  String get bothGamesDone => 'أنهيت جميع التحديات بنجاح.';

  @override
  String get privacyPolicy => 'سياسة الخصوصية';

  @override
  String get yourJourney => 'رحلتك';

  @override
  String get consistencyKey => 'الاستمرار هو مفتاح الحفظ.';

  @override
  String get streakStartToday => 'ابدأ اليوم الأول من رحلتك مع الحفظ.';

  @override
  String get streakKeepGoing => 'استمر على هذا الإيقاع المبارك.';

  @override
  String get currentStreak => 'سلسلة الأيام الحالية';

  @override
  String get dailyTargetLabel => 'الهدف اليومي';

  @override
  String get totalAyatMemorized => 'إجمالي الآيات المحفوظة';

  @override
  String get outOfQuranAyat => 'من مجموع ٦٢٣٦ آية في القرآن';

  @override
  String get ofQuranCaps => 'من القرآن';

  @override
  String get needsReview => 'تحتاج إلى مراجعة';

  @override
  String surahPartLine(String surah, int part) {
    return 'سورة $surah – الجزء $part';
  }

  @override
  String get startRecall => 'بدء التذكّر';

  @override
  String get perSurahProgressCaps => 'التقدم في كل سورة';

  @override
  String get memorizedLabel => 'المحفوظ';

  @override
  String get partsCompletedLabel => 'الأجزاء المكتملة';

  @override
  String get emptyProgress => 'ابدأ حفظك الأول من تبويب المكتبة';

  @override
  String surahN(int n) {
    return 'سورة $n';
  }

  @override
  String get supportTitle => 'دعم تطبيق راسخ';

  @override
  String get supportBody =>
      'التطبيق مجاني بالكامل وبدون إعلانات. أي تبرع تدعمه لنا يُصرف بإذن الله في سداد تكاليف تطوير التطبيق وخدماته، وفي صدقة جارية لدعم تعليم القرآن حول العالم.';

  @override
  String get bankTransfer => 'تحويل بنكي';

  @override
  String get supportRoadmap =>
      'خارطة الطريق: عند وصول الدعم إلى حد معيّن سنضيف بإذن الله مزامنة سحابية بين الأجهزة، لوحة متابعة للحفظ، ومزايا أخرى لتحسين تجربتك مع الحفظ والمراجعة.';

  @override
  String copied(String label) {
    return 'تم نسخ $label';
  }

  @override
  String get settings => 'الإعدادات';

  @override
  String get language => 'اللغة';

  @override
  String get deviceLanguage => 'لغة الجهاز';

  @override
  String get requireRecall => 'اشتراط التذكّر في الإحصائيات';

  @override
  String get requireRecallDesc =>
      'لا تُحتسب في الإحصائيات إلا الأجزاء التي أكملت تحدي التذكّر الخاص بها.';

  @override
  String get dailyTargetDesc => 'عدد الآيات التي تهدف إلى حفظها كل يوم.';

  @override
  String get maqamat => 'المقامات';

  @override
  String get voiceQuiz => 'اختبار صوتي';

  @override
  String get voiceQuizSoon => 'الاختبار الصوتي قريبًا…';

  @override
  String get privacyBody =>
      'يحفظ راسخ تقدّمك في الحفظ على هاتفك. وإذا كان النسخ الاحتياطي الخاص بأندرويد مفعّلًا، فقد يحفظ هاتفك نسخة في حسابك على Google. نحن لا نجمع بياناتك ولا نطّلع عليها. وعند تشغيل الصوت تُبثّ التلاوة من خوادم عامة لتلاوات القرآن.';

  @override
  String get privacyFullLink =>
      'للاطلاع على سياسة الخصوصية كاملة، يرجى فتح الرابط التالي:';

  @override
  String get milestoneReached => 'إنجاز جديد!';

  @override
  String get milestoneShareHint =>
      'شارك إنجازك وكن سببًا في تحفيز غيرك على الحفظ.';

  @override
  String get shareCard => 'مشاركة';

  @override
  String get shareProgress => 'مشاركة التقدّم';

  @override
  String get cardStreakCaption => 'أيام من الالتزام مع القرآن';

  @override
  String get cardAyatCaption => 'آيات حفظتها من القرآن الكريم';

  @override
  String get cardSurahCaption => 'أتممت حفظ السورة، الحمد لله';

  @override
  String get cardFooter => 'أحفظ مع راسخ';

  @override
  String get shareMessage => 'أحفظ القرآن الكريم مع تطبيق راسخ 🌿';

  @override
  String get todayPlan => 'خطة اليوم';

  @override
  String get todayReviews => 'أجزاء للمراجعة';

  @override
  String get todayNewAyat => 'آيات جديدة اليوم';

  @override
  String get todayAllReviewed => 'تمّ';

  @override
  String get startReview => 'ابدأ المراجعة';

  @override
  String get hideModeAuto => 'تلقائي';

  @override
  String get hideModeFull => 'كاملة';

  @override
  String get hideModeHints => 'تلميح';

  @override
  String get hideModeHidden => 'مخفية';

  @override
  String get hideHint => 'اقرأ من حفظك — اضغط مطوّلًا على الآية لتنظر إليها';

  @override
  String get weakJoinsTitle => 'روابط ضعيفة';

  @override
  String get weakJoinsDesc =>
      'مواضع أخطأت فيها في لعبة التذكّر. اقرأ آخر الآية، وتذكّر بداية التي تليها، ثم اضغط للتحقق.';

  @override
  String get orderMushaf => 'ترتيب المصحف';

  @override
  String get orderJuzAmma => 'جزء عمّ أولًا';

  @override
  String get quranTextSize => 'حجم خط القرآن';

  @override
  String get nightReading => 'القراءة الليلية';

  @override
  String get nightReadingDesc => 'خط أدفأ وأهدأ وخلفية ثابتة للقراءة ليلًا.';

  @override
  String get backupTitle => 'النسخ الاحتياطي';

  @override
  String get backupDesc =>
      'تقدّمك محفوظ على هذا الهاتف وليس على خوادمنا. احفظ نسخة احتياطية لتستعيده متى شئت على هاتف جديد.';

  @override
  String get exportBackup => 'حفظ نسخة';

  @override
  String get importBackup => 'استعادة نسخة';

  @override
  String get restoreConfirmTitle => 'استعادة هذه النسخة؟';

  @override
  String get restoreConfirmBody =>
      'سيُستبدل تقدّمك الحالي على هذا الهاتف بما في النسخة الاحتياطية.';

  @override
  String get restoreAction => 'استعادة';

  @override
  String get backupRestored => 'تمت استعادة النسخة';

  @override
  String get backupInvalid => 'هذا الملف ليس نسخة احتياطية من راسخ.';

  @override
  String get audioUnavailable =>
      'الصوت غير متاح الآن. تحقّق من اتصالك بالإنترنت — الحفظ يعمل دون إنترنت.';

  @override
  String get knownOpen => 'أحفظ بعض السور من قبل';

  @override
  String get knownDesc =>
      'حدّد السور التي تحفظها. ستتجاوز التكرار وتنتقل مباشرة إلى المراجعة، موزّعة على الأيام القادمة.';

  @override
  String get knownAdd => 'أضف إلى المراجعة';

  @override
  String get knownPart => 'أحفظ هذا الجزء من قبل';

  @override
  String get knownAdded => 'أُضيفت إلى مراجعتك';

  @override
  String get undo => 'تراجع';

  @override
  String get juzAmma => 'جزء عمّ';

  @override
  String get randomTest => 'اختبار عشوائي';

  @override
  String get randomTestDesc => 'اقرأ الآية التالية من حفظك، ثم تحقّق بنفسك.';

  @override
  String get showNext => 'أظهر الآية التالية';

  @override
  String get iKnewIt => 'عرفتها';

  @override
  String get iMissedIt => 'أخطأت فيها';

  @override
  String testResult(int correct, int total) {
    return '$correct صحيحة من $total';
  }

  @override
  String get testAgain => 'اختبار جديد';

  @override
  String get repeatAyah => 'كرّر هذه الآية';

  @override
  String get stopRepeat => 'أوقف التكرار';

  @override
  String get stepWord => 'الكلمة الناقصة';

  @override
  String get missingWord => 'ما الكلمة الناقصة؟';

  @override
  String get reminderTitle => 'تذكير يومي';

  @override
  String get reminderDesc => 'إشعار هادئ في الوقت الذي تختاره.';

  @override
  String get reminderBody => 'دقائق قليلة مع القرآن تُثبّت حفظك.';

  @override
  String get reminderDenied =>
      'الإشعارات متوقفة لتطبيق راسخ. يمكنك السماح بها من إعدادات الهاتف.';

  @override
  String get backupSaved => 'تم حفظ النسخة الاحتياطية';

  @override
  String get backupSaveFailed =>
      'تعذّر حفظ النسخة الاحتياطية. جرّب مجلدًا آخر.';
}
