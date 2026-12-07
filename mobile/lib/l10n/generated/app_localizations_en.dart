// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Diabetes Companion';

  @override
  String get safetyBoundary =>
      'This app stores what you record. It does not diagnose, prescribe, or tell you to change a dose or treatment. Talk with your care team about targets and decisions.';

  @override
  String get continueAction => 'Continue';

  @override
  String get backAction => 'Back';

  @override
  String get saveAction => 'Save';

  @override
  String get cancelAction => 'Cancel';

  @override
  String get deleteAction => 'Delete';

  @override
  String get editAction => 'Edit';

  @override
  String get closeAction => 'Close';

  @override
  String get optional => 'Optional';

  @override
  String get notes => 'Notes';

  @override
  String get requiredField => 'This field is required.';

  @override
  String get enterANumber => 'Enter a number.';

  @override
  String get savedMessage => 'Saved on this device.';

  @override
  String get somethingWentWrong =>
      'That could not be saved. Your other records are unchanged.';

  @override
  String stepProgress(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String get tabHome => 'Home';

  @override
  String get tabGlucose => 'Glucose';

  @override
  String get tabInsulin => 'Insulin';

  @override
  String get tabInsights => 'Insights';

  @override
  String get tabProfile => 'Profile';

  @override
  String get onboardingWelcomeTitle => 'A calmer daily log';

  @override
  String get onboardingWelcomeBody =>
      'Record glucose, insulin, meals, and ketones in one place. You can use the app without an account, including when you are offline.';

  @override
  String get languageTitle => 'Language';

  @override
  String get languageBody => 'You can change this later in Profile.';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageRussian => 'Русский';

  @override
  String get languageSpanish => 'Español';

  @override
  String get languageUkrainian => 'Українська';

  @override
  String get unitTitle => 'Glucose unit';

  @override
  String get unitBody =>
      'New readings keep the unit you enter. Changing this later changes the display. It does not rewrite your history.';

  @override
  String get unitMmol => 'mmol/L';

  @override
  String get unitMgdl => 'mg/dL';

  @override
  String get modeTitle => 'What should this log follow?';

  @override
  String get modeBody => 'This sets up the daily flow. It is not a diagnosis.';

  @override
  String get modeType1 => 'Type 1 diabetes';

  @override
  String get modeType2 => 'Type 2 diabetes';

  @override
  String get modeGestational => 'Gestational diabetes';

  @override
  String get modeOther => 'Another insulin-treated diabetes';

  @override
  String get modeGestationalNote =>
      'Gestational mode adds a measurement schedule you can edit. It does not apply a universal clinical protocol. Enter the times and targets your care team gave you.';

  @override
  String get nameTitle => 'What should we call you?';

  @override
  String get nameBody =>
      'A name is optional. It stays on this device unless you later choose an account.';

  @override
  String get nameHint => 'Name';

  @override
  String get finishTitle => 'You are ready to record';

  @override
  String get finishBody =>
      'Logging works offline. An account is only for sync, and you can skip it.';

  @override
  String get guestModeNote => 'Continue without an account';

  @override
  String get profileTitle => 'Profile';

  @override
  String get displayName => 'Name';

  @override
  String get diabetesContext => 'Diabetes context';

  @override
  String get glucoseUnit => 'Glucose unit';

  @override
  String get appearance => 'Appearance';

  @override
  String get themeSystem => 'Match the device';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get language => 'Language';

  @override
  String get deleteLocalData => 'Delete data on this device';

  @override
  String get deleteLocalDataTitle => 'Delete the local log?';

  @override
  String get deleteLocalDataBody =>
      'This removes the profile and every reading, dose, meal, ketone, reminder, and target stored on this device. It cannot be undone here.';

  @override
  String get insulinDoseUnit => 'Insulin dose unit';

  @override
  String get insulinDoseUnitHint =>
      'This is a label you choose, usually IU. The app does not calculate a dose.';

  @override
  String get account => 'Account';

  @override
  String get privacy => 'Privacy';

  @override
  String get signedOutLocal => 'Stored only on this device';

  @override
  String get homeEmptyTitle => 'Nothing recorded today';

  @override
  String get homeEmptyBody =>
      'A reading, dose, meal, or ketone will show up here.';

  @override
  String get glucoseEmptyTitle => 'No glucose readings yet';

  @override
  String get glucoseEmptyBody =>
      'Add a value, the time, and the context. A single reading is a record, not a diagnosis.';

  @override
  String get insulinEmptyTitle => 'No insulin recorded yet';

  @override
  String get insulinEmptyBody =>
      'Save the insulin names you use, then record a dose when you take it. A reminder is only a prompt.';

  @override
  String get insightsEmptyTitle => 'Not enough history for a summary';

  @override
  String get insightsEmptyBody =>
      'Summaries describe the records in the dates you choose. They do not recommend a change in treatment.';

  @override
  String get addGlucose => 'Add glucose';

  @override
  String get glucoseValue => 'Glucose value';

  @override
  String get glucoseWhen => 'Date and time';

  @override
  String get glucoseContext => 'Context';

  @override
  String get contextFasting => 'Fasting';

  @override
  String get contextBeforeMeal => 'Before meal';

  @override
  String get contextAfterMeal => 'After meal';

  @override
  String get contextBedtime => 'Bedtime';

  @override
  String get contextCustom => 'Custom';

  @override
  String get customContextLabel => 'Custom label';

  @override
  String get glucoseHistory => 'History';

  @override
  String get filterAll => 'All contexts';

  @override
  String get editGlucose => 'Edit glucose';

  @override
  String get deleteGlucoseTitle => 'Delete this reading?';

  @override
  String get deleteRecordBody =>
      'The record is hidden from your log. A signed-in sync can share that deletion with your account.';

  @override
  String valueOutOfRange(String min, String max, String unit) {
    return 'Enter a value from $min to $max $unit. This check catches typing mistakes. It is not a target range.';
  }

  @override
  String get futureTimeError =>
      'The time cannot be more than five minutes in the future.';

  @override
  String get linkedMeal => 'Linked meal';

  @override
  String get noMealLink => 'No linked meal';

  @override
  String recordedUnit(String unit) {
    return 'Entered as $unit';
  }

  @override
  String get addInsulin => 'Add insulin';

  @override
  String get insulinTypes => 'Insulin names';

  @override
  String get insulinReminders => 'Reminders';

  @override
  String get doseHistory => 'Dose history';

  @override
  String get insulinName => 'Name';

  @override
  String get insulinCategory => 'Category';

  @override
  String get insulinDose => 'Dose';

  @override
  String get doseUnit => 'Unit';

  @override
  String get injectionSite => 'Injection site';

  @override
  String get addType => 'Add an insulin name';

  @override
  String get editType => 'Edit insulin name';

  @override
  String get typeNameRequired => 'Enter the name you want to see in the log.';

  @override
  String get reminderTitleLabel => 'Reminder title';

  @override
  String get reminderTime => 'Time';

  @override
  String get reminderDays => 'Days';

  @override
  String get reminderEnabled => 'Enabled';

  @override
  String get reminderPaused => 'Paused';

  @override
  String get reminderPromptNote =>
      'This is a prompt you created. It is not a record that a dose was taken, and it is not a dose instruction.';

  @override
  String get acknowledgeReminder => 'Mark as seen';

  @override
  String get acknowledgedToday => 'Seen today';

  @override
  String get plannedReminder => 'Planned prompt';

  @override
  String get recordedDose => 'Recorded dose';

  @override
  String get doseOutOfRange =>
      'Enter a dose greater than 0 and at most 300. This is an entry check, not a recommended dose.';

  @override
  String get noTypesYet => 'Add an insulin name before you record a dose.';

  @override
  String get pickAtLeastOneDay => 'Choose at least one day.';

  @override
  String get dayMon => 'Mon';

  @override
  String get dayTue => 'Tue';

  @override
  String get dayWed => 'Wed';

  @override
  String get dayThu => 'Thu';

  @override
  String get dayFri => 'Fri';

  @override
  String get daySat => 'Sat';

  @override
  String get daySun => 'Sun';

  @override
  String get meals => 'Meals';

  @override
  String get addMeal => 'Add meal';

  @override
  String get editMeal => 'Edit meal';

  @override
  String get mealLabel => 'Meal';

  @override
  String get mealFoods => 'Foods';

  @override
  String get mealCarbs => 'Carbohydrate grams';

  @override
  String get mealEmpty => 'No meals in this list.';

  @override
  String get carbsInvalid =>
      'Carbohydrate grams must be from 0 to 1000, or left empty.';

  @override
  String get ketones => 'Ketones';

  @override
  String get addKetone => 'Add ketones';

  @override
  String get editKetone => 'Edit ketones';

  @override
  String get ketoneValue => 'Ketone value';

  @override
  String get ketoneUnit => 'mmol/L';

  @override
  String get ketoneEmpty => 'No ketone readings yet.';

  @override
  String get ketoneNoAdvice =>
      'The value is shown as you entered it. This screen does not interpret it or suggest treatment.';

  @override
  String get today => 'Today';

  @override
  String get quickActions => 'Add a record';

  @override
  String get nextReminders => 'Reminders';

  @override
  String get noReminders => 'No reminders yet. You can add one from Insulin.';

  @override
  String get lastGlucose => 'Latest glucose';

  @override
  String get noReadingsToday => 'No glucose recorded today.';

  @override
  String get gdmSchedule => 'Today\'s measurement slots';

  @override
  String get gdmSlotDone => 'Recorded';

  @override
  String get gdmSlotOpen => 'Not recorded';

  @override
  String get gdmNoSchedule =>
      'No measurement slots yet. Add the times your care team asked for.';

  @override
  String get gdmTitle => 'Gestational setup';

  @override
  String get gdmIntro =>
      'These fields describe your pregnancy log. They are not a diagnosis and they do not set a treatment.';

  @override
  String get dueDate => 'Due date';

  @override
  String get dueDateOptional =>
      'Leave this empty if you prefer not to store a due date.';

  @override
  String get clearDueDate => 'Clear due date';

  @override
  String get postMealInterval => 'Minutes after a meal';

  @override
  String get postMealIntervalHelp =>
      'Used only as a label on after-meal slots. Choose the interval your care team uses.';

  @override
  String get measurementSlots => 'Measurement slots';

  @override
  String get addSlot => 'Add a slot';

  @override
  String get slotLabel => 'Slot label';

  @override
  String get useStarterTemplate => 'Use a starting list';

  @override
  String get starterTemplateWarning =>
      'This list is a blank starting point: fasting, after breakfast, after lunch, and after dinner. It is not a medical protocol. Change it to match your care team.';

  @override
  String get appointmentNotes => 'Notes for appointments';

  @override
  String get targets => 'Target ranges';

  @override
  String get addTarget => 'Add a target range';

  @override
  String get editTarget => 'Edit target range';

  @override
  String get targetLow => 'Low';

  @override
  String get targetHigh => 'High';

  @override
  String get targetContext => 'Applies to';

  @override
  String get targetGeneral => 'Any context without its own range';

  @override
  String get targetSource => 'Where this range came from';

  @override
  String get targetSourceHint =>
      'For example, the clinic name and the date they gave it to you.';

  @override
  String get targetInvalid =>
      'The low value must be less than the high value, and both must be greater than zero.';

  @override
  String get targetSourceRequired =>
      'Add a short note about who provided this range.';

  @override
  String get noTargets =>
      'No target range is configured. Time in range stays hidden until you enter one.';

  @override
  String get belowRange => 'Below range';

  @override
  String get inRange => 'In range';

  @override
  String get aboveRange => 'Above range';

  @override
  String get noTarget => 'No target';

  @override
  String get targetContextHelp =>
      'A target is context for your own chart. It does not mean a reading is safe or unsafe.';

  @override
  String get rangeDay => 'Day';

  @override
  String get rangeWeek => 'Week';

  @override
  String get rangeMonth => 'Month';

  @override
  String readingsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count readings',
      one: '1 reading',
      zero: 'No readings',
    );
    return '$_temp0';
  }

  @override
  String get averageLabel => 'Average';

  @override
  String get timeInRange => 'Time in range';

  @override
  String get insufficientForRange =>
      'Fewer than 3 readings have a target, so the time-in-range share is not shown.';

  @override
  String get noTargetCaveat =>
      'No target range applies to these readings, so time in range is not shown.';

  @override
  String get insightDisclaimer =>
      'This summary describes recorded values. It is not a diagnosis or a treatment recommendation.';

  @override
  String get exportPdf => 'Export PDF';

  @override
  String get exportXlsx => 'Export spreadsheet';

  @override
  String get exportCsv => 'Export CSV';

  @override
  String get printReport => 'Print';

  @override
  String get reportTitle => 'Diabetes Companion report';

  @override
  String generatedOn(String date) {
    return 'Generated $date';
  }

  @override
  String get profileContext => 'Profile';

  @override
  String get missingDataCaveat =>
      'Gaps are simply times with no record. They are not estimated.';

  @override
  String dateRangeLabel(String start, String end) {
    return '$start – $end';
  }

  @override
  String get createAccount => 'Create an account';

  @override
  String get signIn => 'Sign in';

  @override
  String get signOut => 'Sign out';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get passwordTooShort => 'Use at least 8 characters.';

  @override
  String get invalidEmail => 'Enter a valid email address.';

  @override
  String get accountLocalNote =>
      'Without an account, the log stays on this device. Creating an account turns on sync for this profile.';

  @override
  String get syncNow => 'Sync now';

  @override
  String get syncIdle => 'Sync is waiting for a connection or an account.';

  @override
  String get syncOffline =>
      'You are offline. New records stay on this device until sync can run.';

  @override
  String get syncSuccess => 'Sync finished.';

  @override
  String lastSynced(String when) {
    return 'Last sync $when';
  }

  @override
  String get deleteAccount => 'Delete account';

  @override
  String get deleteAccountBody =>
      'This deletes the account and the synced copy on the server. Records on this device stay until you delete local data.';

  @override
  String get conflicts => 'Sync conflicts';

  @override
  String get conflictTitle => 'Two versions of one record';

  @override
  String get keepMine => 'Keep this device';

  @override
  String get keepTheirs => 'Keep the server copy';

  @override
  String get conflictHelp =>
      'Both copies stay until you choose. The app will not drop a health record on its own.';

  @override
  String get noConflicts => 'No conflicts to resolve.';

  @override
  String get providersUnavailable =>
      'Google and Apple sign-in are not available in this build.';

  @override
  String get privacyTitle => 'Privacy';

  @override
  String get privacyBody =>
      'The log is stored on this device. It is sent to your account only after you sign in and sync. It is not used for advertising.';

  @override
  String get whatStaysOnDevice =>
      'On this device: profile, readings, doses, meals, ketones, reminders, targets, and the sync queue.';

  @override
  String get whatIsSent =>
      'After sign-in: the same health records, plus your email. The password is stored only as a hash on the server.';

  @override
  String get exportIncludes =>
      'An export includes the unit, the dates, the profile context, and the time it was created.';

  @override
  String get serverRejected =>
      'The server did not accept that. Check the fields and try again.';

  @override
  String get authFailed => 'The email or password was not accepted.';

  @override
  String displayConverted(String unit) {
    return 'Shown in $unit';
  }

  @override
  String get openMeals => 'Meals';

  @override
  String get openKetones => 'Ketones';

  @override
  String get openTargets => 'Target ranges';

  @override
  String get openGdm => 'Gestational setup';

  @override
  String get openConflicts => 'Sync conflicts';
}
