// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appNameCaps => 'RASYKH';

  @override
  String get navLibrary => 'Biblioteca';

  @override
  String get navMemorize => 'Memorizar';

  @override
  String get navVoice => 'Voz';

  @override
  String get navProgress => 'Progreso';

  @override
  String dayStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'RACHA DE $count DÍAS',
      one: 'RACHA DE 1 DÍA',
    );
    return '$_temp0';
  }

  @override
  String get welcomePrefix => 'Bienvenido de nuevo, ';

  @override
  String get welcomeName => 'Hafiz';

  @override
  String get searchHint => 'Buscar una sura…';

  @override
  String get noSearchResults => 'Ninguna sura coincide con tu búsqueda.';

  @override
  String get sectionInProgress => 'En curso';

  @override
  String get sectionCompleted => 'Completado';

  @override
  String get sectionNotStarted => 'Sin empezar';

  @override
  String get startMemorizing => 'Empezar a memorizar';

  @override
  String get pickSurahToBegin => 'Elige una sura abajo para empezar';

  @override
  String continuePosition(int ayah, int part) {
    return 'Aleya $ayah • Parte $part';
  }

  @override
  String get continueMemorizingCaps => 'CONTINUAR MEMORIZANDO';

  @override
  String ayatCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aleyas',
      one: '1 aleya',
    );
    return '$_temp0';
  }

  @override
  String ayatWord(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'aleyas',
      one: 'aleya',
    );
    return '$_temp0';
  }

  @override
  String daysWord(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'días',
      one: 'día',
    );
    return '$_temp0';
  }

  @override
  String surahProgressLine(int memorized, int total, int done, int parts) {
    return '$memorized/$total aleyas · $done/$parts partes';
  }

  @override
  String get meccan => 'Mecana';

  @override
  String get medinan => 'Medinense';

  @override
  String get mutasawiMethodCaps => 'MÉTODO MUTASAWI';

  @override
  String get chooseSurahToMemorize => 'Elige una sura para memorizar';

  @override
  String get mutasawiExplainer =>
      'Cada parte se divide en 3 secciones iguales para un repaso ordenado.';

  @override
  String get linkSection1 => 'Enlazar la sección 1';

  @override
  String get linkSections12 => 'Enlazar las secciones 1 y 2';

  @override
  String get linkAllSections => 'Enlazar las 3 secciones';

  @override
  String get chooseAPartCaps => 'ELIGE UNA PARTE';

  @override
  String partsSummary(int ayat, int parts) {
    return 'Aleyas: $ayat · Partes: $parts (hasta 10 aleyas cada una)';
  }

  @override
  String partN(int n) {
    return 'Parte $n';
  }

  @override
  String sectionN(int n) {
    return 'Sección $n';
  }

  @override
  String ayahRange(int start, int end) {
    return 'Aleyas $start–$end';
  }

  @override
  String get recallDone => 'Repaso ✓';

  @override
  String get splitIntoThree => 'divididas en 3 secciones';

  @override
  String get emptyRange => '(vacío)';

  @override
  String get tarmeezTitle => 'Tarmeez (pistas con emojis)';

  @override
  String tarmeezPartEmojis(int n) {
    return 'Emojis de la parte $n';
  }

  @override
  String get tarmeezCue => 'Pista de memoria';

  @override
  String drillTitle(int section, int ayah) {
    return 'Sección $section — Aleya $ayah';
  }

  @override
  String get tapHint =>
      'Lee la aleya y pulsa el botón una vez por cada lectura';

  @override
  String get linkInstructions =>
      'Recita de memoria las secciones completadas seguidas para reforzar la unión entre las aleyas.';

  @override
  String get completeAndContinue => 'Completar y continuar';

  @override
  String get partComplete => '¡Parte completada!';

  @override
  String get allSectionsLinked => 'Las 3 secciones memorizadas y enlazadas.';

  @override
  String get nextPart => 'Siguiente parte';

  @override
  String get repeatMutasawi => 'Memorizar de nuevo (Mutasawi)';

  @override
  String get backToSurahs => 'Volver a las suras';

  @override
  String get startRecallChallenge => 'Empezar el reto de repaso';

  @override
  String get listenFullSurah => 'Escuchar la sura completa';

  @override
  String recallTitle(String surah) {
    return 'Repaso – $surah';
  }

  @override
  String get stepOrder => 'Ordenar';

  @override
  String get stepNext => 'Siguiente aleya';

  @override
  String get stepDone => 'Hecho';

  @override
  String get dragToOrder => 'Arrastra las aleyas al orden correcto';

  @override
  String get outOfOrder =>
      'Algunas aleyas no están en orden. Ajústalas e inténtalo de nuevo.';

  @override
  String get perfectRecall => '¡Repaso perfecto!';

  @override
  String get checkOrder => 'Comprobar el orden';

  @override
  String questionOf(int n, int total) {
    return 'Pregunta $n de $total';
  }

  @override
  String get whatComesNext => '¿Qué aleya viene después de esta?';

  @override
  String get recallComplete => '¡Repaso completado!';

  @override
  String get bothGamesDone => 'Todos los juegos completados con éxito.';

  @override
  String get privacyPolicy => 'Política de privacidad';

  @override
  String get yourJourney => 'Tu camino';

  @override
  String get consistencyKey => 'La constancia es la clave del hifz.';

  @override
  String get streakStartToday => 'Empieza el primer día de tu camino de hifz.';

  @override
  String get streakKeepGoing => 'Mantén este ritmo bendito.';

  @override
  String get currentStreak => 'Racha actual';

  @override
  String get dailyTargetLabel => 'Meta diaria';

  @override
  String get totalAyatMemorized => 'Total de aleyas memorizadas';

  @override
  String get outOfQuranAyat => 'de las 6.236 aleyas del Corán';

  @override
  String get ofQuranCaps => 'DEL CORÁN';

  @override
  String get needsReview => 'Necesita repaso';

  @override
  String surahPartLine(String surah, int part) {
    return '$surah – Parte $part';
  }

  @override
  String get startRecall => 'Empezar el repaso';

  @override
  String get perSurahProgressCaps => 'PROGRESO POR SURA';

  @override
  String get memorizedLabel => 'Memorizado';

  @override
  String get partsCompletedLabel => 'Partes completadas';

  @override
  String get emptyProgress =>
      'Empieza tu primera memorización desde la pestaña Biblioteca';

  @override
  String surahN(int n) {
    return 'Sura $n';
  }

  @override
  String get supportTitle => 'Apoya Rasykh';

  @override
  String get supportBody =>
      'La aplicación es totalmente gratuita y sin anuncios. Cualquier donación ayuda a cubrir los costes de desarrollo y servicio, y es una sadaqa yariya que apoya el aprendizaje del Corán en todo el mundo.';

  @override
  String get bankTransfer => 'Transferencia bancaria';

  @override
  String get supportRoadmap =>
      'Hoja de ruta: cuando el apoyo alcance cierto nivel, añadiremos, si Dios quiere, sincronización en la nube entre dispositivos, un panel de seguimiento y más funciones para mejorar tu hifz y tus repasos.';

  @override
  String copied(String label) {
    return '$label copiado';
  }

  @override
  String get settings => 'Ajustes';

  @override
  String get language => 'Idioma';

  @override
  String get deviceLanguage => 'Idioma del dispositivo';

  @override
  String get requireRecall => 'Exigir repaso para las estadísticas';

  @override
  String get requireRecallDesc =>
      'Contar en tus estadísticas solo las partes con el reto de repaso completado.';

  @override
  String get dailyTargetDesc =>
      'Número de aleyas que quieres memorizar cada día.';

  @override
  String get maqamat => 'Maqamat';

  @override
  String get voiceQuiz => 'Prueba de voz';

  @override
  String get voiceQuizSoon => 'La prueba de voz llegará pronto…';

  @override
  String get privacyBody =>
      'Rasykh guarda tu progreso en tu teléfono. Si tienes activada la copia de seguridad de Android, tu teléfono también puede guardar una copia en tu cuenta de Google. Nunca recopilamos ni vemos tus datos. Al reproducir audio, la recitación se transmite desde servidores públicos de audio del Corán.';

  @override
  String get privacyFullLink =>
      'Para leer la política de privacidad completa, abre este enlace:';

  @override
  String get milestoneReached => '¡Nuevo logro!';

  @override
  String get milestoneShareHint =>
      'Comparte tu progreso y anima a otros a memorizar.';

  @override
  String get shareCard => 'Compartir';

  @override
  String get shareProgress => 'Compartir progreso';

  @override
  String get cardStreakCaption => 'Días de constancia con el Corán';

  @override
  String get cardAyatCaption => 'Aleyas memorizadas del Sagrado Corán';

  @override
  String get cardSurahCaption => 'Sura memorizada, alhamdulillah';

  @override
  String get cardFooter => 'Memorizando con Rasykh';

  @override
  String get shareMessage => 'Estoy memorizando el Corán con Rasykh 🌿';

  @override
  String get todayPlan => 'Plan de hoy';

  @override
  String get todayReviews => 'Partes por repasar';

  @override
  String get todayNewAyat => 'Aleyas nuevas hoy';

  @override
  String get todayAllReviewed => 'Listo';

  @override
  String get startReview => 'Empezar repaso';

  @override
  String get hideModeAuto => 'Auto';

  @override
  String get hideModeFull => 'Completa';

  @override
  String get hideModeHints => 'Pistas';

  @override
  String get hideModeHidden => 'Oculta';

  @override
  String get hideHint =>
      'Recita de memoria — mantén pulsada la aleya para verla';

  @override
  String get weakJoinsTitle => 'Uniones débiles';

  @override
  String get weakJoinsDesc =>
      'Uniones que fallaste en el juego de memoria. Lee el final de la aleya, recuerda cómo empieza la siguiente y toca para comprobar.';

  @override
  String get orderMushaf => 'Orden del Mushaf';

  @override
  String get orderJuzAmma => 'Primero Juz \'Amma';

  @override
  String get quranTextSize => 'Tamaño del texto coránico';

  @override
  String get nightReading => 'Lectura nocturna';

  @override
  String get nightReadingDesc =>
      'Texto más cálido y suave y fondo quieto para leer de noche.';

  @override
  String get backupTitle => 'Copia de seguridad';

  @override
  String get backupDesc =>
      'Tu progreso se guarda en este teléfono, no en nuestros servidores. Guarda una copia para poder restaurarlo en un teléfono nuevo.';

  @override
  String get exportBackup => 'Guardar copia';

  @override
  String get importBackup => 'Restaurar copia';

  @override
  String get restoreConfirmTitle => '¿Restaurar esta copia?';

  @override
  String get restoreConfirmBody =>
      'Tu progreso actual en este teléfono se reemplazará.';

  @override
  String get restoreAction => 'Restaurar';

  @override
  String get backupRestored => 'Copia restaurada';

  @override
  String get backupInvalid => 'Este archivo no es una copia de Rasykh.';

  @override
  String get audioUnavailable =>
      'El audio no está disponible ahora. Revisa tu conexión — memorizar funciona sin internet.';

  @override
  String get knownOpen => 'Ya me sé algunas suras';

  @override
  String get knownDesc =>
      'Marca las suras que ya has memorizado. Pasan directamente a tu repaso, repartidas en los próximos días.';

  @override
  String get knownAdd => 'Añadir al repaso';

  @override
  String get knownPart => 'Ya me sé esta parte';

  @override
  String get knownAdded => 'Añadido a tu repaso';

  @override
  String get undo => 'Deshacer';

  @override
  String get juzAmma => 'Juz \'Amma';

  @override
  String get randomTest => 'Prueba aleatoria';

  @override
  String get randomTestDesc =>
      'Recita de memoria la aleya siguiente y luego compruébalo.';

  @override
  String get showNext => 'Mostrar la aleya siguiente';

  @override
  String get iKnewIt => 'La sabía';

  @override
  String get iMissedIt => 'Me equivoqué';

  @override
  String testResult(int correct, int total) {
    return '$correct de $total correctas';
  }

  @override
  String get testAgain => 'Otra prueba';

  @override
  String get repeatAyah => 'Repetir esta aleya';

  @override
  String get stopRepeat => 'Dejar de repetir';

  @override
  String get stepWord => 'Palabra que falta';

  @override
  String get missingWord => '¿Qué palabra falta?';

  @override
  String get reminderTitle => 'Recordatorio diario';

  @override
  String get reminderDesc => 'Una notificación discreta a la hora que elijas.';

  @override
  String get reminderBody =>
      'Unos minutos con el Corán mantienen firme tu memorización.';

  @override
  String get reminderDenied =>
      'Las notificaciones están desactivadas para Rasykh. Puedes permitirlas en los ajustes del teléfono.';

  @override
  String get backupSaved => 'Copia guardada';

  @override
  String get backupSaveFailed =>
      'No se pudo guardar la copia. Prueba con otra carpeta.';
}
