// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appNameCaps => 'RASYKH';

  @override
  String get navLibrary => 'Bibliothèque';

  @override
  String get navMemorize => 'Mémoriser';

  @override
  String get navVoice => 'Voix';

  @override
  String get navProgress => 'Progrès';

  @override
  String dayStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count JOURS D\'AFFILÉE',
      one: '1 JOUR D\'AFFILÉE',
      zero: '0 JOUR D\'AFFILÉE',
    );
    return '$_temp0';
  }

  @override
  String get welcomePrefix => 'Bon retour, ';

  @override
  String get welcomeName => 'Hafiz';

  @override
  String get searchHint => 'Rechercher une sourate…';

  @override
  String get noSearchResults =>
      'Aucune sourate ne correspond à votre recherche.';

  @override
  String get sectionInProgress => 'En cours';

  @override
  String get sectionCompleted => 'Terminé';

  @override
  String get sectionNotStarted => 'Pas commencé';

  @override
  String get startMemorizing => 'Commencer la mémorisation';

  @override
  String get pickSurahToBegin =>
      'Choisissez une sourate ci-dessous pour commencer';

  @override
  String continuePosition(int ayah, int part) {
    return 'Verset $ayah • Partie $part';
  }

  @override
  String get continueMemorizingCaps => 'CONTINUER LA MÉMORISATION';

  @override
  String ayatCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count versets',
      one: '1 verset',
      zero: '0 verset',
    );
    return '$_temp0';
  }

  @override
  String ayatWord(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'versets',
      one: 'verset',
      zero: 'verset',
    );
    return '$_temp0';
  }

  @override
  String daysWord(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'jours',
      one: 'jour',
      zero: 'jour',
    );
    return '$_temp0';
  }

  @override
  String surahProgressLine(int memorized, int total, int done, int parts) {
    return '$memorized/$total versets · $done/$parts parties';
  }

  @override
  String get meccan => 'Mecquoise';

  @override
  String get medinan => 'Médinoise';

  @override
  String get mutasawiMethodCaps => 'MÉTHODE MUTASAWI';

  @override
  String get chooseSurahToMemorize => 'Choisissez une sourate à mémoriser';

  @override
  String get mutasawiExplainer =>
      'Chaque partie est divisée en 3 sections égales pour une révision structurée.';

  @override
  String get linkSection1 => 'Relier la section 1';

  @override
  String get linkSections12 => 'Relier les sections 1 et 2';

  @override
  String get linkAllSections => 'Relier les 3 sections';

  @override
  String get chooseAPartCaps => 'CHOISISSEZ UNE PARTIE';

  @override
  String partsSummary(int ayat, int parts) {
    return 'Versets : $ayat · Parties : $parts (jusqu\'à 10 versets chacune)';
  }

  @override
  String partN(int n) {
    return 'Partie $n';
  }

  @override
  String sectionN(int n) {
    return 'Section $n';
  }

  @override
  String ayahRange(int start, int end) {
    return 'Versets $start–$end';
  }

  @override
  String get recallDone => 'Rappel ✓';

  @override
  String get splitIntoThree => 'répartis en 3 sections';

  @override
  String get emptyRange => '(vide)';

  @override
  String get tarmeezTitle => 'Tarmeez (repères emoji)';

  @override
  String tarmeezPartEmojis(int n) {
    return 'Emojis de la partie $n';
  }

  @override
  String get tarmeezCue => 'Repère mémoire';

  @override
  String drillTitle(int section, int ayah) {
    return 'Section $section — Verset $ayah';
  }

  @override
  String get tapHint =>
      'Lisez le verset, puis appuyez une fois sur le bouton à chaque lecture';

  @override
  String get linkInstructions =>
      'Récitez de mémoire les sections terminées à la suite pour renforcer les liens entre les versets.';

  @override
  String get completeAndContinue => 'Terminer et continuer';

  @override
  String get partComplete => 'Partie terminée !';

  @override
  String get allSectionsLinked => 'Les 3 sections sont mémorisées et reliées.';

  @override
  String get nextPart => 'Partie suivante';

  @override
  String get repeatMutasawi => 'Mémoriser à nouveau (Mutasawi)';

  @override
  String get backToSurahs => 'Retour aux sourates';

  @override
  String get startRecallChallenge => 'Lancer le défi de rappel';

  @override
  String get listenFullSurah => 'Écouter la sourate entière';

  @override
  String recallTitle(String surah) {
    return 'Rappel – $surah';
  }

  @override
  String get stepOrder => 'Ordonner';

  @override
  String get stepNext => 'Verset suivant';

  @override
  String get stepDone => 'Terminé';

  @override
  String get dragToOrder => 'Faites glisser les versets dans le bon ordre';

  @override
  String get outOfOrder =>
      'Certains versets ne sont pas dans l\'ordre. Ajustez et réessayez.';

  @override
  String get perfectRecall => 'Rappel parfait !';

  @override
  String get checkOrder => 'Vérifier l\'ordre';

  @override
  String questionOf(int n, int total) {
    return 'Question $n sur $total';
  }

  @override
  String get whatComesNext => 'Quel verset vient après celui-ci ?';

  @override
  String get recallComplete => 'Rappel terminé !';

  @override
  String get bothGamesDone => 'Tous les jeux sont terminés avec succès.';

  @override
  String get privacyPolicy => 'Politique de confidentialité';

  @override
  String get yourJourney => 'Votre parcours';

  @override
  String get consistencyKey => 'La régularité est la clé du hifz.';

  @override
  String get streakStartToday =>
      'Commencez le premier jour de votre parcours de hifz.';

  @override
  String get streakKeepGoing => 'Gardez ce rythme béni.';

  @override
  String get currentStreak => 'Série actuelle';

  @override
  String get dailyTargetLabel => 'Objectif quotidien';

  @override
  String get totalAyatMemorized => 'Total des versets mémorisés';

  @override
  String get outOfQuranAyat => 'sur les 6 236 versets du Coran';

  @override
  String get ofQuranCaps => 'DU CORAN';

  @override
  String get needsReview => 'À réviser';

  @override
  String surahPartLine(String surah, int part) {
    return '$surah – Partie $part';
  }

  @override
  String get startRecall => 'Commencer le rappel';

  @override
  String get perSurahProgressCaps => 'PROGRÈS PAR SOURATE';

  @override
  String get memorizedLabel => 'Mémorisé';

  @override
  String get partsCompletedLabel => 'Parties terminées';

  @override
  String get emptyProgress =>
      'Commencez votre première mémorisation depuis l\'onglet Bibliothèque';

  @override
  String surahN(int n) {
    return 'Sourate $n';
  }

  @override
  String get supportTitle => 'Soutenir Rasykh';

  @override
  String get supportBody =>
      'L\'application est entièrement gratuite et sans publicité. Tout don aide à couvrir les coûts de développement et de fonctionnement, et constitue une sadaqa jariya au service de l\'apprentissage du Coran dans le monde.';

  @override
  String get bankTransfer => 'Virement bancaire';

  @override
  String get supportRoadmap =>
      'Feuille de route : lorsque le soutien atteindra un certain seuil, nous ajouterons, si Dieu le veut, la synchronisation entre appareils, un tableau de bord de mémorisation et d\'autres fonctionnalités pour améliorer votre hifz et vos révisions.';

  @override
  String copied(String label) {
    return '$label copié';
  }

  @override
  String get settings => 'Paramètres';

  @override
  String get language => 'Langue';

  @override
  String get deviceLanguage => 'Langue de l\'appareil';

  @override
  String get requireRecall => 'Exiger le rappel pour les statistiques';

  @override
  String get requireRecallDesc =>
      'Ne compter dans vos statistiques que les parties dont le défi de rappel est terminé.';

  @override
  String get dailyTargetDesc =>
      'Nombre de versets que vous visez à mémoriser chaque jour.';

  @override
  String get maqamat => 'Maqâmât';

  @override
  String get voiceQuiz => 'Quiz vocal';

  @override
  String get voiceQuizSoon => 'Quiz vocal bientôt disponible…';

  @override
  String get privacyBody =>
      'Rasykh conserve votre progression sur votre téléphone. Si la sauvegarde d\'Android est activée, votre téléphone peut aussi en garder une copie dans votre compte Google. Nous ne collectons ni ne voyons jamais vos données. Quand vous lancez l\'audio, la récitation est diffusée depuis des serveurs publics de récitation du Coran.';

  @override
  String get privacyFullLink =>
      'Pour lire la politique de confidentialité complète, ouvrez ce lien :';

  @override
  String get milestoneReached => 'Nouveau palier atteint !';

  @override
  String get milestoneShareHint =>
      'Partagez vos progrès et encouragez les autres à mémoriser.';

  @override
  String get shareCard => 'Partager';

  @override
  String get shareProgress => 'Partager mes progrès';

  @override
  String get cardStreakCaption => 'Jours de constance avec le Coran';

  @override
  String get cardAyatCaption => 'Versets mémorisés du Saint Coran';

  @override
  String get cardSurahCaption => 'Sourate mémorisée, alhamdulillah';

  @override
  String get cardFooter => 'Je mémorise avec Rasykh';

  @override
  String get shareMessage => 'Je mémorise le Coran avec Rasykh 🌿';

  @override
  String get todayPlan => 'Programme du jour';

  @override
  String get todayReviews => 'Parties à réviser';

  @override
  String get todayNewAyat => 'Nouveaux versets aujourd\'hui';

  @override
  String get todayAllReviewed => 'Terminé';

  @override
  String get startReview => 'Commencer la révision';

  @override
  String get hideModeAuto => 'Auto';

  @override
  String get hideModeFull => 'Complet';

  @override
  String get hideModeHints => 'Indices';

  @override
  String get hideModeHidden => 'Masqué';

  @override
  String get hideHint =>
      'Récitez de mémoire — appuyez longuement sur le verset pour le voir';

  @override
  String get weakJoinsTitle => 'Liaisons fragiles';

  @override
  String get weakJoinsDesc =>
      'Liaisons manquées dans le jeu de rappel. Lisez la fin du verset, rappelez-vous le début du suivant, puis touchez pour vérifier.';

  @override
  String get orderMushaf => 'Ordre du Mushaf';

  @override
  String get orderJuzAmma => 'Juz \'Amma d\'abord';

  @override
  String get quranTextSize => 'Taille du texte coranique';

  @override
  String get nightReading => 'Lecture de nuit';

  @override
  String get nightReadingDesc =>
      'Texte plus doux et fond immobile pour lire la nuit.';

  @override
  String get backupTitle => 'Sauvegarde';

  @override
  String get backupDesc =>
      'Votre progression est conservée sur ce téléphone, pas sur nos serveurs. Enregistrez une sauvegarde pour pouvoir la restaurer sur un nouveau téléphone.';

  @override
  String get exportBackup => 'Sauvegarder';

  @override
  String get importBackup => 'Restaurer';

  @override
  String get restoreConfirmTitle => 'Restaurer cette sauvegarde ?';

  @override
  String get restoreConfirmBody =>
      'Votre progression actuelle sur ce téléphone sera remplacée.';

  @override
  String get restoreAction => 'Restaurer';

  @override
  String get backupRestored => 'Sauvegarde restaurée';

  @override
  String get backupInvalid => 'Ce fichier n\'est pas une sauvegarde Rasykh.';

  @override
  String get audioUnavailable =>
      'Audio indisponible pour le moment. Vérifiez votre connexion — la mémorisation fonctionne hors ligne.';

  @override
  String get knownOpen => 'Je connais déjà des sourates';

  @override
  String get knownDesc =>
      'Cochez les sourates que vous avez déjà mémorisées. Elles passent directement en révision, réparties sur les prochains jours.';

  @override
  String get knownAdd => 'Ajouter à la révision';

  @override
  String get knownPart => 'Je connais déjà cette partie';

  @override
  String get knownAdded => 'Ajouté à votre révision';

  @override
  String get undo => 'Annuler';

  @override
  String get juzAmma => 'Juz \'Amma';

  @override
  String get randomTest => 'Test aléatoire';

  @override
  String get randomTestDesc =>
      'Récitez de mémoire le verset suivant, puis vérifiez.';

  @override
  String get showNext => 'Afficher le verset suivant';

  @override
  String get iKnewIt => 'Je le savais';

  @override
  String get iMissedIt => 'Je me suis trompé';

  @override
  String testResult(int correct, int total) {
    return '$correct sur $total corrects';
  }

  @override
  String get testAgain => 'Refaire un test';

  @override
  String get repeatAyah => 'Répéter ce verset';

  @override
  String get stopRepeat => 'Arrêter la répétition';

  @override
  String get stepWord => 'Mot manquant';

  @override
  String get missingWord => 'Quel mot manque ?';

  @override
  String get reminderTitle => 'Rappel quotidien';

  @override
  String get reminderDesc =>
      'Une notification discrète à l\'heure de votre choix.';

  @override
  String get reminderBody =>
      'Quelques minutes avec le Coran entretiennent votre mémorisation.';

  @override
  String get reminderDenied =>
      'Les notifications sont désactivées pour Rasykh. Vous pouvez les autoriser dans les réglages du téléphone.';

  @override
  String get backupSaved => 'Sauvegarde enregistrée';

  @override
  String get backupSaveFailed =>
      'La sauvegarde n\'a pas pu être enregistrée. Essayez un autre dossier.';
}
