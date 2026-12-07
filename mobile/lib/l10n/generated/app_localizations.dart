import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_uk.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
    Locale('ru'),
    Locale('uk'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Diabetes Companion'**
  String get appTitle;

  /// No description provided for @safetyBoundary.
  ///
  /// In en, this message translates to:
  /// **'This app stores what you record. It does not diagnose, prescribe, or tell you to change a dose or treatment. Talk with your care team about targets and decisions.'**
  String get safetyBoundary;

  /// No description provided for @continueAction.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueAction;

  /// No description provided for @backAction.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get backAction;

  /// No description provided for @saveAction.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get saveAction;

  /// No description provided for @cancelAction.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancelAction;

  /// No description provided for @deleteAction.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteAction;

  /// No description provided for @editAction.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get editAction;

  /// No description provided for @closeAction.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get closeAction;

  /// No description provided for @optional.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get optional;

  /// No description provided for @notes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notes;

  /// No description provided for @requiredField.
  ///
  /// In en, this message translates to:
  /// **'This field is required.'**
  String get requiredField;

  /// No description provided for @enterANumber.
  ///
  /// In en, this message translates to:
  /// **'Enter a number.'**
  String get enterANumber;

  /// No description provided for @savedMessage.
  ///
  /// In en, this message translates to:
  /// **'Saved on this device.'**
  String get savedMessage;

  /// No description provided for @somethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'That could not be saved. Your other records are unchanged.'**
  String get somethingWentWrong;

  /// No description provided for @stepProgress.
  ///
  /// In en, this message translates to:
  /// **'Step {current} of {total}'**
  String stepProgress(int current, int total);

  /// No description provided for @tabHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get tabHome;

  /// No description provided for @tabGlucose.
  ///
  /// In en, this message translates to:
  /// **'Glucose'**
  String get tabGlucose;

  /// No description provided for @tabInsulin.
  ///
  /// In en, this message translates to:
  /// **'Insulin'**
  String get tabInsulin;

  /// No description provided for @tabInsights.
  ///
  /// In en, this message translates to:
  /// **'Insights'**
  String get tabInsights;

  /// No description provided for @tabProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get tabProfile;

  /// No description provided for @onboardingWelcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'A calmer daily log'**
  String get onboardingWelcomeTitle;

  /// No description provided for @onboardingWelcomeBody.
  ///
  /// In en, this message translates to:
  /// **'Record glucose, insulin, meals, and ketones in one place. You can use the app without an account, including when you are offline.'**
  String get onboardingWelcomeBody;

  /// No description provided for @languageTitle.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageTitle;

  /// No description provided for @languageBody.
  ///
  /// In en, this message translates to:
  /// **'You can change this later in Profile.'**
  String get languageBody;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageRussian.
  ///
  /// In en, this message translates to:
  /// **'Русский'**
  String get languageRussian;

  /// No description provided for @languageSpanish.
  ///
  /// In en, this message translates to:
  /// **'Español'**
  String get languageSpanish;

  /// No description provided for @languageUkrainian.
  ///
  /// In en, this message translates to:
  /// **'Українська'**
  String get languageUkrainian;

  /// No description provided for @unitTitle.
  ///
  /// In en, this message translates to:
  /// **'Glucose unit'**
  String get unitTitle;

  /// No description provided for @unitBody.
  ///
  /// In en, this message translates to:
  /// **'New readings keep the unit you enter. Changing this later changes the display. It does not rewrite your history.'**
  String get unitBody;

  /// No description provided for @unitMmol.
  ///
  /// In en, this message translates to:
  /// **'mmol/L'**
  String get unitMmol;

  /// No description provided for @unitMgdl.
  ///
  /// In en, this message translates to:
  /// **'mg/dL'**
  String get unitMgdl;

  /// No description provided for @modeTitle.
  ///
  /// In en, this message translates to:
  /// **'What should this log follow?'**
  String get modeTitle;

  /// No description provided for @modeBody.
  ///
  /// In en, this message translates to:
  /// **'This sets up the daily flow. It is not a diagnosis.'**
  String get modeBody;

  /// No description provided for @modeType1.
  ///
  /// In en, this message translates to:
  /// **'Type 1 diabetes'**
  String get modeType1;

  /// No description provided for @modeType2.
  ///
  /// In en, this message translates to:
  /// **'Type 2 diabetes'**
  String get modeType2;

  /// No description provided for @modeGestational.
  ///
  /// In en, this message translates to:
  /// **'Gestational diabetes'**
  String get modeGestational;

  /// No description provided for @modeOther.
  ///
  /// In en, this message translates to:
  /// **'Another insulin-treated diabetes'**
  String get modeOther;

  /// No description provided for @modeGestationalNote.
  ///
  /// In en, this message translates to:
  /// **'Gestational mode adds a measurement schedule you can edit. It does not apply a universal clinical protocol. Enter the times and targets your care team gave you.'**
  String get modeGestationalNote;

  /// No description provided for @nameTitle.
  ///
  /// In en, this message translates to:
  /// **'What should we call you?'**
  String get nameTitle;

  /// No description provided for @nameBody.
  ///
  /// In en, this message translates to:
  /// **'A name is optional. It stays on this device unless you later choose an account.'**
  String get nameBody;

  /// No description provided for @nameHint.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get nameHint;

  /// No description provided for @finishTitle.
  ///
  /// In en, this message translates to:
  /// **'You are ready to record'**
  String get finishTitle;

  /// No description provided for @finishBody.
  ///
  /// In en, this message translates to:
  /// **'Logging works offline. An account is only for sync, and you can skip it.'**
  String get finishBody;

  /// No description provided for @guestModeNote.
  ///
  /// In en, this message translates to:
  /// **'Continue without an account'**
  String get guestModeNote;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileTitle;

  /// No description provided for @displayName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get displayName;

  /// No description provided for @diabetesContext.
  ///
  /// In en, this message translates to:
  /// **'Diabetes context'**
  String get diabetesContext;

  /// No description provided for @glucoseUnit.
  ///
  /// In en, this message translates to:
  /// **'Glucose unit'**
  String get glucoseUnit;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'Match the device'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @deleteLocalData.
  ///
  /// In en, this message translates to:
  /// **'Delete data on this device'**
  String get deleteLocalData;

  /// No description provided for @deleteLocalDataTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete the local log?'**
  String get deleteLocalDataTitle;

  /// No description provided for @deleteLocalDataBody.
  ///
  /// In en, this message translates to:
  /// **'This removes the profile and every reading, dose, meal, ketone, reminder, and target stored on this device. It cannot be undone here.'**
  String get deleteLocalDataBody;

  /// No description provided for @insulinDoseUnit.
  ///
  /// In en, this message translates to:
  /// **'Insulin dose unit'**
  String get insulinDoseUnit;

  /// No description provided for @insulinDoseUnitHint.
  ///
  /// In en, this message translates to:
  /// **'This is a label you choose, usually IU. The app does not calculate a dose.'**
  String get insulinDoseUnitHint;

  /// No description provided for @account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// No description provided for @privacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get privacy;

  /// No description provided for @signedOutLocal.
  ///
  /// In en, this message translates to:
  /// **'Stored only on this device'**
  String get signedOutLocal;

  /// No description provided for @homeEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing recorded today'**
  String get homeEmptyTitle;

  /// No description provided for @homeEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'A reading, dose, meal, or ketone will show up here.'**
  String get homeEmptyBody;

  /// No description provided for @glucoseEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No glucose readings yet'**
  String get glucoseEmptyTitle;

  /// No description provided for @glucoseEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Add a value, the time, and the context. A single reading is a record, not a diagnosis.'**
  String get glucoseEmptyBody;

  /// No description provided for @insulinEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No insulin recorded yet'**
  String get insulinEmptyTitle;

  /// No description provided for @insulinEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Save the insulin names you use, then record a dose when you take it. A reminder is only a prompt.'**
  String get insulinEmptyBody;

  /// No description provided for @insightsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Not enough history for a summary'**
  String get insightsEmptyTitle;

  /// No description provided for @insightsEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Summaries describe the records in the dates you choose. They do not recommend a change in treatment.'**
  String get insightsEmptyBody;

  /// No description provided for @addGlucose.
  ///
  /// In en, this message translates to:
  /// **'Add glucose'**
  String get addGlucose;

  /// No description provided for @glucoseValue.
  ///
  /// In en, this message translates to:
  /// **'Glucose value'**
  String get glucoseValue;

  /// No description provided for @glucoseWhen.
  ///
  /// In en, this message translates to:
  /// **'Date and time'**
  String get glucoseWhen;

  /// No description provided for @glucoseContext.
  ///
  /// In en, this message translates to:
  /// **'Context'**
  String get glucoseContext;

  /// No description provided for @contextFasting.
  ///
  /// In en, this message translates to:
  /// **'Fasting'**
  String get contextFasting;

  /// No description provided for @contextBeforeMeal.
  ///
  /// In en, this message translates to:
  /// **'Before meal'**
  String get contextBeforeMeal;

  /// No description provided for @contextAfterMeal.
  ///
  /// In en, this message translates to:
  /// **'After meal'**
  String get contextAfterMeal;

  /// No description provided for @contextBedtime.
  ///
  /// In en, this message translates to:
  /// **'Bedtime'**
  String get contextBedtime;

  /// No description provided for @contextCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get contextCustom;

  /// No description provided for @customContextLabel.
  ///
  /// In en, this message translates to:
  /// **'Custom label'**
  String get customContextLabel;

  /// No description provided for @glucoseHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get glucoseHistory;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All contexts'**
  String get filterAll;

  /// No description provided for @editGlucose.
  ///
  /// In en, this message translates to:
  /// **'Edit glucose'**
  String get editGlucose;

  /// No description provided for @deleteGlucoseTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this reading?'**
  String get deleteGlucoseTitle;

  /// No description provided for @deleteRecordBody.
  ///
  /// In en, this message translates to:
  /// **'The record is hidden from your log. A signed-in sync can share that deletion with your account.'**
  String get deleteRecordBody;

  /// No description provided for @valueOutOfRange.
  ///
  /// In en, this message translates to:
  /// **'Enter a value from {min} to {max} {unit}. This check catches typing mistakes. It is not a target range.'**
  String valueOutOfRange(String min, String max, String unit);

  /// No description provided for @futureTimeError.
  ///
  /// In en, this message translates to:
  /// **'The time cannot be more than five minutes in the future.'**
  String get futureTimeError;

  /// No description provided for @linkedMeal.
  ///
  /// In en, this message translates to:
  /// **'Linked meal'**
  String get linkedMeal;

  /// No description provided for @noMealLink.
  ///
  /// In en, this message translates to:
  /// **'No linked meal'**
  String get noMealLink;

  /// No description provided for @recordedUnit.
  ///
  /// In en, this message translates to:
  /// **'Entered as {unit}'**
  String recordedUnit(String unit);

  /// No description provided for @addInsulin.
  ///
  /// In en, this message translates to:
  /// **'Add insulin'**
  String get addInsulin;

  /// No description provided for @insulinTypes.
  ///
  /// In en, this message translates to:
  /// **'Insulin names'**
  String get insulinTypes;

  /// No description provided for @insulinReminders.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get insulinReminders;

  /// No description provided for @doseHistory.
  ///
  /// In en, this message translates to:
  /// **'Dose history'**
  String get doseHistory;

  /// No description provided for @insulinName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get insulinName;

  /// No description provided for @insulinCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get insulinCategory;

  /// No description provided for @insulinDose.
  ///
  /// In en, this message translates to:
  /// **'Dose'**
  String get insulinDose;

  /// No description provided for @doseUnit.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get doseUnit;

  /// No description provided for @injectionSite.
  ///
  /// In en, this message translates to:
  /// **'Injection site'**
  String get injectionSite;

  /// No description provided for @addType.
  ///
  /// In en, this message translates to:
  /// **'Add an insulin name'**
  String get addType;

  /// No description provided for @editType.
  ///
  /// In en, this message translates to:
  /// **'Edit insulin name'**
  String get editType;

  /// No description provided for @typeNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter the name you want to see in the log.'**
  String get typeNameRequired;

  /// No description provided for @reminderTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Reminder title'**
  String get reminderTitleLabel;

  /// No description provided for @reminderTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get reminderTime;

  /// No description provided for @reminderDays.
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get reminderDays;

  /// No description provided for @reminderEnabled.
  ///
  /// In en, this message translates to:
  /// **'Enabled'**
  String get reminderEnabled;

  /// No description provided for @reminderPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get reminderPaused;

  /// No description provided for @reminderPromptNote.
  ///
  /// In en, this message translates to:
  /// **'This is a prompt you created. It is not a record that a dose was taken, and it is not a dose instruction.'**
  String get reminderPromptNote;

  /// No description provided for @acknowledgeReminder.
  ///
  /// In en, this message translates to:
  /// **'Mark as seen'**
  String get acknowledgeReminder;

  /// No description provided for @acknowledgedToday.
  ///
  /// In en, this message translates to:
  /// **'Seen today'**
  String get acknowledgedToday;

  /// No description provided for @plannedReminder.
  ///
  /// In en, this message translates to:
  /// **'Planned prompt'**
  String get plannedReminder;

  /// No description provided for @recordedDose.
  ///
  /// In en, this message translates to:
  /// **'Recorded dose'**
  String get recordedDose;

  /// No description provided for @doseOutOfRange.
  ///
  /// In en, this message translates to:
  /// **'Enter a dose greater than 0 and at most 300. This is an entry check, not a recommended dose.'**
  String get doseOutOfRange;

  /// No description provided for @noTypesYet.
  ///
  /// In en, this message translates to:
  /// **'Add an insulin name before you record a dose.'**
  String get noTypesYet;

  /// No description provided for @pickAtLeastOneDay.
  ///
  /// In en, this message translates to:
  /// **'Choose at least one day.'**
  String get pickAtLeastOneDay;

  /// No description provided for @dayMon.
  ///
  /// In en, this message translates to:
  /// **'Mon'**
  String get dayMon;

  /// No description provided for @dayTue.
  ///
  /// In en, this message translates to:
  /// **'Tue'**
  String get dayTue;

  /// No description provided for @dayWed.
  ///
  /// In en, this message translates to:
  /// **'Wed'**
  String get dayWed;

  /// No description provided for @dayThu.
  ///
  /// In en, this message translates to:
  /// **'Thu'**
  String get dayThu;

  /// No description provided for @dayFri.
  ///
  /// In en, this message translates to:
  /// **'Fri'**
  String get dayFri;

  /// No description provided for @daySat.
  ///
  /// In en, this message translates to:
  /// **'Sat'**
  String get daySat;

  /// No description provided for @daySun.
  ///
  /// In en, this message translates to:
  /// **'Sun'**
  String get daySun;

  /// No description provided for @meals.
  ///
  /// In en, this message translates to:
  /// **'Meals'**
  String get meals;

  /// No description provided for @addMeal.
  ///
  /// In en, this message translates to:
  /// **'Add meal'**
  String get addMeal;

  /// No description provided for @editMeal.
  ///
  /// In en, this message translates to:
  /// **'Edit meal'**
  String get editMeal;

  /// No description provided for @mealLabel.
  ///
  /// In en, this message translates to:
  /// **'Meal'**
  String get mealLabel;

  /// No description provided for @mealFoods.
  ///
  /// In en, this message translates to:
  /// **'Foods'**
  String get mealFoods;

  /// No description provided for @mealCarbs.
  ///
  /// In en, this message translates to:
  /// **'Carbohydrate grams'**
  String get mealCarbs;

  /// No description provided for @mealEmpty.
  ///
  /// In en, this message translates to:
  /// **'No meals in this list.'**
  String get mealEmpty;

  /// No description provided for @carbsInvalid.
  ///
  /// In en, this message translates to:
  /// **'Carbohydrate grams must be from 0 to 1000, or left empty.'**
  String get carbsInvalid;

  /// No description provided for @ketones.
  ///
  /// In en, this message translates to:
  /// **'Ketones'**
  String get ketones;

  /// No description provided for @addKetone.
  ///
  /// In en, this message translates to:
  /// **'Add ketones'**
  String get addKetone;

  /// No description provided for @editKetone.
  ///
  /// In en, this message translates to:
  /// **'Edit ketones'**
  String get editKetone;

  /// No description provided for @ketoneValue.
  ///
  /// In en, this message translates to:
  /// **'Ketone value'**
  String get ketoneValue;

  /// No description provided for @ketoneUnit.
  ///
  /// In en, this message translates to:
  /// **'mmol/L'**
  String get ketoneUnit;

  /// No description provided for @ketoneEmpty.
  ///
  /// In en, this message translates to:
  /// **'No ketone readings yet.'**
  String get ketoneEmpty;

  /// No description provided for @ketoneNoAdvice.
  ///
  /// In en, this message translates to:
  /// **'The value is shown as you entered it. This screen does not interpret it or suggest treatment.'**
  String get ketoneNoAdvice;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @quickActions.
  ///
  /// In en, this message translates to:
  /// **'Add a record'**
  String get quickActions;

  /// No description provided for @nextReminders.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get nextReminders;

  /// No description provided for @noReminders.
  ///
  /// In en, this message translates to:
  /// **'No reminders yet. You can add one from Insulin.'**
  String get noReminders;

  /// No description provided for @lastGlucose.
  ///
  /// In en, this message translates to:
  /// **'Latest glucose'**
  String get lastGlucose;

  /// No description provided for @noReadingsToday.
  ///
  /// In en, this message translates to:
  /// **'No glucose recorded today.'**
  String get noReadingsToday;

  /// No description provided for @gdmSchedule.
  ///
  /// In en, this message translates to:
  /// **'Today\'s measurement slots'**
  String get gdmSchedule;

  /// No description provided for @gdmSlotDone.
  ///
  /// In en, this message translates to:
  /// **'Recorded'**
  String get gdmSlotDone;

  /// No description provided for @gdmSlotOpen.
  ///
  /// In en, this message translates to:
  /// **'Not recorded'**
  String get gdmSlotOpen;

  /// No description provided for @gdmNoSchedule.
  ///
  /// In en, this message translates to:
  /// **'No measurement slots yet. Add the times your care team asked for.'**
  String get gdmNoSchedule;

  /// No description provided for @gdmTitle.
  ///
  /// In en, this message translates to:
  /// **'Gestational setup'**
  String get gdmTitle;

  /// No description provided for @gdmIntro.
  ///
  /// In en, this message translates to:
  /// **'These fields describe your pregnancy log. They are not a diagnosis and they do not set a treatment.'**
  String get gdmIntro;

  /// No description provided for @dueDate.
  ///
  /// In en, this message translates to:
  /// **'Due date'**
  String get dueDate;

  /// No description provided for @dueDateOptional.
  ///
  /// In en, this message translates to:
  /// **'Leave this empty if you prefer not to store a due date.'**
  String get dueDateOptional;

  /// No description provided for @clearDueDate.
  ///
  /// In en, this message translates to:
  /// **'Clear due date'**
  String get clearDueDate;

  /// No description provided for @postMealInterval.
  ///
  /// In en, this message translates to:
  /// **'Minutes after a meal'**
  String get postMealInterval;

  /// No description provided for @postMealIntervalHelp.
  ///
  /// In en, this message translates to:
  /// **'Used only as a label on after-meal slots. Choose the interval your care team uses.'**
  String get postMealIntervalHelp;

  /// No description provided for @measurementSlots.
  ///
  /// In en, this message translates to:
  /// **'Measurement slots'**
  String get measurementSlots;

  /// No description provided for @addSlot.
  ///
  /// In en, this message translates to:
  /// **'Add a slot'**
  String get addSlot;

  /// No description provided for @slotLabel.
  ///
  /// In en, this message translates to:
  /// **'Slot label'**
  String get slotLabel;

  /// No description provided for @useStarterTemplate.
  ///
  /// In en, this message translates to:
  /// **'Use a starting list'**
  String get useStarterTemplate;

  /// No description provided for @starterTemplateWarning.
  ///
  /// In en, this message translates to:
  /// **'This list is a blank starting point: fasting, after breakfast, after lunch, and after dinner. It is not a medical protocol. Change it to match your care team.'**
  String get starterTemplateWarning;

  /// No description provided for @appointmentNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes for appointments'**
  String get appointmentNotes;

  /// No description provided for @targets.
  ///
  /// In en, this message translates to:
  /// **'Target ranges'**
  String get targets;

  /// No description provided for @addTarget.
  ///
  /// In en, this message translates to:
  /// **'Add a target range'**
  String get addTarget;

  /// No description provided for @editTarget.
  ///
  /// In en, this message translates to:
  /// **'Edit target range'**
  String get editTarget;

  /// No description provided for @targetLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get targetLow;

  /// No description provided for @targetHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get targetHigh;

  /// No description provided for @targetContext.
  ///
  /// In en, this message translates to:
  /// **'Applies to'**
  String get targetContext;

  /// No description provided for @targetGeneral.
  ///
  /// In en, this message translates to:
  /// **'Any context without its own range'**
  String get targetGeneral;

  /// No description provided for @targetSource.
  ///
  /// In en, this message translates to:
  /// **'Where this range came from'**
  String get targetSource;

  /// No description provided for @targetSourceHint.
  ///
  /// In en, this message translates to:
  /// **'For example, the clinic name and the date they gave it to you.'**
  String get targetSourceHint;

  /// No description provided for @targetInvalid.
  ///
  /// In en, this message translates to:
  /// **'The low value must be less than the high value, and both must be greater than zero.'**
  String get targetInvalid;

  /// No description provided for @targetSourceRequired.
  ///
  /// In en, this message translates to:
  /// **'Add a short note about who provided this range.'**
  String get targetSourceRequired;

  /// No description provided for @noTargets.
  ///
  /// In en, this message translates to:
  /// **'No target range is configured. Time in range stays hidden until you enter one.'**
  String get noTargets;

  /// No description provided for @belowRange.
  ///
  /// In en, this message translates to:
  /// **'Below range'**
  String get belowRange;

  /// No description provided for @inRange.
  ///
  /// In en, this message translates to:
  /// **'In range'**
  String get inRange;

  /// No description provided for @aboveRange.
  ///
  /// In en, this message translates to:
  /// **'Above range'**
  String get aboveRange;

  /// No description provided for @noTarget.
  ///
  /// In en, this message translates to:
  /// **'No target'**
  String get noTarget;

  /// No description provided for @targetContextHelp.
  ///
  /// In en, this message translates to:
  /// **'A target is context for your own chart. It does not mean a reading is safe or unsafe.'**
  String get targetContextHelp;

  /// No description provided for @rangeDay.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get rangeDay;

  /// No description provided for @rangeWeek.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get rangeWeek;

  /// No description provided for @rangeMonth.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get rangeMonth;

  /// No description provided for @readingsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No readings} one{1 reading} other{{count} readings}}'**
  String readingsCount(int count);

  /// No description provided for @averageLabel.
  ///
  /// In en, this message translates to:
  /// **'Average'**
  String get averageLabel;

  /// No description provided for @timeInRange.
  ///
  /// In en, this message translates to:
  /// **'Time in range'**
  String get timeInRange;

  /// No description provided for @insufficientForRange.
  ///
  /// In en, this message translates to:
  /// **'Fewer than 3 readings have a target, so the time-in-range share is not shown.'**
  String get insufficientForRange;

  /// No description provided for @noTargetCaveat.
  ///
  /// In en, this message translates to:
  /// **'No target range applies to these readings, so time in range is not shown.'**
  String get noTargetCaveat;

  /// No description provided for @insightDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'This summary describes recorded values. It is not a diagnosis or a treatment recommendation.'**
  String get insightDisclaimer;

  /// No description provided for @exportPdf.
  ///
  /// In en, this message translates to:
  /// **'Export PDF'**
  String get exportPdf;

  /// No description provided for @exportXlsx.
  ///
  /// In en, this message translates to:
  /// **'Export spreadsheet'**
  String get exportXlsx;

  /// No description provided for @exportCsv.
  ///
  /// In en, this message translates to:
  /// **'Export CSV'**
  String get exportCsv;

  /// No description provided for @printReport.
  ///
  /// In en, this message translates to:
  /// **'Print'**
  String get printReport;

  /// No description provided for @reportTitle.
  ///
  /// In en, this message translates to:
  /// **'Diabetes Companion report'**
  String get reportTitle;

  /// No description provided for @generatedOn.
  ///
  /// In en, this message translates to:
  /// **'Generated {date}'**
  String generatedOn(String date);

  /// No description provided for @profileContext.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileContext;

  /// No description provided for @missingDataCaveat.
  ///
  /// In en, this message translates to:
  /// **'Gaps are simply times with no record. They are not estimated.'**
  String get missingDataCaveat;

  /// No description provided for @dateRangeLabel.
  ///
  /// In en, this message translates to:
  /// **'{start} – {end}'**
  String dateRangeLabel(String start, String end);

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create an account'**
  String get createAccount;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @passwordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Use at least 8 characters.'**
  String get passwordTooShort;

  /// No description provided for @invalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address.'**
  String get invalidEmail;

  /// No description provided for @accountLocalNote.
  ///
  /// In en, this message translates to:
  /// **'Without an account, the log stays on this device. Creating an account turns on sync for this profile.'**
  String get accountLocalNote;

  /// No description provided for @syncNow.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get syncNow;

  /// No description provided for @syncIdle.
  ///
  /// In en, this message translates to:
  /// **'Sync is waiting for a connection or an account.'**
  String get syncIdle;

  /// No description provided for @syncOffline.
  ///
  /// In en, this message translates to:
  /// **'You are offline. New records stay on this device until sync can run.'**
  String get syncOffline;

  /// No description provided for @syncSuccess.
  ///
  /// In en, this message translates to:
  /// **'Sync finished.'**
  String get syncSuccess;

  /// No description provided for @lastSynced.
  ///
  /// In en, this message translates to:
  /// **'Last sync {when}'**
  String lastSynced(String when);

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get deleteAccount;

  /// No description provided for @deleteAccountBody.
  ///
  /// In en, this message translates to:
  /// **'This deletes the account and the synced copy on the server. Records on this device stay until you delete local data.'**
  String get deleteAccountBody;

  /// No description provided for @conflicts.
  ///
  /// In en, this message translates to:
  /// **'Sync conflicts'**
  String get conflicts;

  /// No description provided for @conflictTitle.
  ///
  /// In en, this message translates to:
  /// **'Two versions of one record'**
  String get conflictTitle;

  /// No description provided for @keepMine.
  ///
  /// In en, this message translates to:
  /// **'Keep this device'**
  String get keepMine;

  /// No description provided for @keepTheirs.
  ///
  /// In en, this message translates to:
  /// **'Keep the server copy'**
  String get keepTheirs;

  /// No description provided for @conflictHelp.
  ///
  /// In en, this message translates to:
  /// **'Both copies stay until you choose. The app will not drop a health record on its own.'**
  String get conflictHelp;

  /// No description provided for @noConflicts.
  ///
  /// In en, this message translates to:
  /// **'No conflicts to resolve.'**
  String get noConflicts;

  /// No description provided for @providersUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Google and Apple sign-in are not available in this build.'**
  String get providersUnavailable;

  /// No description provided for @privacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get privacyTitle;

  /// No description provided for @privacyBody.
  ///
  /// In en, this message translates to:
  /// **'The log is stored on this device. It is sent to your account only after you sign in and sync. It is not used for advertising.'**
  String get privacyBody;

  /// No description provided for @whatStaysOnDevice.
  ///
  /// In en, this message translates to:
  /// **'On this device: profile, readings, doses, meals, ketones, reminders, targets, and the sync queue.'**
  String get whatStaysOnDevice;

  /// No description provided for @whatIsSent.
  ///
  /// In en, this message translates to:
  /// **'After sign-in: the same health records, plus your email. The password is stored only as a hash on the server.'**
  String get whatIsSent;

  /// No description provided for @exportIncludes.
  ///
  /// In en, this message translates to:
  /// **'An export includes the unit, the dates, the profile context, and the time it was created.'**
  String get exportIncludes;

  /// No description provided for @serverRejected.
  ///
  /// In en, this message translates to:
  /// **'The server did not accept that. Check the fields and try again.'**
  String get serverRejected;

  /// No description provided for @authFailed.
  ///
  /// In en, this message translates to:
  /// **'The email or password was not accepted.'**
  String get authFailed;

  /// No description provided for @displayConverted.
  ///
  /// In en, this message translates to:
  /// **'Shown in {unit}'**
  String displayConverted(String unit);

  /// No description provided for @openMeals.
  ///
  /// In en, this message translates to:
  /// **'Meals'**
  String get openMeals;

  /// No description provided for @openKetones.
  ///
  /// In en, this message translates to:
  /// **'Ketones'**
  String get openKetones;

  /// No description provided for @openTargets.
  ///
  /// In en, this message translates to:
  /// **'Target ranges'**
  String get openTargets;

  /// No description provided for @openGdm.
  ///
  /// In en, this message translates to:
  /// **'Gestational setup'**
  String get openGdm;

  /// No description provided for @openConflicts.
  ///
  /// In en, this message translates to:
  /// **'Sync conflicts'**
  String get openConflicts;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es', 'ru', 'uk'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'ru':
      return AppLocalizationsRu();
    case 'uk':
      return AppLocalizationsUk();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
