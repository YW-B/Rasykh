// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appNameCaps => 'RASYKH';

  @override
  String get navLibrary => 'Pustaka';

  @override
  String get navMemorize => 'Hafalan';

  @override
  String get navVoice => 'Suara';

  @override
  String get navProgress => 'Kemajuan';

  @override
  String dayStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count HARI BERTURUT-TURUT',
    );
    return '$_temp0';
  }

  @override
  String get welcomePrefix => 'Selamat datang kembali, ';

  @override
  String get welcomeName => 'Hafiz';

  @override
  String get searchHint => 'Cari surah…';

  @override
  String get noSearchResults =>
      'Tidak ada surah yang cocok dengan pencarian Anda.';

  @override
  String get sectionInProgress => 'Sedang dihafal';

  @override
  String get sectionCompleted => 'Selesai';

  @override
  String get sectionNotStarted => 'Belum dimulai';

  @override
  String get startMemorizing => 'Mulai menghafal';

  @override
  String get pickSurahToBegin => 'Pilih surah di bawah untuk memulai';

  @override
  String continuePosition(int ayah, int part) {
    return 'Ayat $ayah • Bagian $part';
  }

  @override
  String get continueMemorizingCaps => 'LANJUTKAN HAFALAN';

  @override
  String ayatCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ayat',
    );
    return '$_temp0';
  }

  @override
  String ayatWord(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ayat',
    );
    return '$_temp0';
  }

  @override
  String daysWord(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hari',
    );
    return '$_temp0';
  }

  @override
  String surahProgressLine(int memorized, int total, int done, int parts) {
    return '$memorized/$total ayat · $done/$parts bagian';
  }

  @override
  String get meccan => 'Makkiyah';

  @override
  String get medinan => 'Madaniyah';

  @override
  String get mutasawiMethodCaps => 'METODE MUTASAWI';

  @override
  String get chooseSurahToMemorize => 'Pilih surah untuk dihafal';

  @override
  String get mutasawiExplainer =>
      'Setiap bagian dibagi menjadi 3 segmen yang sama untuk muraja\'ah yang terstruktur.';

  @override
  String get linkSection1 => 'Sambungkan segmen 1';

  @override
  String get linkSections12 => 'Sambungkan segmen 1 & 2';

  @override
  String get linkAllSections => 'Sambungkan ketiga segmen';

  @override
  String get chooseAPartCaps => 'PILIH BAGIAN';

  @override
  String partsSummary(int ayat, int parts) {
    return 'Ayat: $ayat · Bagian: $parts (maks. 10 ayat per bagian)';
  }

  @override
  String partN(int n) {
    return 'Bagian $n';
  }

  @override
  String sectionN(int n) {
    return 'Segmen $n';
  }

  @override
  String ayahRange(int start, int end) {
    return 'Ayat $start–$end';
  }

  @override
  String get recallDone => 'Murajaah ✓';

  @override
  String get splitIntoThree => 'dibagi menjadi 3 segmen';

  @override
  String get emptyRange => '(kosong)';

  @override
  String get tarmeezTitle => 'Tarmeez (petunjuk emoji)';

  @override
  String tarmeezPartEmojis(int n) {
    return 'Emoji bagian $n';
  }

  @override
  String get tarmeezCue => 'Petunjuk hafalan';

  @override
  String drillTitle(int section, int ayah) {
    return 'Segmen $section — Ayat $ayah';
  }

  @override
  String get tapHint =>
      'Baca ayatnya, lalu tekan tombol sekali setiap kali membaca';

  @override
  String get linkInstructions =>
      'Bacalah segmen yang sudah selesai secara berurutan dari hafalan untuk menguatkan sambungan antarayat.';

  @override
  String get completeAndContinue => 'Selesai & lanjutkan';

  @override
  String get partComplete => 'Bagian selesai!';

  @override
  String get allSectionsLinked =>
      'Ketiga segmen telah dihafal dan disambungkan.';

  @override
  String get nextPart => 'Bagian berikutnya';

  @override
  String get repeatMutasawi => 'Hafal ulang (Mutasawi)';

  @override
  String get backToSurahs => 'Kembali ke daftar surah';

  @override
  String get startRecallChallenge => 'Mulai tantangan murajaah';

  @override
  String get listenFullSurah => 'Dengarkan surah lengkap';

  @override
  String recallTitle(String surah) {
    return 'Murajaah – $surah';
  }

  @override
  String get stepOrder => 'Urutkan';

  @override
  String get stepNext => 'Ayat berikutnya';

  @override
  String get stepDone => 'Selesai';

  @override
  String get dragToOrder => 'Seret ayat ke urutan yang benar';

  @override
  String get outOfOrder =>
      'Beberapa ayat belum berurutan. Perbaiki dan coba lagi.';

  @override
  String get perfectRecall => 'Hafalan sempurna!';

  @override
  String get checkOrder => 'Periksa urutan';

  @override
  String questionOf(int n, int total) {
    return 'Soal $n dari $total';
  }

  @override
  String get whatComesNext => 'Ayat apa yang datang setelah ini?';

  @override
  String get recallComplete => 'Murajaah selesai!';

  @override
  String get bothGamesDone => 'Semua permainan berhasil diselesaikan.';

  @override
  String get privacyPolicy => 'Kebijakan Privasi';

  @override
  String get yourJourney => 'Perjalanan Anda';

  @override
  String get consistencyKey => 'Konsistensi adalah kunci hafalan.';

  @override
  String get streakStartToday =>
      'Mulailah hari pertama perjalanan hafalan Anda.';

  @override
  String get streakKeepGoing => 'Pertahankan ritme yang diberkahi ini.';

  @override
  String get currentStreak => 'Rangkaian saat ini';

  @override
  String get dailyTargetLabel => 'Target harian';

  @override
  String get totalAyatMemorized => 'Total ayat yang dihafal';

  @override
  String get outOfQuranAyat => 'dari 6.236 ayat Al-Qur\'an';

  @override
  String get ofQuranCaps => 'DARI AL-QUR\'AN';

  @override
  String get needsReview => 'Perlu murajaah';

  @override
  String surahPartLine(String surah, int part) {
    return '$surah – Bagian $part';
  }

  @override
  String get startRecall => 'Mulai murajaah';

  @override
  String get perSurahProgressCaps => 'KEMAJUAN PER SURAH';

  @override
  String get memorizedLabel => 'Dihafal';

  @override
  String get partsCompletedLabel => 'Bagian selesai';

  @override
  String get emptyProgress => 'Mulai hafalan pertama Anda dari tab Pustaka';

  @override
  String surahN(int n) {
    return 'Surah $n';
  }

  @override
  String get supportTitle => 'Dukung Rasykh';

  @override
  String get supportBody =>
      'Aplikasi ini sepenuhnya gratis dan tanpa iklan. Setiap donasi membantu biaya pengembangan dan layanan, serta menjadi sedekah jariyah untuk pembelajaran Al-Qur\'an di seluruh dunia.';

  @override
  String get bankTransfer => 'Transfer bank';

  @override
  String get supportRoadmap =>
      'Rencana ke depan: jika dukungan mencapai tingkat tertentu, insya Allah kami akan menambahkan sinkronisasi cloud antarperangkat, dasbor hafalan, dan fitur lain untuk meningkatkan hafalan dan murajaah Anda.';

  @override
  String copied(String label) {
    return '$label disalin';
  }

  @override
  String get settings => 'Pengaturan';

  @override
  String get language => 'Bahasa';

  @override
  String get deviceLanguage => 'Bahasa perangkat';

  @override
  String get requireRecall => 'Wajibkan murajaah untuk statistik';

  @override
  String get requireRecallDesc =>
      'Hanya hitung bagian yang tantangan murajaahnya sudah selesai.';

  @override
  String get dailyTargetDesc =>
      'Jumlah ayat yang ingin Anda hafal setiap hari.';

  @override
  String get maqamat => 'Maqamat';

  @override
  String get voiceQuiz => 'Kuis suara';

  @override
  String get voiceQuizSoon => 'Kuis suara segera hadir…';

  @override
  String get privacyBody =>
      'Rasykh menyimpan progres hafalanmu di ponselmu. Jika pencadangan Android aktif, ponselmu juga dapat menyimpan salinannya di akun Google-mu. Kami tidak pernah mengumpulkan atau melihat datamu. Saat audio diputar, bacaan dialirkan dari server audio Al-Qur\'an publik.';

  @override
  String get privacyFullLink =>
      'Untuk membaca kebijakan privasi lengkap, buka tautan ini:';

  @override
  String get milestoneReached => 'Pencapaian baru!';

  @override
  String get milestoneShareHint =>
      'Bagikan progresmu dan semangati orang lain untuk menghafal.';

  @override
  String get shareCard => 'Bagikan';

  @override
  String get shareProgress => 'Bagikan progres';

  @override
  String get cardStreakCaption => 'Hari istiqamah bersama Al-Qur\'an';

  @override
  String get cardAyatCaption => 'Ayat Al-Qur\'an yang telah dihafal';

  @override
  String get cardSurahCaption => 'Surah selesai dihafal, alhamdulillah';

  @override
  String get cardFooter => 'Menghafal bersama Rasykh';

  @override
  String get shareMessage => 'Aku sedang menghafal Al-Qur\'an dengan Rasykh 🌿';

  @override
  String get todayPlan => 'Rencana hari ini';

  @override
  String get todayReviews => 'Bagian untuk diulang';

  @override
  String get todayNewAyat => 'Ayat baru hari ini';

  @override
  String get todayAllReviewed => 'Selesai';

  @override
  String get startReview => 'Mulai murajaah';

  @override
  String get hideModeAuto => 'Otomatis';

  @override
  String get hideModeFull => 'Lengkap';

  @override
  String get hideModeHints => 'Petunjuk';

  @override
  String get hideModeHidden => 'Tersembunyi';

  @override
  String get hideHint =>
      'Bacalah dari hafalan — tekan lama ayat untuk mengintip';

  @override
  String get weakJoinsTitle => 'Sambungan lemah';

  @override
  String get weakJoinsDesc =>
      'Sambungan yang salah di permainan mengingat. Baca akhir ayat, ingat awal ayat berikutnya, lalu ketuk untuk memeriksa.';

  @override
  String get orderMushaf => 'Urutan mushaf';

  @override
  String get orderJuzAmma => 'Juz \'Amma dulu';

  @override
  String get quranTextSize => 'Ukuran teks Al-Qur\'an';

  @override
  String get nightReading => 'Mode baca malam';

  @override
  String get nightReadingDesc =>
      'Teks lebih lembut dan latar diam untuk membaca di malam hari.';

  @override
  String get backupTitle => 'Cadangan';

  @override
  String get backupDesc =>
      'Progresmu tersimpan di ponsel ini, bukan di server kami. Simpan file cadangan agar bisa dipulihkan di ponsel baru.';

  @override
  String get exportBackup => 'Simpan cadangan';

  @override
  String get importBackup => 'Pulihkan cadangan';

  @override
  String get restoreConfirmTitle => 'Pulihkan cadangan ini?';

  @override
  String get restoreConfirmBody =>
      'Progresmu saat ini di ponsel ini akan diganti.';

  @override
  String get restoreAction => 'Pulihkan';

  @override
  String get backupRestored => 'Cadangan dipulihkan';

  @override
  String get backupInvalid => 'File ini bukan cadangan Rasykh.';

  @override
  String get audioUnavailable =>
      'Audio tidak tersedia saat ini. Periksa koneksi internet — menghafal tetap bisa offline.';

  @override
  String get knownOpen => 'Saya sudah hafal beberapa surah';

  @override
  String get knownDesc =>
      'Centang surah yang sudah kamu hafal. Surah itu langsung masuk murajaah, dibagi ke hari-hari berikutnya.';

  @override
  String get knownAdd => 'Tambahkan ke murajaah';

  @override
  String get knownPart => 'Saya sudah hafal bagian ini';

  @override
  String get knownAdded => 'Ditambahkan ke murajaah';

  @override
  String get undo => 'Urungkan';

  @override
  String get juzAmma => 'Juz \'Amma';

  @override
  String get randomTest => 'Tes acak';

  @override
  String get randomTestDesc =>
      'Baca ayat berikutnya dari hafalan, lalu periksa sendiri.';

  @override
  String get showNext => 'Tampilkan ayat berikutnya';

  @override
  String get iKnewIt => 'Saya hafal';

  @override
  String get iMissedIt => 'Saya salah';

  @override
  String testResult(int correct, int total) {
    return '$correct dari $total benar';
  }

  @override
  String get testAgain => 'Tes lagi';

  @override
  String get repeatAyah => 'Ulangi ayat ini';

  @override
  String get stopRepeat => 'Berhenti mengulang';

  @override
  String get stepWord => 'Kata yang hilang';

  @override
  String get missingWord => 'Kata apa yang hilang?';

  @override
  String get reminderTitle => 'Pengingat harian';

  @override
  String get reminderDesc => 'Notifikasi tenang pada waktu yang kamu pilih.';

  @override
  String get reminderBody =>
      'Beberapa menit bersama Al-Qur\'an menjaga hafalanmu tetap kuat.';

  @override
  String get reminderDenied =>
      'Notifikasi Rasykh nonaktif. Kamu bisa mengizinkannya di pengaturan ponsel.';

  @override
  String get backupSaved => 'Cadangan tersimpan';

  @override
  String get backupSaveFailed =>
      'Cadangan tidak dapat disimpan. Coba folder lain.';
}
