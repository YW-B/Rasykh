// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malay (`ms`).
class AppLocalizationsMs extends AppLocalizations {
  AppLocalizationsMs([String locale = 'ms']) : super(locale);

  @override
  String get appNameCaps => 'RASYKH';

  @override
  String get navLibrary => 'Pustaka';

  @override
  String get navMemorize => 'Hafazan';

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
  String get welcomePrefix => 'Selamat kembali, ';

  @override
  String get welcomeName => 'Hafiz';

  @override
  String get searchHint => 'Cari surah…';

  @override
  String get noSearchResults => 'Tiada surah yang sepadan dengan carian anda.';

  @override
  String get sectionInProgress => 'Sedang dihafaz';

  @override
  String get sectionCompleted => 'Selesai';

  @override
  String get sectionNotStarted => 'Belum bermula';

  @override
  String get startMemorizing => 'Mula menghafaz';

  @override
  String get pickSurahToBegin => 'Pilih surah di bawah untuk bermula';

  @override
  String continuePosition(int ayah, int part) {
    return 'Ayat $ayah • Bahagian $part';
  }

  @override
  String get continueMemorizingCaps => 'TERUSKAN HAFAZAN';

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
    return '$memorized/$total ayat · $done/$parts bahagian';
  }

  @override
  String get meccan => 'Makkiyah';

  @override
  String get medinan => 'Madaniyah';

  @override
  String get mutasawiMethodCaps => 'KAEDAH MUTASAWI';

  @override
  String get chooseSurahToMemorize => 'Pilih surah untuk dihafaz';

  @override
  String get mutasawiExplainer =>
      'Setiap bahagian dibahagikan kepada 3 segmen yang sama untuk ulang kaji yang tersusun.';

  @override
  String get linkSection1 => 'Sambungkan segmen 1';

  @override
  String get linkSections12 => 'Sambungkan segmen 1 & 2';

  @override
  String get linkAllSections => 'Sambungkan ketiga-tiga segmen';

  @override
  String get chooseAPartCaps => 'PILIH BAHAGIAN';

  @override
  String partsSummary(int ayat, int parts) {
    return 'Ayat: $ayat · Bahagian: $parts (maks. 10 ayat setiap bahagian)';
  }

  @override
  String partN(int n) {
    return 'Bahagian $n';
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
  String get recallDone => 'Ulang kaji ✓';

  @override
  String get splitIntoThree => 'dibahagikan kepada 3 segmen';

  @override
  String get emptyRange => '(kosong)';

  @override
  String get tarmeezTitle => 'Tarmeez (petunjuk emoji)';

  @override
  String tarmeezPartEmojis(int n) {
    return 'Emoji bahagian $n';
  }

  @override
  String get tarmeezCue => 'Petunjuk hafazan';

  @override
  String drillTitle(int section, int ayah) {
    return 'Segmen $section — Ayat $ayah';
  }

  @override
  String get tapHint =>
      'Baca ayat, kemudian tekan butang sekali bagi setiap bacaan';

  @override
  String get linkInstructions =>
      'Bacalah segmen yang telah selesai secara berturutan daripada hafazan untuk menguatkan sambungan antara ayat.';

  @override
  String get completeAndContinue => 'Selesai & teruskan';

  @override
  String get partComplete => 'Bahagian selesai!';

  @override
  String get allSectionsLinked =>
      'Ketiga-tiga segmen telah dihafaz dan disambungkan.';

  @override
  String get nextPart => 'Bahagian seterusnya';

  @override
  String get repeatMutasawi => 'Hafaz semula (Mutasawi)';

  @override
  String get backToSurahs => 'Kembali ke senarai surah';

  @override
  String get startRecallChallenge => 'Mula cabaran ulang kaji';

  @override
  String get listenFullSurah => 'Dengar surah penuh';

  @override
  String recallTitle(String surah) {
    return 'Ulang kaji – $surah';
  }

  @override
  String get stepOrder => 'Susun';

  @override
  String get stepNext => 'Ayat seterusnya';

  @override
  String get stepDone => 'Selesai';

  @override
  String get dragToOrder => 'Seret ayat mengikut susunan yang betul';

  @override
  String get outOfOrder =>
      'Beberapa ayat tidak mengikut susunan. Betulkan dan cuba lagi.';

  @override
  String get perfectRecall => 'Hafazan sempurna!';

  @override
  String get checkOrder => 'Semak susunan';

  @override
  String questionOf(int n, int total) {
    return 'Soalan $n daripada $total';
  }

  @override
  String get whatComesNext => 'Apakah ayat selepas ini?';

  @override
  String get recallComplete => 'Ulang kaji selesai!';

  @override
  String get bothGamesDone => 'Kedua-dua permainan berjaya diselesaikan.';

  @override
  String get privacyPolicy => 'Dasar Privasi';

  @override
  String get yourJourney => 'Perjalanan Anda';

  @override
  String get consistencyKey => 'Konsisten ialah kunci hafazan.';

  @override
  String get streakStartToday =>
      'Mulakan hari pertama perjalanan hafazan anda.';

  @override
  String get streakKeepGoing => 'Teruskan rentak yang diberkati ini.';

  @override
  String get currentStreak => 'Rentetan semasa';

  @override
  String get dailyTargetLabel => 'Sasaran harian';

  @override
  String get totalAyatMemorized => 'Jumlah ayat yang dihafaz';

  @override
  String get outOfQuranAyat => 'daripada 6,236 ayat al-Quran';

  @override
  String get ofQuranCaps => 'DARIPADA AL-QURAN';

  @override
  String get needsReview => 'Perlu ulang kaji';

  @override
  String surahPartLine(String surah, int part) {
    return '$surah – Bahagian $part';
  }

  @override
  String get startRecall => 'Mula ulang kaji';

  @override
  String get perSurahProgressCaps => 'KEMAJUAN SETIAP SURAH';

  @override
  String get memorizedLabel => 'Dihafaz';

  @override
  String get partsCompletedLabel => 'Bahagian selesai';

  @override
  String get emptyProgress => 'Mulakan hafazan pertama anda dari tab Pustaka';

  @override
  String surahN(int n) {
    return 'Surah $n';
  }

  @override
  String get supportTitle => 'Sokong Rasykh';

  @override
  String get supportBody =>
      'Aplikasi ini percuma sepenuhnya dan tanpa iklan. Setiap derma membantu kos pembangunan dan perkhidmatan, serta menjadi sedekah jariah untuk pembelajaran al-Quran di seluruh dunia.';

  @override
  String get bankTransfer => 'Pindahan bank';

  @override
  String get supportRoadmap =>
      'Pelan hadapan: apabila sokongan mencapai tahap tertentu, insya-Allah kami akan menambah penyegerakan awan antara peranti, papan pemuka hafazan dan ciri lain untuk meningkatkan hafazan dan ulang kaji anda.';

  @override
  String copied(String label) {
    return '$label disalin';
  }

  @override
  String get settings => 'Tetapan';

  @override
  String get language => 'Bahasa';

  @override
  String get deviceLanguage => 'Bahasa peranti';

  @override
  String get requireRecall => 'Wajibkan ulang kaji untuk statistik';

  @override
  String get requireRecallDesc =>
      'Hanya kira bahagian yang cabaran ulang kajinya telah selesai.';

  @override
  String get dailyTargetDesc =>
      'Bilangan ayat yang ingin anda hafaz setiap hari.';

  @override
  String get maqamat => 'Maqamat';

  @override
  String get voiceQuiz => 'Kuiz suara';

  @override
  String get voiceQuizSoon => 'Kuiz suara akan datang…';

  @override
  String get privacyBody =>
      'Rasykh menyimpan kemajuan hafazan anda di peranti anda sahaja. Kami tidak mengumpul, menyimpan atau menghantar data peribadi anda ke mana-mana pelayan luar.';

  @override
  String get privacyFullLink =>
      'Untuk membaca dasar privasi penuh, buka pautan ini:';

  @override
  String get milestoneReached => 'Pencapaian baharu!';

  @override
  String get milestoneShareHint =>
      'Kongsi kemajuan anda dan galakkan orang lain menghafal.';

  @override
  String get shareCard => 'Kongsi';

  @override
  String get shareProgress => 'Kongsi kemajuan';

  @override
  String get cardStreakCaption => 'Hari istiqamah bersama al-Quran';

  @override
  String get cardAyatCaption => 'Ayat al-Quran yang telah dihafal';

  @override
  String get cardSurahCaption => 'Surah selesai dihafal, alhamdulillah';

  @override
  String get cardFooter => 'Menghafal bersama Rasykh';

  @override
  String get shareMessage => 'Saya sedang menghafal al-Quran dengan Rasykh 🌿';
}
