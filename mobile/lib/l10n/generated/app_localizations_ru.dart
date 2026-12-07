// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Diabetes Companion';

  @override
  String get safetyBoundary =>
      'Приложение хранит то, что вы записываете. Оно не ставит диагноз, не назначает лечение и не советует менять дозу. Решения и целевые значения обсуждайте со своей медицинской командой.';

  @override
  String get continueAction => 'Далее';

  @override
  String get backAction => 'Назад';

  @override
  String get saveAction => 'Сохранить';

  @override
  String get cancelAction => 'Отмена';

  @override
  String get deleteAction => 'Удалить';

  @override
  String get editAction => 'Изменить';

  @override
  String get closeAction => 'Закрыть';

  @override
  String get optional => 'Необязательно';

  @override
  String get notes => 'Заметки';

  @override
  String get requiredField => 'Это поле нужно заполнить.';

  @override
  String get enterANumber => 'Введите число.';

  @override
  String get savedMessage => 'Сохранено на этом устройстве.';

  @override
  String get somethingWentWrong =>
      'Не удалось сохранить. Остальные записи не изменились.';

  @override
  String stepProgress(int current, int total) {
    return 'Шаг $current из $total';
  }

  @override
  String get tabHome => 'Главная';

  @override
  String get tabGlucose => 'Глюкоза';

  @override
  String get tabInsulin => 'Инсулин';

  @override
  String get tabInsights => 'Обзор';

  @override
  String get tabProfile => 'Профиль';

  @override
  String get onboardingWelcomeTitle => 'Спокойный дневник';

  @override
  String get onboardingWelcomeBody =>
      'Записывайте глюкозу, инсулин, еду и кетоны в одном месте. Аккаунт не нужен, и без сети тоже можно.';

  @override
  String get languageTitle => 'Язык';

  @override
  String get languageBody => 'Позже язык можно сменить в профиле.';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageRussian => 'Русский';

  @override
  String get languageSpanish => 'Español';

  @override
  String get languageUkrainian => 'Українська';

  @override
  String get unitTitle => 'Единица глюкозы';

  @override
  String get unitBody =>
      'Новая запись хранит ту единицу, в которой вы её ввели. Смена единицы меняет только показ и не переписывает историю.';

  @override
  String get unitMmol => 'ммоль/л';

  @override
  String get unitMgdl => 'мг/дл';

  @override
  String get modeTitle => 'Для какого контекста этот дневник?';

  @override
  String get modeBody =>
      'От этого зависит ежедневный сценарий. Это не диагноз.';

  @override
  String get modeType1 => 'Диабет 1 типа';

  @override
  String get modeType2 => 'Диабет 2 типа';

  @override
  String get modeGestational => 'Гестационный диабет';

  @override
  String get modeOther => 'Другой диабет на инсулине';

  @override
  String get modeGestationalNote =>
      'Режим гестационного диабета добавляет расписание измерений, которое можно править. Универсальный клинический протокол не подставляется. Впишите время и цели, которые дала ваша медицинская команда.';

  @override
  String get nameTitle => 'Как к вам обращаться?';

  @override
  String get nameBody =>
      'Имя необязательно. Оно остаётся на этом устройстве, пока вы сами не создадите аккаунт.';

  @override
  String get nameHint => 'Имя';

  @override
  String get finishTitle => 'Можно записывать';

  @override
  String get finishBody =>
      'Записи работают без сети. Аккаунт нужен только для синхронизации, и его можно не создавать.';

  @override
  String get guestModeNote => 'Продолжить без аккаунта';

  @override
  String get profileTitle => 'Профиль';

  @override
  String get displayName => 'Имя';

  @override
  String get diabetesContext => 'Контекст диабета';

  @override
  String get glucoseUnit => 'Единица глюкозы';

  @override
  String get appearance => 'Оформление';

  @override
  String get themeSystem => 'Как на устройстве';

  @override
  String get themeLight => 'Светлая';

  @override
  String get themeDark => 'Тёмная';

  @override
  String get language => 'Язык';

  @override
  String get deleteLocalData => 'Удалить данные на этом устройстве';

  @override
  String get deleteLocalDataTitle => 'Удалить местный дневник?';

  @override
  String get deleteLocalDataBody =>
      'Будут удалены профиль и все значения глюкозы, дозы, приёмы пищи, кетоны, напоминания и целевые диапазоны на этом устройстве. Здесь это нельзя отменить.';

  @override
  String get insulinDoseUnit => 'Единица дозы инсулина';

  @override
  String get insulinDoseUnitHint =>
      'Это подпись, которую выбираете вы, обычно МЕ. Приложение не рассчитывает дозу.';

  @override
  String get account => 'Аккаунт';

  @override
  String get privacy => 'Конфиденциальность';

  @override
  String get signedOutLocal => 'Хранится только на этом устройстве';

  @override
  String get homeEmptyTitle => 'Сегодня записей нет';

  @override
  String get homeEmptyBody => 'Здесь появится глюкоза, доза, еда или кетоны.';

  @override
  String get glucoseEmptyTitle => 'Записей глюкозы пока нет';

  @override
  String get glucoseEmptyBody =>
      'Добавьте значение, время и контекст. Одно измерение — это запись, а не диагноз.';

  @override
  String get insulinEmptyTitle => 'Инсулин ещё не записан';

  @override
  String get insulinEmptyBody =>
      'Сохраните названия инсулина, которыми пользуетесь, и записывайте дозу, когда вводите её. Напоминание — только подсказка.';

  @override
  String get insightsEmptyTitle => 'Для сводки пока мало данных';

  @override
  String get insightsEmptyBody =>
      'Сводка описывает записи за выбранные даты. Она не рекомендует менять лечение.';

  @override
  String get addGlucose => 'Добавить глюкозу';

  @override
  String get glucoseValue => 'Значение глюкозы';

  @override
  String get glucoseWhen => 'Дата и время';

  @override
  String get glucoseContext => 'Контекст';

  @override
  String get contextFasting => 'Натощак';

  @override
  String get contextBeforeMeal => 'До еды';

  @override
  String get contextAfterMeal => 'После еды';

  @override
  String get contextBedtime => 'Перед сном';

  @override
  String get contextCustom => 'Свой вариант';

  @override
  String get customContextLabel => 'Своя подпись';

  @override
  String get glucoseHistory => 'История';

  @override
  String get filterAll => 'Все контексты';

  @override
  String get editGlucose => 'Изменить глюкозу';

  @override
  String get deleteGlucoseTitle => 'Удалить эту запись?';

  @override
  String get deleteRecordBody =>
      'Запись исчезнет из дневника. Если вы вошли в аккаунт, синхронизация может передать это удаление.';

  @override
  String valueOutOfRange(String min, String max, String unit) {
    return 'Введите значение от $min до $max $unit. Так отсекаются опечатки. Это не целевой диапазон.';
  }

  @override
  String get futureTimeError =>
      'Время не может быть больше чем на пять минут впереди.';

  @override
  String get linkedMeal => 'Связанный приём пищи';

  @override
  String get noMealLink => 'Без приёма пищи';

  @override
  String recordedUnit(String unit) {
    return 'Введено в $unit';
  }

  @override
  String get addInsulin => 'Добавить инсулин';

  @override
  String get insulinTypes => 'Названия инсулина';

  @override
  String get insulinReminders => 'Напоминания';

  @override
  String get doseHistory => 'История доз';

  @override
  String get insulinName => 'Название';

  @override
  String get insulinCategory => 'Категория';

  @override
  String get insulinDose => 'Доза';

  @override
  String get doseUnit => 'Единица';

  @override
  String get injectionSite => 'Место инъекции';

  @override
  String get addType => 'Добавить название инсулина';

  @override
  String get editType => 'Изменить название инсулина';

  @override
  String get typeNameRequired =>
      'Введите название, которое хотите видеть в дневнике.';

  @override
  String get reminderTitleLabel => 'Название напоминания';

  @override
  String get reminderTime => 'Время';

  @override
  String get reminderDays => 'Дни';

  @override
  String get reminderEnabled => 'Включено';

  @override
  String get reminderPaused => 'Пауза';

  @override
  String get reminderPromptNote =>
      'Это подсказка, которую создали вы. Она не означает, что доза введена, и не является указанием дозы.';

  @override
  String get acknowledgeReminder => 'Отметить как просмотренное';

  @override
  String get acknowledgedToday => 'Просмотрено сегодня';

  @override
  String get plannedReminder => 'Запланированная подсказка';

  @override
  String get recordedDose => 'Записанная доза';

  @override
  String get doseOutOfRange =>
      'Введите дозу больше 0 и не больше 300. Это проверка ввода, а не рекомендованная доза.';

  @override
  String get noTypesYet =>
      'Сначала добавьте название инсулина, затем записывайте дозу.';

  @override
  String get pickAtLeastOneDay => 'Выберите хотя бы один день.';

  @override
  String get dayMon => 'Пн';

  @override
  String get dayTue => 'Вт';

  @override
  String get dayWed => 'Ср';

  @override
  String get dayThu => 'Чт';

  @override
  String get dayFri => 'Пт';

  @override
  String get daySat => 'Сб';

  @override
  String get daySun => 'Вс';

  @override
  String get meals => 'Еда';

  @override
  String get addMeal => 'Добавить еду';

  @override
  String get editMeal => 'Изменить еду';

  @override
  String get mealLabel => 'Приём пищи';

  @override
  String get mealFoods => 'Продукты';

  @override
  String get mealCarbs => 'Углеводы, граммы';

  @override
  String get mealEmpty => 'В этом списке нет приёмов пищи.';

  @override
  String get carbsInvalid =>
      'Граммы углеводов — от 0 до 1000, либо оставьте поле пустым.';

  @override
  String get ketones => 'Кетоны';

  @override
  String get addKetone => 'Добавить кетоны';

  @override
  String get editKetone => 'Изменить кетоны';

  @override
  String get ketoneValue => 'Значение кетонов';

  @override
  String get ketoneUnit => 'ммоль/л';

  @override
  String get ketoneEmpty => 'Записей кетонов пока нет.';

  @override
  String get ketoneNoAdvice =>
      'Показано значение, которое вы ввели. Этот экран его не интерпретирует и не предлагает лечение.';

  @override
  String get today => 'Сегодня';

  @override
  String get quickActions => 'Добавить запись';

  @override
  String get nextReminders => 'Напоминания';

  @override
  String get noReminders =>
      'Напоминаний пока нет. Их можно добавить в разделе инсулина.';

  @override
  String get lastGlucose => 'Последняя глюкоза';

  @override
  String get noReadingsToday => 'Сегодня глюкоза не записана.';

  @override
  String get gdmSchedule => 'Слоты измерений на сегодня';

  @override
  String get gdmSlotDone => 'Записано';

  @override
  String get gdmSlotOpen => 'Не записано';

  @override
  String get gdmNoSchedule =>
      'Слотов измерений пока нет. Добавьте время, которое назначила медицинская команда.';

  @override
  String get gdmTitle => 'Гестационные настройки';

  @override
  String get gdmIntro =>
      'Эти поля описывают дневник беременности. Они не являются диагнозом и не назначают лечение.';

  @override
  String get dueDate => 'Предполагаемая дата родов';

  @override
  String get dueDateOptional => 'Оставьте пустым, если не хотите хранить дату.';

  @override
  String get clearDueDate => 'Очистить дату';

  @override
  String get postMealInterval => 'Минуты после еды';

  @override
  String get postMealIntervalHelp =>
      'Это только подпись для слотов после еды. Укажите интервал, которым пользуется ваша команда.';

  @override
  String get measurementSlots => 'Слоты измерений';

  @override
  String get addSlot => 'Добавить слот';

  @override
  String get slotLabel => 'Название слота';

  @override
  String get useStarterTemplate => 'Взять начальный список';

  @override
  String get starterTemplateWarning =>
      'Это заготовка: натощак, после завтрака, после обеда и после ужина. Это не медицинский протокол. Измените список под свою команду.';

  @override
  String get appointmentNotes => 'Заметки к визитам';

  @override
  String get targets => 'Целевые диапазоны';

  @override
  String get addTarget => 'Добавить целевой диапазон';

  @override
  String get editTarget => 'Изменить целевой диапазон';

  @override
  String get targetLow => 'Нижняя граница';

  @override
  String get targetHigh => 'Верхняя граница';

  @override
  String get targetContext => 'Для какого контекста';

  @override
  String get targetGeneral => 'Любой контекст без своего диапазона';

  @override
  String get targetSource => 'Откуда этот диапазон';

  @override
  String get targetSourceHint =>
      'Например, название клиники и дата, когда вам его сообщили.';

  @override
  String get targetInvalid =>
      'Нижняя граница должна быть меньше верхней, и обе должны быть больше нуля.';

  @override
  String get targetSourceRequired => 'Коротко напишите, кто дал этот диапазон.';

  @override
  String get noTargets =>
      'Целевой диапазон не задан. Доля времени в диапазоне скрыта, пока вы его не введёте.';

  @override
  String get belowRange => 'Ниже диапазона';

  @override
  String get inRange => 'В диапазоне';

  @override
  String get aboveRange => 'Выше диапазона';

  @override
  String get noTarget => 'Нет цели';

  @override
  String get targetContextHelp =>
      'Цель — это контекст для вашего графика. Она не означает, что значение безопасно или опасно.';

  @override
  String get rangeDay => 'День';

  @override
  String get rangeWeek => 'Неделя';

  @override
  String get rangeMonth => 'Месяц';

  @override
  String readingsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count записи',
      many: '$count записей',
      few: '$count записи',
      one: '$count запись',
      zero: 'Нет записей',
    );
    return '$_temp0';
  }

  @override
  String get averageLabel => 'Среднее';

  @override
  String get timeInRange => 'Время в диапазоне';

  @override
  String get insufficientForRange =>
      'Меньше трёх записей имеют цель, поэтому доля времени в диапазоне не показана.';

  @override
  String get noTargetCaveat =>
      'К этим записям не применён целевой диапазон, поэтому время в диапазоне не показано.';

  @override
  String get insightDisclaimer =>
      'Эта сводка описывает записанные значения. Это не диагноз и не рекомендация по лечению.';

  @override
  String get exportPdf => 'Экспорт PDF';

  @override
  String get exportXlsx => 'Экспорт таблицы';

  @override
  String get exportCsv => 'Экспорт CSV';

  @override
  String get printReport => 'Печать';

  @override
  String get reportTitle => 'Отчёт Diabetes Companion';

  @override
  String generatedOn(String date) {
    return 'Создан $date';
  }

  @override
  String get profileContext => 'Профиль';

  @override
  String get missingDataCaveat =>
      'Пропуски — это время без записи. Они не достраиваются.';

  @override
  String dateRangeLabel(String start, String end) {
    return '$start – $end';
  }

  @override
  String get createAccount => 'Создать аккаунт';

  @override
  String get signIn => 'Войти';

  @override
  String get signOut => 'Выйти';

  @override
  String get email => 'Эл. почта';

  @override
  String get password => 'Пароль';

  @override
  String get passwordTooShort => 'Нужно не меньше 8 символов.';

  @override
  String get invalidEmail => 'Введите корректный адрес почты.';

  @override
  String get accountLocalNote =>
      'Без аккаунта дневник остаётся на этом устройстве. Аккаунт включает синхронизацию этого профиля.';

  @override
  String get syncNow => 'Синхронизировать';

  @override
  String get syncIdle => 'Синхронизация ждёт сеть или аккаунт.';

  @override
  String get syncOffline =>
      'Нет сети. Новые записи остаются на устройстве, пока синхронизация не сможет выполниться.';

  @override
  String get syncSuccess => 'Синхронизация завершена.';

  @override
  String lastSynced(String when) {
    return 'Последняя синхронизация $when';
  }

  @override
  String get deleteAccount => 'Удалить аккаунт';

  @override
  String get deleteAccountBody =>
      'Аккаунт и синхронизированная копия на сервере будут удалены. Записи на этом устройстве останутся, пока вы не удалите местные данные.';

  @override
  String get conflicts => 'Конфликты синхронизации';

  @override
  String get conflictTitle => 'Две версии одной записи';

  @override
  String get keepMine => 'Оставить версию устройства';

  @override
  String get keepTheirs => 'Оставить версию сервера';

  @override
  String get conflictHelp =>
      'Обе копии сохраняются, пока вы не выберете. Приложение само не удаляет запись о здоровье.';

  @override
  String get noConflicts => 'Конфликтов нет.';

  @override
  String get providersUnavailable =>
      'Вход через Google и Apple в этой сборке недоступен.';

  @override
  String get privacyTitle => 'Конфиденциальность';

  @override
  String get privacyBody =>
      'Дневник хранится на этом устройстве. Он отправляется в аккаунт только после входа и синхронизации. Для рекламы он не используется.';

  @override
  String get whatStaysOnDevice =>
      'На устройстве: профиль, измерения, дозы, еда, кетоны, напоминания, цели и очередь синхронизации.';

  @override
  String get whatIsSent =>
      'После входа: те же записи о здоровье и ваша почта. Пароль на сервере хранится только как хеш.';

  @override
  String get exportIncludes =>
      'Экспорт содержит единицу, даты, контекст профиля и время создания.';

  @override
  String get serverRejected =>
      'Сервер не принял данные. Проверьте поля и повторите.';

  @override
  String get authFailed => 'Почта или пароль не приняты.';

  @override
  String displayConverted(String unit) {
    return 'Показано в $unit';
  }

  @override
  String get openMeals => 'Еда';

  @override
  String get openKetones => 'Кетоны';

  @override
  String get openTargets => 'Целевые диапазоны';

  @override
  String get openGdm => 'Гестационные настройки';

  @override
  String get openConflicts => 'Конфликты синхронизации';
}
