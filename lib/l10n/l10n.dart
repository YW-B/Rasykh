import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/quran_repository.dart';
import '../data/surah_names.dart';
import 'app_localizations.dart';

export 'app_localizations.dart';

/// Native language names for the picker, in display order.
const Map<String, String> kLanguageNames = {
  'ar': 'العربية',
  'en': 'English',
  'fr': 'Français',
  'es': 'Español',
  'ur': 'اردو',
  'id': 'Bahasa Indonesia',
  'ms': 'Bahasa Melayu',
  'tr': 'Türkçe',
  'bn': 'বাংলা',
  'fa': 'فارسی',
  'ru': 'Русский',
  'sw': 'Kiswahili',
};

const Set<String> _arabicScript = {'ar', 'ur', 'fa'};

extension L10nX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);

  /// True for languages written in Arabic script (Arabic, Urdu, Persian).
  bool get isArabicScript =>
      _arabicScript.contains(Localizations.localeOf(this).languageCode);
}

/// The user's chosen language; `null` means "follow the device".
class LocaleController extends ValueNotifier<Locale?> {
  static final LocaleController _instance = LocaleController._();
  factory LocaleController() => _instance;
  LocaleController._() : super(null);

  static const _prefsKey = 'app_locale';

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final code = prefs.getString(_prefsKey);
    value = code != null && kLanguageNames.containsKey(code)
        ? Locale(code)
        : null;
  }

  Future<void> setLocale(Locale? locale) async {
    value = locale;
    final prefs = await SharedPreferences.getInstance();
    if (locale == null) {
      await prefs.remove(_prefsKey);
    } else {
      await prefs.setString(_prefsKey, locale.languageCode);
    }
  }

  /// Picks the device language when supported, otherwise English.
  static Locale resolve(Locale? device, Iterable<Locale> supported) {
    for (final l in supported) {
      if (l.languageCode == device?.languageCode) return l;
    }
    return const Locale('en');
  }
}

/// Interface text style that suits the active script. Arabic-script
/// languages get a Naskh face (slightly larger, no letter spacing).
TextStyle uiText(
  BuildContext context, {
  double fontSize = 14,
  FontWeight? fontWeight,
  Color? color,
  double? height,
  double? letterSpacing,
}) {
  if (context.isArabicScript) {
    return GoogleFonts.scheherazadeNew(
      fontSize: fontSize * 1.2,
      fontWeight: fontWeight,
      color: color,
      height: height,
    );
  }
  return GoogleFonts.inter(
    fontSize: fontSize,
    fontWeight: fontWeight,
    color: color,
    height: height,
    letterSpacing: letterSpacing,
  );
}

/// Surah title in the active language: the Arabic name for Arabic-script
/// languages, the transliteration otherwise.
String surahTitle(BuildContext context, Surah surah) => context.isArabicScript
    ? (SurahSearchNames.arabic[surah.number] ?? surah.name)
    : surah.name;

/// Secondary surah line: the English meaning in English, the Arabic name in
/// other Latin/Cyrillic/Bengali languages, nothing for Arabic-script ones.
String surahSubtitle(BuildContext context, Surah surah) {
  final code = Localizations.localeOf(context).languageCode;
  if (code == 'en') return surah.english;
  if (context.isArabicScript) return '';
  return SurahSearchNames.arabic[surah.number] ?? '';
}

/// Localized "Meccan" / "Medinan".
String surahType(BuildContext context, Surah surah) =>
    surah.type == 'Medinan' ? context.l10n.medinan : context.l10n.meccan;
