// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appNameCaps => 'РАСИХ';

  @override
  String get navLibrary => 'Библиотека';

  @override
  String get navMemorize => 'Заучивание';

  @override
  String get navVoice => 'Голос';

  @override
  String get navProgress => 'Прогресс';

  @override
  String dayStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ДНЯ ПОДРЯД',
      many: '$count ДНЕЙ ПОДРЯД',
      few: '$count ДНЯ ПОДРЯД',
      one: '$count ДЕНЬ ПОДРЯД',
    );
    return '$_temp0';
  }

  @override
  String get welcomePrefix => 'С возвращением, ';

  @override
  String get welcomeName => 'хафиз';

  @override
  String get searchHint => 'Поиск суры…';

  @override
  String get noSearchResults => 'Суры по вашему запросу не найдены.';

  @override
  String get sectionInProgress => 'В процессе';

  @override
  String get sectionCompleted => 'Завершено';

  @override
  String get sectionNotStarted => 'Не начато';

  @override
  String get startMemorizing => 'Начать заучивание';

  @override
  String get pickSurahToBegin => 'Выберите суру ниже, чтобы начать';

  @override
  String continuePosition(int ayah, int part) {
    return 'Аят $ayah • Часть $part';
  }

  @override
  String get continueMemorizingCaps => 'ПРОДОЛЖИТЬ ЗАУЧИВАНИЕ';

  @override
  String ayatCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count аята',
      many: '$count аятов',
      few: '$count аята',
      one: '$count аят',
    );
    return '$_temp0';
  }

  @override
  String ayatWord(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'аята',
      many: 'аятов',
      few: 'аята',
      one: 'аят',
    );
    return '$_temp0';
  }

  @override
  String daysWord(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'дня',
      many: 'дней',
      few: 'дня',
      one: 'день',
    );
    return '$_temp0';
  }

  @override
  String surahProgressLine(int memorized, int total, int done, int parts) {
    return '$memorized/$total аятов · $done/$parts частей';
  }

  @override
  String get meccan => 'Мекканская';

  @override
  String get medinan => 'Мединская';

  @override
  String get mutasawiMethodCaps => 'МЕТОД МУТАСАВИ';

  @override
  String get chooseSurahToMemorize => 'Выберите суру для заучивания';

  @override
  String get mutasawiExplainer =>
      'Каждая часть делится на 3 равных отрезка для последовательного повторения.';

  @override
  String get linkSection1 => 'Связать отрезок 1';

  @override
  String get linkSections12 => 'Связать отрезки 1 и 2';

  @override
  String get linkAllSections => 'Связать все 3 отрезка';

  @override
  String get chooseAPartCaps => 'ВЫБЕРИТЕ ЧАСТЬ';

  @override
  String partsSummary(int ayat, int parts) {
    return 'Аятов: $ayat · Частей: $parts (до 10 аятов в каждой)';
  }

  @override
  String partN(int n) {
    return 'Часть $n';
  }

  @override
  String sectionN(int n) {
    return 'Отрезок $n';
  }

  @override
  String ayahRange(int start, int end) {
    return 'Аяты $start–$end';
  }

  @override
  String get recallDone => 'Повторение ✓';

  @override
  String get splitIntoThree => 'разделены на 3 отрезка';

  @override
  String get emptyRange => '(пусто)';

  @override
  String get tarmeezTitle => 'Тармиз (подсказки-эмодзи)';

  @override
  String tarmeezPartEmojis(int n) {
    return 'Эмодзи части $n';
  }

  @override
  String get tarmeezCue => 'Подсказка';

  @override
  String drillTitle(int section, int ayah) {
    return 'Отрезок $section — Аят $ayah';
  }

  @override
  String get tapHint =>
      'Прочитайте аят и нажимайте кнопку один раз после каждого прочтения';

  @override
  String get linkInstructions =>
      'Прочитайте наизусть завершённые отрезки подряд, чтобы укрепить связь между аятами.';

  @override
  String get completeAndContinue => 'Готово, дальше';

  @override
  String get partComplete => 'Часть завершена!';

  @override
  String get allSectionsLinked => 'Все 3 отрезка выучены и связаны.';

  @override
  String get nextPart => 'Следующая часть';

  @override
  String get repeatMutasawi => 'Выучить заново (мутасави)';

  @override
  String get backToSurahs => 'К списку сур';

  @override
  String get startRecallChallenge => 'Начать проверку памяти';

  @override
  String get listenFullSurah => 'Слушать суру целиком';

  @override
  String recallTitle(String surah) {
    return 'Повторение – $surah';
  }

  @override
  String get stepOrder => 'Порядок';

  @override
  String get stepNext => 'Следующий аят';

  @override
  String get stepDone => 'Готово';

  @override
  String get dragToOrder => 'Перетащите аяты в правильном порядке';

  @override
  String get outOfOrder =>
      'Некоторые аяты не на своих местах. Исправьте и попробуйте снова.';

  @override
  String get perfectRecall => 'Отлично запомнено!';

  @override
  String get checkOrder => 'Проверить порядок';

  @override
  String questionOf(int n, int total) {
    return 'Вопрос $n из $total';
  }

  @override
  String get whatComesNext => 'Какой аят идёт после этого?';

  @override
  String get recallComplete => 'Повторение завершено!';

  @override
  String get bothGamesDone => 'Все игры успешно пройдены.';

  @override
  String get privacyPolicy => 'Политика конфиденциальности';

  @override
  String get yourJourney => 'Ваш путь';

  @override
  String get consistencyKey => 'Постоянство — ключ к хифзу.';

  @override
  String get streakStartToday => 'Начните первый день своего пути хифза.';

  @override
  String get streakKeepGoing => 'Сохраняйте этот благословенный ритм.';

  @override
  String get currentStreak => 'Текущая серия';

  @override
  String get dailyTargetLabel => 'Цель на день';

  @override
  String get totalAyatMemorized => 'Всего выучено аятов';

  @override
  String get outOfQuranAyat => 'из 6236 аятов Корана';

  @override
  String get ofQuranCaps => 'КОРАНА';

  @override
  String get needsReview => 'Нужно повторить';

  @override
  String surahPartLine(String surah, int part) {
    return '$surah – Часть $part';
  }

  @override
  String get startRecall => 'Начать повторение';

  @override
  String get perSurahProgressCaps => 'ПРОГРЕСС ПО СУРАМ';

  @override
  String get memorizedLabel => 'Выучено';

  @override
  String get partsCompletedLabel => 'Завершено частей';

  @override
  String get emptyProgress =>
      'Начните первое заучивание во вкладке «Библиотека»';

  @override
  String surahN(int n) {
    return 'Сура $n';
  }

  @override
  String get supportTitle => 'Поддержать Расих';

  @override
  String get supportBody =>
      'Приложение полностью бесплатное и без рекламы. Любое пожертвование, иншаАллах, пойдёт на разработку и поддержку приложения и станет садака-джария для изучения Корана по всему миру.';

  @override
  String get bankTransfer => 'Банковский перевод';

  @override
  String get supportRoadmap =>
      'Планы: когда поддержка достигнет определённого уровня, иншаАллах, мы добавим облачную синхронизацию между устройствами, панель отслеживания заучивания и другие функции для хифза и повторения.';

  @override
  String copied(String label) {
    return '$label скопировано';
  }

  @override
  String get settings => 'Настройки';

  @override
  String get language => 'Язык';

  @override
  String get deviceLanguage => 'Язык устройства';

  @override
  String get requireRecall => 'Учитывать только с повторением';

  @override
  String get requireRecallDesc =>
      'Учитывать в статистике только части с пройденной проверкой памяти.';

  @override
  String get dailyTargetDesc => 'Сколько аятов вы хотите учить в день.';

  @override
  String get maqamat => 'Макамы';

  @override
  String get voiceQuiz => 'Голосовой тест';

  @override
  String get voiceQuizSoon => 'Голосовой тест скоро…';

  @override
  String get privacyBody =>
      'Rasykh хранит ваш прогресс на вашем телефоне. Если включено резервное копирование Android, телефон может также сохранить копию в вашем аккаунте Google. Мы никогда не собираем и не видим ваши данные. При воспроизведении звука чтение передаётся с общедоступных серверов с аудио Корана.';

  @override
  String get privacyFullLink => 'Полная политика конфиденциальности по ссылке:';

  @override
  String get milestoneReached => 'Новое достижение!';

  @override
  String get milestoneShareHint =>
      'Поделитесь успехами и вдохновите других заучивать.';

  @override
  String get shareCard => 'Поделиться';

  @override
  String get shareProgress => 'Поделиться прогрессом';

  @override
  String get cardStreakCaption => 'Дней постоянства с Кораном';

  @override
  String get cardAyatCaption => 'Аятов Священного Корана выучено';

  @override
  String get cardSurahCaption => 'Сура выучена, альхамдулиллях';

  @override
  String get cardFooter => 'Заучиваю с Rasykh';

  @override
  String get shareMessage => 'Я заучиваю Коран с Rasykh 🌿';

  @override
  String get todayPlan => 'План на сегодня';

  @override
  String get todayReviews => 'Части для повторения';

  @override
  String get todayNewAyat => 'Новые аяты сегодня';

  @override
  String get todayAllReviewed => 'Готово';

  @override
  String get startReview => 'Начать повторение';

  @override
  String get hideModeAuto => 'Авто';

  @override
  String get hideModeFull => 'Полностью';

  @override
  String get hideModeHints => 'Подсказки';

  @override
  String get hideModeHidden => 'Скрыто';

  @override
  String get hideHint =>
      'Читайте по памяти — удерживайте аят, чтобы подсмотреть';

  @override
  String get weakJoinsTitle => 'Слабые связки';

  @override
  String get weakJoinsDesc =>
      'Связки, в которых вы ошиблись в игре на память. Прочитайте конец аята, вспомните начало следующего и нажмите для проверки.';

  @override
  String get orderMushaf => 'Порядок мусхафа';

  @override
  String get orderJuzAmma => 'Сначала джуз Амма';

  @override
  String get quranTextSize => 'Размер текста Корана';

  @override
  String get nightReading => 'Ночное чтение';

  @override
  String get nightReadingDesc =>
      'Более тёплый и мягкий текст и неподвижный фон для чтения ночью.';

  @override
  String get backupTitle => 'Резервная копия';

  @override
  String get backupDesc =>
      'Ваш прогресс хранится на этом телефоне, а не на наших серверах. Сохраните копию, чтобы восстановить его на новом телефоне.';

  @override
  String get exportBackup => 'Сохранить копию';

  @override
  String get importBackup => 'Восстановить копию';

  @override
  String get restoreConfirmTitle => 'Восстановить эту копию?';

  @override
  String get restoreConfirmBody =>
      'Текущий прогресс на этом телефоне будет заменён.';

  @override
  String get restoreAction => 'Восстановить';

  @override
  String get backupRestored => 'Копия восстановлена';

  @override
  String get backupInvalid => 'Этот файл не является копией Rasykh.';

  @override
  String get audioUnavailable =>
      'Аудио сейчас недоступно. Проверьте подключение к интернету — заучивание работает офлайн.';

  @override
  String get knownOpen => 'Я уже знаю некоторые суры';

  @override
  String get knownDesc =>
      'Отметьте суры, которые вы уже выучили. Они сразу попадут в повторение и распределятся на ближайшие дни.';

  @override
  String get knownAdd => 'Добавить в повторение';

  @override
  String get knownPart => 'Я уже знаю эту часть';

  @override
  String get knownAdded => 'Добавлено в повторение';

  @override
  String get undo => 'Отменить';

  @override
  String get juzAmma => 'Джуз Амма';

  @override
  String get randomTest => 'Случайная проверка';

  @override
  String get randomTestDesc =>
      'Прочитайте следующий аят по памяти, затем проверьте себя.';

  @override
  String get showNext => 'Показать следующий аят';

  @override
  String get iKnewIt => 'Знаю';

  @override
  String get iMissedIt => 'Ошибка';

  @override
  String testResult(int correct, int total) {
    return 'Верно: $correct из $total';
  }

  @override
  String get testAgain => 'Проверить ещё раз';

  @override
  String get repeatAyah => 'Повторять этот аят';

  @override
  String get stopRepeat => 'Остановить повтор';

  @override
  String get stepWord => 'Пропущенное слово';

  @override
  String get missingWord => 'Какое слово пропущено?';

  @override
  String get reminderTitle => 'Ежедневное напоминание';

  @override
  String get reminderDesc => 'Ненавязчивое уведомление в выбранное время.';

  @override
  String get reminderBody => 'Несколько минут с Кораном укрепляют заученное.';

  @override
  String get reminderDenied =>
      'Уведомления Rasykh отключены. Их можно разрешить в настройках телефона.';

  @override
  String get backupSaved => 'Копия сохранена';

  @override
  String get backupSaveFailed =>
      'Не удалось сохранить копию. Попробуйте другую папку.';
}
