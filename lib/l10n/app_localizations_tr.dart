// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appNameCaps => 'RASYKH';

  @override
  String get navLibrary => 'Kütüphane';

  @override
  String get navMemorize => 'Ezberle';

  @override
  String get navVoice => 'Ses';

  @override
  String get navProgress => 'İlerleme';

  @override
  String dayStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count GÜNLÜK SERİ',
    );
    return '$_temp0';
  }

  @override
  String get welcomePrefix => 'Tekrar hoş geldin, ';

  @override
  String get welcomeName => 'Hafız';

  @override
  String get searchHint => 'Sure ara…';

  @override
  String get noSearchResults => 'Aramanızla eşleşen sure yok.';

  @override
  String get sectionInProgress => 'Ezberleniyor';

  @override
  String get sectionCompleted => 'Tamamlandı';

  @override
  String get sectionNotStarted => 'Başlanmadı';

  @override
  String get startMemorizing => 'Ezberlemeye başla';

  @override
  String get pickSurahToBegin => 'Başlamak için aşağıdan bir sure seç';

  @override
  String continuePosition(int ayah, int part) {
    return 'Ayet $ayah • Bölüm $part';
  }

  @override
  String get continueMemorizingCaps => 'EZBERE DEVAM ET';

  @override
  String ayatCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ayet',
    );
    return '$_temp0';
  }

  @override
  String ayatWord(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ayet',
    );
    return '$_temp0';
  }

  @override
  String daysWord(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'gün',
    );
    return '$_temp0';
  }

  @override
  String surahProgressLine(int memorized, int total, int done, int parts) {
    return '$memorized/$total ayet · $done/$parts bölüm';
  }

  @override
  String get meccan => 'Mekkî';

  @override
  String get medinan => 'Medenî';

  @override
  String get mutasawiMethodCaps => 'MUTASAVİ YÖNTEMİ';

  @override
  String get chooseSurahToMemorize => 'Ezberlemek için bir sure seç';

  @override
  String get mutasawiExplainer =>
      'Her bölüm, düzenli tekrar için 3 eşit kısma ayrılır.';

  @override
  String get linkSection1 => '1. kısmı bağla';

  @override
  String get linkSections12 => '1. ve 2. kısımları bağla';

  @override
  String get linkAllSections => '3 kısmın hepsini bağla';

  @override
  String get chooseAPartCaps => 'BİR BÖLÜM SEÇ';

  @override
  String partsSummary(int ayat, int parts) {
    return 'Ayet: $ayat · Bölüm: $parts (bölüm başına en fazla 10 ayet)';
  }

  @override
  String partN(int n) {
    return 'Bölüm $n';
  }

  @override
  String sectionN(int n) {
    return 'Kısım $n';
  }

  @override
  String ayahRange(int start, int end) {
    return 'Ayet $start–$end';
  }

  @override
  String get recallDone => 'Tekrar ✓';

  @override
  String get splitIntoThree => '3 kısma ayrıldı';

  @override
  String get emptyRange => '(boş)';

  @override
  String get tarmeezTitle => 'Tarmiz (emoji ipuçları)';

  @override
  String tarmeezPartEmojis(int n) {
    return '$n. bölümün emojileri';
  }

  @override
  String get tarmeezCue => 'Hafıza ipucu';

  @override
  String drillTitle(int section, int ayah) {
    return 'Kısım $section — Ayet $ayah';
  }

  @override
  String get tapHint => 'Ayeti oku, her okuyuşta düğmeye bir kez dokun';

  @override
  String get linkInstructions =>
      'Ayetler arasındaki bağı güçlendirmek için tamamlanan kısımları ezberden art arda oku.';

  @override
  String get completeAndContinue => 'Tamamla ve devam et';

  @override
  String get partComplete => 'Bölüm tamamlandı!';

  @override
  String get allSectionsLinked => '3 kısmın hepsi ezberlendi ve bağlandı.';

  @override
  String get nextPart => 'Sonraki bölüm';

  @override
  String get repeatMutasawi => 'Yeniden ezberle (Mutasavi)';

  @override
  String get backToSurahs => 'Surelere dön';

  @override
  String get startRecallChallenge => 'Hatırlama testine başla';

  @override
  String get listenFullSurah => 'Surenin tamamını dinle';

  @override
  String recallTitle(String surah) {
    return 'Tekrar – $surah';
  }

  @override
  String get stepOrder => 'Sırala';

  @override
  String get stepNext => 'Sonraki ayet';

  @override
  String get stepDone => 'Bitti';

  @override
  String get dragToOrder => 'Ayetleri doğru sıraya sürükle';

  @override
  String get outOfOrder => 'Bazı ayetler sırasız. Düzeltip tekrar dene.';

  @override
  String get perfectRecall => 'Kusursuz hatırlama!';

  @override
  String get checkOrder => 'Sırayı kontrol et';

  @override
  String questionOf(int n, int total) {
    return 'Soru $n/$total';
  }

  @override
  String get whatComesNext => 'Bu ayetten sonra hangisi gelir?';

  @override
  String get recallComplete => 'Tekrar tamamlandı!';

  @override
  String get bothGamesDone => 'Tüm oyunlar başarıyla tamamlandı.';

  @override
  String get privacyPolicy => 'Gizlilik Politikası';

  @override
  String get yourJourney => 'Yolculuğun';

  @override
  String get consistencyKey => 'Düzenlilik hıfzın anahtarıdır.';

  @override
  String get streakStartToday => 'Hıfz yolculuğunun ilk gününe başla.';

  @override
  String get streakKeepGoing => 'Bu bereketli tempoyu sürdür.';

  @override
  String get currentStreak => 'Mevcut seri';

  @override
  String get dailyTargetLabel => 'Günlük hedef';

  @override
  String get totalAyatMemorized => 'Toplam ezberlenen ayet';

  @override
  String get outOfQuranAyat => 'Kur\'an\'daki 6.236 ayetten';

  @override
  String get ofQuranCaps => 'KUR\'AN\'IN';

  @override
  String get needsReview => 'Tekrar gerekli';

  @override
  String surahPartLine(String surah, int part) {
    return '$surah – Bölüm $part';
  }

  @override
  String get startRecall => 'Tekrara başla';

  @override
  String get perSurahProgressCaps => 'SURE BAZINDA İLERLEME';

  @override
  String get memorizedLabel => 'Ezberlenen';

  @override
  String get partsCompletedLabel => 'Tamamlanan bölüm';

  @override
  String get emptyProgress => 'İlk ezberine Kütüphane sekmesinden başla';

  @override
  String surahN(int n) {
    return 'Sure $n';
  }

  @override
  String get supportTitle => 'Rasykh\'i destekle';

  @override
  String get supportBody =>
      'Uygulama tamamen ücretsiz ve reklamsızdır. Her bağış, geliştirme ve hizmet masraflarına katkı sağlar ve dünya genelinde Kur\'an öğretimine destek olan bir sadaka-i câriye olur.';

  @override
  String get bankTransfer => 'Banka havalesi';

  @override
  String get supportRoadmap =>
      'Yol haritası: Destek belli bir seviyeye ulaştığında, inşallah cihazlar arası bulut eşitleme, ezber takip paneli ve hıfz ile tekrarı geliştirecek başka özellikler ekleyeceğiz.';

  @override
  String copied(String label) {
    return '$label kopyalandı';
  }

  @override
  String get settings => 'Ayarlar';

  @override
  String get language => 'Dil';

  @override
  String get deviceLanguage => 'Cihaz dili';

  @override
  String get requireRecall => 'İstatistik için tekrar şartı';

  @override
  String get requireRecallDesc =>
      'İlerleme istatistiklerinde yalnızca hatırlama testi tamamlanan bölümleri say.';

  @override
  String get dailyTargetDesc => 'Her gün ezberlemeyi hedeflediğin ayet sayısı.';

  @override
  String get maqamat => 'Makamlar';

  @override
  String get voiceQuiz => 'Sesli test';

  @override
  String get voiceQuizSoon => 'Sesli test yakında…';

  @override
  String get privacyBody =>
      'Rasykh ezber ilerlemenizi telefonunuzda saklar. Android yedeklemesi açıksa telefonunuz bir kopyasını Google hesabınıza da kaydedebilir. Verilerinizi asla toplamaz ve görmeyiz. Ses çaldığınızda tilavet, herkese açık Kur\'an ses sunucularından gelir.';

  @override
  String get privacyFullLink =>
      'Gizlilik politikasının tamamı için bu bağlantıyı aç:';

  @override
  String get milestoneReached => 'Yeni bir başarı!';

  @override
  String get milestoneShareHint =>
      'İlerlemeni paylaş, başkalarını da ezberlemeye teşvik et.';

  @override
  String get shareCard => 'Paylaş';

  @override
  String get shareProgress => 'İlerlemeyi paylaş';

  @override
  String get cardStreakCaption => 'Kur\'an ile istikrarlı günler';

  @override
  String get cardAyatCaption => 'Kur\'an-ı Kerim\'den ezberlenen ayetler';

  @override
  String get cardSurahCaption => 'Sure ezberlendi, elhamdülillah';

  @override
  String get cardFooter => 'Rasykh ile ezberliyorum';

  @override
  String get shareMessage => 'Rasykh ile Kur\'an ezberliyorum 🌿';

  @override
  String get todayPlan => 'Bugünün planı';

  @override
  String get todayReviews => 'Tekrar edilecek bölümler';

  @override
  String get todayNewAyat => 'Bugünkü yeni ayetler';

  @override
  String get todayAllReviewed => 'Tamam';

  @override
  String get startReview => 'Tekrara başla';

  @override
  String get hideModeAuto => 'Otomatik';

  @override
  String get hideModeFull => 'Tam';

  @override
  String get hideModeHints => 'İpuçları';

  @override
  String get hideModeHidden => 'Gizli';

  @override
  String get hideHint => 'Ezberden okuyun — görmek için ayete basılı tutun';

  @override
  String get weakJoinsTitle => 'Zayıf geçişler';

  @override
  String get weakJoinsDesc =>
      'Hatırlama oyununda kaçırdığınız geçişler. Ayetin sonunu okuyun, sonrakinin başını hatırlayın, kontrol için dokunun.';

  @override
  String get orderMushaf => 'Mushaf sırası';

  @override
  String get orderJuzAmma => 'Önce Amme cüzü';

  @override
  String get quranTextSize => 'Kur\'an yazı boyutu';

  @override
  String get nightReading => 'Gece okuma';

  @override
  String get nightReadingDesc =>
      'Gece okumak için daha sıcak, yumuşak yazı ve sabit arka plan.';

  @override
  String get backupTitle => 'Yedekleme';

  @override
  String get backupDesc =>
      'İlerlemeniz bu telefonda saklanır, bizim sunucularımızda değil. Yeni telefonda geri yükleyebilmek için bir yedek dosyası kaydedin.';

  @override
  String get exportBackup => 'Yedeği kaydet';

  @override
  String get importBackup => 'Yedeği geri yükle';

  @override
  String get restoreConfirmTitle => 'Bu yedek geri yüklensin mi?';

  @override
  String get restoreConfirmBody =>
      'Bu telefondaki mevcut ilerlemeniz yedekle değiştirilecek.';

  @override
  String get restoreAction => 'Geri yükle';

  @override
  String get backupRestored => 'Yedek geri yüklendi';

  @override
  String get backupInvalid => 'Bu dosya bir Rasykh yedeği değil.';

  @override
  String get audioUnavailable =>
      'Ses şu anda kullanılamıyor. İnternet bağlantınızı kontrol edin — ezberleme çevrimdışı çalışır.';

  @override
  String get knownOpen => 'Bazı sureleri zaten biliyorum';

  @override
  String get knownDesc =>
      'Ezberlediğiniz sureleri işaretleyin. Doğrudan tekrara eklenir ve önümüzdeki günlere yayılır.';

  @override
  String get knownAdd => 'Tekrara ekle';

  @override
  String get knownPart => 'Bu bölümü zaten biliyorum';

  @override
  String get knownAdded => 'Tekrarınıza eklendi';

  @override
  String get undo => 'Geri al';

  @override
  String get juzAmma => 'Amme cüzü';

  @override
  String get randomTest => 'Rastgele test';

  @override
  String get randomTestDesc =>
      'Sonraki ayeti ezberden okuyun, sonra kendiniz kontrol edin.';

  @override
  String get showNext => 'Sonraki ayeti göster';

  @override
  String get iKnewIt => 'Bildim';

  @override
  String get iMissedIt => 'Yanıldım';

  @override
  String testResult(int correct, int total) {
    return '$total sorudan $correct doğru';
  }

  @override
  String get testAgain => 'Yeniden test et';

  @override
  String get repeatAyah => 'Bu ayeti tekrarla';

  @override
  String get stopRepeat => 'Tekrarı durdur';

  @override
  String get stepWord => 'Eksik kelime';

  @override
  String get missingWord => 'Hangi kelime eksik?';

  @override
  String get reminderTitle => 'Günlük hatırlatma';

  @override
  String get reminderDesc => 'Seçtiğiniz saatte sakin bir bildirim.';

  @override
  String get reminderBody =>
      'Kur\'an ile birkaç dakika ezberinizi güçlü tutar.';

  @override
  String get reminderDenied =>
      'Rasykh bildirimleri kapalı. Telefon ayarlarından izin verebilirsiniz.';

  @override
  String get backupSaved => 'Yedek kaydedildi';

  @override
  String get backupSaveFailed =>
      'Yedek kaydedilemedi. Başka bir klasör deneyin.';
}
