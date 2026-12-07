// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get appTitle => 'Diabetes Companion';

  @override
  String get safetyBoundary =>
      'Застосунок зберігає те, що ви записуєте. Він не ставить діагноз, не призначає лікування і не радить змінювати дозу. Рішення та цільові значення обговорюйте зі своєю медичною командою.';

  @override
  String get continueAction => 'Далі';

  @override
  String get backAction => 'Назад';

  @override
  String get saveAction => 'Зберегти';

  @override
  String get cancelAction => 'Скасувати';

  @override
  String get deleteAction => 'Видалити';

  @override
  String get editAction => 'Змінити';

  @override
  String get closeAction => 'Закрити';

  @override
  String get optional => 'Необов’язково';

  @override
  String get notes => 'Нотатки';

  @override
  String get requiredField => 'Це поле потрібно заповнити.';

  @override
  String get enterANumber => 'Введіть число.';

  @override
  String get savedMessage => 'Збережено на цьому пристрої.';

  @override
  String get somethingWentWrong =>
      'Не вдалося зберегти. Інші записи не змінилися.';

  @override
  String stepProgress(int current, int total) {
    return 'Крок $current з $total';
  }

  @override
  String get tabHome => 'Головна';

  @override
  String get tabGlucose => 'Глюкоза';

  @override
  String get tabInsulin => 'Інсулін';

  @override
  String get tabInsights => 'Огляд';

  @override
  String get tabProfile => 'Профіль';

  @override
  String get onboardingWelcomeTitle => 'Спокійніший щоденник';

  @override
  String get onboardingWelcomeBody =>
      'Записуйте глюкозу, інсулін, їжу та кетони в одному місці. Обліковий запис не потрібен, і без мережі теж можна.';

  @override
  String get languageTitle => 'Мова';

  @override
  String get languageBody => 'Пізніше мову можна змінити в профілі.';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageRussian => 'Русский';

  @override
  String get languageSpanish => 'Español';

  @override
  String get languageUkrainian => 'Українська';

  @override
  String get unitTitle => 'Одиниця глюкози';

  @override
  String get unitBody =>
      'Новий запис зберігає одиницю, у якій ви його ввели. Зміна одиниці змінює лише показ і не переписує історію.';

  @override
  String get unitMmol => 'ммоль/л';

  @override
  String get unitMgdl => 'мг/дл';

  @override
  String get modeTitle => 'Для якого контексту цей щоденник?';

  @override
  String get modeBody => 'Від цього залежить щоденний сценарій. Це не діагноз.';

  @override
  String get modeType1 => 'Діабет 1 типу';

  @override
  String get modeType2 => 'Діабет 2 типу';

  @override
  String get modeGestational => 'Гестаційний діабет';

  @override
  String get modeOther => 'Інший діабет на інсуліні';

  @override
  String get modeGestationalNote =>
      'Режим гестаційного діабету додає розклад вимірювань, який можна редагувати. Універсальний клінічний протокол не підставляється. Впишіть час і цілі, які дала ваша медична команда.';

  @override
  String get nameTitle => 'Як до вас звертатися?';

  @override
  String get nameBody =>
      'Ім’я необов’язкове. Воно лишається на цьому пристрої, доки ви самі не створите обліковий запис.';

  @override
  String get nameHint => 'Ім’я';

  @override
  String get finishTitle => 'Можна записувати';

  @override
  String get finishBody =>
      'Записи працюють без мережі. Обліковий запис потрібен лише для синхронізації, і його можна не створювати.';

  @override
  String get guestModeNote => 'Продовжити без облікового запису';

  @override
  String get profileTitle => 'Профіль';

  @override
  String get displayName => 'Ім’я';

  @override
  String get diabetesContext => 'Контекст діабету';

  @override
  String get glucoseUnit => 'Одиниця глюкози';

  @override
  String get appearance => 'Вигляд';

  @override
  String get themeSystem => 'Як на пристрої';

  @override
  String get themeLight => 'Світла';

  @override
  String get themeDark => 'Темна';

  @override
  String get language => 'Мова';

  @override
  String get deleteLocalData => 'Видалити дані на цьому пристрої';

  @override
  String get deleteLocalDataTitle => 'Видалити місцевий щоденник?';

  @override
  String get deleteLocalDataBody =>
      'Буде видалено профіль і всі значення глюкози, дози, прийоми їжі, кетони, нагадування та цільові діапазони на цьому пристрої. Тут це не можна скасувати.';

  @override
  String get insulinDoseUnit => 'Одиниця дози інсуліну';

  @override
  String get insulinDoseUnitHint =>
      'Це підпис, який обираєте ви, зазвичай МО. Застосунок не розраховує дозу.';

  @override
  String get account => 'Обліковий запис';

  @override
  String get privacy => 'Конфіденційність';

  @override
  String get signedOutLocal => 'Зберігається лише на цьому пристрої';

  @override
  String get homeEmptyTitle => 'Сьогодні записів немає';

  @override
  String get homeEmptyBody => 'Тут з’явиться глюкоза, доза, їжа або кетони.';

  @override
  String get glucoseEmptyTitle => 'Записів глюкози ще немає';

  @override
  String get glucoseEmptyBody =>
      'Додайте значення, час і контекст. Одне вимірювання — це запис, а не діагноз.';

  @override
  String get insulinEmptyTitle => 'Інсулін ще не записано';

  @override
  String get insulinEmptyBody =>
      'Збережіть назви інсуліну, якими користуєтеся, і записуйте дозу, коли вводите її. Нагадування — лише підказка.';

  @override
  String get insightsEmptyTitle => 'Для зведення ще замало даних';

  @override
  String get insightsEmptyBody =>
      'Зведення описує записи за вибрані дати. Воно не радить змінювати лікування.';

  @override
  String get addGlucose => 'Додати глюкозу';

  @override
  String get glucoseValue => 'Значення глюкози';

  @override
  String get glucoseWhen => 'Дата й час';

  @override
  String get glucoseContext => 'Контекст';

  @override
  String get contextFasting => 'Натщесерце';

  @override
  String get contextBeforeMeal => 'До їжі';

  @override
  String get contextAfterMeal => 'Після їжі';

  @override
  String get contextBedtime => 'Перед сном';

  @override
  String get contextCustom => 'Свій варіант';

  @override
  String get customContextLabel => 'Свій підпис';

  @override
  String get glucoseHistory => 'Історія';

  @override
  String get filterAll => 'Усі контексти';

  @override
  String get editGlucose => 'Змінити глюкозу';

  @override
  String get deleteGlucoseTitle => 'Видалити цей запис?';

  @override
  String get deleteRecordBody =>
      'Запис зникне зі щоденника. Якщо ви ввійшли в обліковий запис, синхронізація може передати це видалення.';

  @override
  String valueOutOfRange(String min, String max, String unit) {
    return 'Введіть значення від $min до $max $unit. Так відсікаються описки. Це не цільовий діапазон.';
  }

  @override
  String get futureTimeError =>
      'Час не може випереджати поточний більш ніж на п’ять хвилин.';

  @override
  String get linkedMeal => 'Пов’язаний прийом їжі';

  @override
  String get noMealLink => 'Без прийому їжі';

  @override
  String recordedUnit(String unit) {
    return 'Введено в $unit';
  }

  @override
  String get addInsulin => 'Додати інсулін';

  @override
  String get insulinTypes => 'Назви інсуліну';

  @override
  String get insulinReminders => 'Нагадування';

  @override
  String get doseHistory => 'Історія доз';

  @override
  String get insulinName => 'Назва';

  @override
  String get insulinCategory => 'Категорія';

  @override
  String get insulinDose => 'Доза';

  @override
  String get doseUnit => 'Одиниця';

  @override
  String get injectionSite => 'Місце ін’єкції';

  @override
  String get addType => 'Додати назву інсуліну';

  @override
  String get editType => 'Змінити назву інсуліну';

  @override
  String get typeNameRequired =>
      'Введіть назву, яку хочете бачити в щоденнику.';

  @override
  String get reminderTitleLabel => 'Назва нагадування';

  @override
  String get reminderTime => 'Час';

  @override
  String get reminderDays => 'Дні';

  @override
  String get reminderEnabled => 'Увімкнено';

  @override
  String get reminderPaused => 'Пауза';

  @override
  String get reminderPromptNote =>
      'Це підказка, яку створили ви. Вона не означає, що дозу введено, і не є вказівкою дози.';

  @override
  String get acknowledgeReminder => 'Позначити як переглянуте';

  @override
  String get acknowledgedToday => 'Переглянуто сьогодні';

  @override
  String get plannedReminder => 'Запланована підказка';

  @override
  String get recordedDose => 'Записана доза';

  @override
  String get doseOutOfRange =>
      'Введіть дозу більшу за 0 і не більшу за 300. Це перевірка введення, а не рекомендована доза.';

  @override
  String get noTypesYet =>
      'Спочатку додайте назву інсуліну, потім записуйте дозу.';

  @override
  String get pickAtLeastOneDay => 'Оберіть принаймні один день.';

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
  String get daySun => 'Нд';

  @override
  String get meals => 'Їжа';

  @override
  String get addMeal => 'Додати їжу';

  @override
  String get editMeal => 'Змінити їжу';

  @override
  String get mealLabel => 'Прийом їжі';

  @override
  String get mealFoods => 'Продукти';

  @override
  String get mealCarbs => 'Вуглеводи, грами';

  @override
  String get mealEmpty => 'У цьому списку немає прийомів їжі.';

  @override
  String get carbsInvalid =>
      'Грами вуглеводів мають бути від 0 до 1000, або залиште поле порожнім.';

  @override
  String get ketones => 'Кетони';

  @override
  String get addKetone => 'Додати кетони';

  @override
  String get editKetone => 'Змінити кетони';

  @override
  String get ketoneValue => 'Значення кетонів';

  @override
  String get ketoneUnit => 'ммоль/л';

  @override
  String get ketoneEmpty => 'Записів кетонів ще немає.';

  @override
  String get ketoneNoAdvice =>
      'Показано значення, яке ви ввели. Цей екран його не тлумачить і не пропонує лікування.';

  @override
  String get today => 'Сьогодні';

  @override
  String get quickActions => 'Додати запис';

  @override
  String get nextReminders => 'Нагадування';

  @override
  String get noReminders =>
      'Нагадувань ще немає. Їх можна додати в розділі інсуліну.';

  @override
  String get lastGlucose => 'Остання глюкоза';

  @override
  String get noReadingsToday => 'Сьогодні глюкозу не записано.';

  @override
  String get gdmSchedule => 'Слоти вимірювань на сьогодні';

  @override
  String get gdmSlotDone => 'Записано';

  @override
  String get gdmSlotOpen => 'Не записано';

  @override
  String get gdmNoSchedule =>
      'Слотів вимірювань ще немає. Додайте час, який призначила медична команда.';

  @override
  String get gdmTitle => 'Гестаційні налаштування';

  @override
  String get gdmIntro =>
      'Ці поля описують щоденник вагітності. Вони не є діагнозом і не призначають лікування.';

  @override
  String get dueDate => 'Очікувана дата пологів';

  @override
  String get dueDateOptional =>
      'Залиште порожнім, якщо не хочете зберігати дату.';

  @override
  String get clearDueDate => 'Очистити дату';

  @override
  String get postMealInterval => 'Хвилини після їжі';

  @override
  String get postMealIntervalHelp =>
      'Це лише підпис для слотів після їжі. Вкажіть інтервал, яким користується ваша команда.';

  @override
  String get measurementSlots => 'Слоти вимірювань';

  @override
  String get addSlot => 'Додати слот';

  @override
  String get slotLabel => 'Назва слота';

  @override
  String get useStarterTemplate => 'Узяти початковий список';

  @override
  String get starterTemplateWarning =>
      'Це заготовка: натщесерце, після сніданку, після обіду та після вечері. Це не медичний протокол. Змініть список під свою команду.';

  @override
  String get appointmentNotes => 'Нотатки до візитів';

  @override
  String get targets => 'Цільові діапазони';

  @override
  String get addTarget => 'Додати цільовий діапазон';

  @override
  String get editTarget => 'Змінити цільовий діапазон';

  @override
  String get targetLow => 'Нижня межа';

  @override
  String get targetHigh => 'Верхня межа';

  @override
  String get targetContext => 'Для якого контексту';

  @override
  String get targetGeneral => 'Будь-який контекст без власного діапазону';

  @override
  String get targetSource => 'Звідки цей діапазон';

  @override
  String get targetSourceHint =>
      'Наприклад, назва клініки і дата, коли вам його повідомили.';

  @override
  String get targetInvalid =>
      'Нижня межа має бути меншою за верхню, і обидві мають бути більші за нуль.';

  @override
  String get targetSourceRequired => 'Коротко напишіть, хто дав цей діапазон.';

  @override
  String get noTargets =>
      'Цільовий діапазон не задано. Частку часу в діапазоні приховано, доки ви його не введете.';

  @override
  String get belowRange => 'Нижче діапазону';

  @override
  String get inRange => 'У діапазоні';

  @override
  String get aboveRange => 'Вище діапазону';

  @override
  String get noTarget => 'Немає цілі';

  @override
  String get targetContextHelp =>
      'Ціль — це контекст для вашого графіка. Вона не означає, що значення безпечне чи небезпечне.';

  @override
  String get rangeDay => 'День';

  @override
  String get rangeWeek => 'Тиждень';

  @override
  String get rangeMonth => 'Місяць';

  @override
  String readingsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count запису',
      many: '$count записів',
      few: '$count записи',
      one: '$count запис',
      zero: 'Немає записів',
    );
    return '$_temp0';
  }

  @override
  String get averageLabel => 'Середнє';

  @override
  String get timeInRange => 'Час у діапазоні';

  @override
  String get insufficientForRange =>
      'Менше ніж три записи мають ціль, тому частку часу в діапазоні не показано.';

  @override
  String get noTargetCaveat =>
      'До цих записів не застосовано цільовий діапазон, тому час у діапазоні не показано.';

  @override
  String get insightDisclaimer =>
      'Це зведення описує записані значення. Це не діагноз і не рекомендація щодо лікування.';

  @override
  String get exportPdf => 'Експорт PDF';

  @override
  String get exportXlsx => 'Експорт таблиці';

  @override
  String get exportCsv => 'Експорт CSV';

  @override
  String get printReport => 'Друк';

  @override
  String get reportTitle => 'Звіт Diabetes Companion';

  @override
  String generatedOn(String date) {
    return 'Створено $date';
  }

  @override
  String get profileContext => 'Профіль';

  @override
  String get missingDataCaveat =>
      'Пропуски — це час без запису. Їх не добудовують.';

  @override
  String dateRangeLabel(String start, String end) {
    return '$start – $end';
  }

  @override
  String get createAccount => 'Створити обліковий запис';

  @override
  String get signIn => 'Увійти';

  @override
  String get signOut => 'Вийти';

  @override
  String get email => 'Ел. пошта';

  @override
  String get password => 'Пароль';

  @override
  String get passwordTooShort => 'Потрібно щонайменше 8 символів.';

  @override
  String get invalidEmail => 'Введіть коректну адресу пошти.';

  @override
  String get accountLocalNote =>
      'Без облікового запису щоденник лишається на цьому пристрої. Обліковий запис вмикає синхронізацію цього профілю.';

  @override
  String get syncNow => 'Синхронізувати';

  @override
  String get syncIdle => 'Синхронізація чекає на мережу або обліковий запис.';

  @override
  String get syncOffline =>
      'Немає мережі. Нові записи лишаються на пристрої, доки синхронізація не зможе виконатися.';

  @override
  String get syncSuccess => 'Синхронізацію завершено.';

  @override
  String lastSynced(String when) {
    return 'Остання синхронізація $when';
  }

  @override
  String get deleteAccount => 'Видалити обліковий запис';

  @override
  String get deleteAccountBody =>
      'Обліковий запис і синхронізовану копію на сервері буде видалено. Записи на цьому пристрої лишаться, доки ви не видалите місцеві дані.';

  @override
  String get conflicts => 'Конфлікти синхронізації';

  @override
  String get conflictTitle => 'Дві версії одного запису';

  @override
  String get keepMine => 'Залишити версію пристрою';

  @override
  String get keepTheirs => 'Залишити версію сервера';

  @override
  String get conflictHelp =>
      'Обидві копії зберігаються, доки ви не оберете. Застосунок сам не видаляє запис про здоров’я.';

  @override
  String get noConflicts => 'Конфліктів немає.';

  @override
  String get providersUnavailable =>
      'Вхід через Google і Apple у цій збірці недоступний.';

  @override
  String get privacyTitle => 'Конфіденційність';

  @override
  String get privacyBody =>
      'Щоденник зберігається на цьому пристрої. Його надсилають в обліковий запис лише після входу та синхронізації. Для реклами його не використовують.';

  @override
  String get whatStaysOnDevice =>
      'На пристрої: профіль, вимірювання, дози, їжа, кетони, нагадування, цілі та черга синхронізації.';

  @override
  String get whatIsSent =>
      'Після входу: ті самі записи про здоров’я і ваша пошта. Пароль на сервері зберігається лише як хеш.';

  @override
  String get exportIncludes =>
      'Експорт містить одиницю, дати, контекст профілю і час створення.';

  @override
  String get serverRejected =>
      'Сервер не прийняв дані. Перевірте поля і повторіть.';

  @override
  String get authFailed => 'Пошту або пароль не прийнято.';

  @override
  String displayConverted(String unit) {
    return 'Показано в $unit';
  }

  @override
  String get openMeals => 'Їжа';

  @override
  String get openKetones => 'Кетони';

  @override
  String get openTargets => 'Цільові діапазони';

  @override
  String get openGdm => 'Гестаційні налаштування';

  @override
  String get openConflicts => 'Конфлікти синхронізації';
}
