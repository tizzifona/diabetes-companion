// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Diabetes Companion';

  @override
  String get safetyBoundary =>
      'Esta aplicación guarda lo que usted anota. No diagnostica, no prescribe y no indica cambiar una dosis ni un tratamiento. Hable con su equipo médico sobre los objetivos y las decisiones.';

  @override
  String get continueAction => 'Continuar';

  @override
  String get backAction => 'Atrás';

  @override
  String get saveAction => 'Guardar';

  @override
  String get cancelAction => 'Cancelar';

  @override
  String get deleteAction => 'Eliminar';

  @override
  String get editAction => 'Editar';

  @override
  String get closeAction => 'Cerrar';

  @override
  String get optional => 'Opcional';

  @override
  String get notes => 'Notas';

  @override
  String get requiredField => 'Este campo es obligatorio.';

  @override
  String get enterANumber => 'Escriba un número.';

  @override
  String get savedMessage => 'Guardado en este dispositivo.';

  @override
  String get somethingWentWrong =>
      'No se ha podido guardar. El resto de los registros no ha cambiado.';

  @override
  String stepProgress(int current, int total) {
    return 'Paso $current de $total';
  }

  @override
  String get tabHome => 'Inicio';

  @override
  String get tabGlucose => 'Glucosa';

  @override
  String get tabInsulin => 'Insulina';

  @override
  String get tabInsights => 'Resumen';

  @override
  String get tabProfile => 'Perfil';

  @override
  String get onboardingWelcomeTitle => 'Un diario más tranquilo';

  @override
  String get onboardingWelcomeBody =>
      'Anote glucosa, insulina, comidas y cetonas en un solo lugar. Puede usar la aplicación sin cuenta, también sin conexión.';

  @override
  String get languageTitle => 'Idioma';

  @override
  String get languageBody => 'Puede cambiarlo más tarde en Perfil.';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageRussian => 'Русский';

  @override
  String get languageSpanish => 'Español';

  @override
  String get languageUkrainian => 'Українська';

  @override
  String get unitTitle => 'Unidad de glucosa';

  @override
  String get unitBody =>
      'Cada lectura guarda la unidad con la que se anotó. Cambiarla después solo modifica cómo se muestra. No reescribe el historial.';

  @override
  String get unitMmol => 'mmol/L';

  @override
  String get unitMgdl => 'mg/dL';

  @override
  String get modeTitle => '¿Qué contexto debe seguir este diario?';

  @override
  String get modeBody => 'Esto prepara el uso diario. No es un diagnóstico.';

  @override
  String get modeType1 => 'Diabetes tipo 1';

  @override
  String get modeType2 => 'Diabetes tipo 2';

  @override
  String get modeGestational => 'Diabetes gestacional';

  @override
  String get modeOther => 'Otra diabetes tratada con insulina';

  @override
  String get modeGestationalNote =>
      'El modo gestacional añade un horario de mediciones que usted puede editar. No aplica un protocolo clínico universal. Escriba los horarios y los objetivos que le dio su equipo médico.';

  @override
  String get nameTitle => '¿Cómo quiere que le llamemos?';

  @override
  String get nameBody =>
      'El nombre es opcional. Permanece en este dispositivo hasta que usted decida crear una cuenta.';

  @override
  String get nameHint => 'Nombre';

  @override
  String get finishTitle => 'Ya puede anotar';

  @override
  String get finishBody =>
      'El registro funciona sin conexión. La cuenta solo sirve para sincronizar, y puede omitirla.';

  @override
  String get guestModeNote => 'Continuar sin cuenta';

  @override
  String get profileTitle => 'Perfil';

  @override
  String get displayName => 'Nombre';

  @override
  String get diabetesContext => 'Contexto de la diabetes';

  @override
  String get glucoseUnit => 'Unidad de glucosa';

  @override
  String get appearance => 'Apariencia';

  @override
  String get themeSystem => 'Como el dispositivo';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get language => 'Idioma';

  @override
  String get deleteLocalData => 'Eliminar los datos de este dispositivo';

  @override
  String get deleteLocalDataTitle => '¿Eliminar el diario local?';

  @override
  String get deleteLocalDataBody =>
      'Se eliminan el perfil y todas las glucosas, dosis, comidas, cetonas, recordatorios y objetivos guardados en este dispositivo. Aquí no se puede deshacer.';

  @override
  String get insulinDoseUnit => 'Unidad de la dosis de insulina';

  @override
  String get insulinDoseUnitHint =>
      'Es una etiqueta que usted elige, normalmente UI. La aplicación no calcula una dosis.';

  @override
  String get account => 'Cuenta';

  @override
  String get privacy => 'Privacidad';

  @override
  String get signedOutLocal => 'Guardado solo en este dispositivo';

  @override
  String get homeEmptyTitle => 'Hoy no hay registros';

  @override
  String get homeEmptyBody =>
      'Aquí aparecerá una glucosa, una dosis, una comida o unas cetonas.';

  @override
  String get glucoseEmptyTitle => 'Aún no hay glucosas';

  @override
  String get glucoseEmptyBody =>
      'Añada un valor, la hora y el contexto. Una lectura es un registro, no un diagnóstico.';

  @override
  String get insulinEmptyTitle => 'Aún no hay insulina';

  @override
  String get insulinEmptyBody =>
      'Guarde los nombres de insulina que usa y anote la dosis cuando se la administre. Un recordatorio es solo un aviso.';

  @override
  String get insightsEmptyTitle =>
      'Todavía no hay bastante historia para un resumen';

  @override
  String get insightsEmptyBody =>
      'Los resúmenes describen los registros de las fechas elegidas. No recomiendan cambiar el tratamiento.';

  @override
  String get addGlucose => 'Añadir glucosa';

  @override
  String get glucoseValue => 'Valor de glucosa';

  @override
  String get glucoseWhen => 'Fecha y hora';

  @override
  String get glucoseContext => 'Contexto';

  @override
  String get contextFasting => 'En ayunas';

  @override
  String get contextBeforeMeal => 'Antes de la comida';

  @override
  String get contextAfterMeal => 'Después de la comida';

  @override
  String get contextBedtime => 'Al acostarse';

  @override
  String get contextCustom => 'Personalizado';

  @override
  String get customContextLabel => 'Etiqueta personalizada';

  @override
  String get glucoseHistory => 'Historial';

  @override
  String get filterAll => 'Todos los contextos';

  @override
  String get editGlucose => 'Editar glucosa';

  @override
  String get deleteGlucoseTitle => '¿Eliminar esta lectura?';

  @override
  String get deleteRecordBody =>
      'El registro deja de verse en el diario. Si ha iniciado sesión, la sincronización puede compartir esa eliminación.';

  @override
  String valueOutOfRange(String min, String max, String unit) {
    return 'Escriba un valor entre $min y $max $unit. Esta comprobación detecta errores al escribir. No es un rango objetivo.';
  }

  @override
  String get futureTimeError =>
      'La hora no puede adelantarse más de cinco minutos.';

  @override
  String get linkedMeal => 'Comida vinculada';

  @override
  String get noMealLink => 'Sin comida vinculada';

  @override
  String recordedUnit(String unit) {
    return 'Anotado en $unit';
  }

  @override
  String get addInsulin => 'Añadir insulina';

  @override
  String get insulinTypes => 'Nombres de insulina';

  @override
  String get insulinReminders => 'Recordatorios';

  @override
  String get doseHistory => 'Historial de dosis';

  @override
  String get insulinName => 'Nombre';

  @override
  String get insulinCategory => 'Categoría';

  @override
  String get insulinDose => 'Dosis';

  @override
  String get doseUnit => 'Unidad';

  @override
  String get injectionSite => 'Lugar de inyección';

  @override
  String get addType => 'Añadir un nombre de insulina';

  @override
  String get editType => 'Editar nombre de insulina';

  @override
  String get typeNameRequired =>
      'Escriba el nombre que quiere ver en el diario.';

  @override
  String get reminderTitleLabel => 'Título del recordatorio';

  @override
  String get reminderTime => 'Hora';

  @override
  String get reminderDays => 'Días';

  @override
  String get reminderEnabled => 'Activado';

  @override
  String get reminderPaused => 'En pausa';

  @override
  String get reminderPromptNote =>
      'Este aviso lo ha creado usted. No consta que se haya administrado una dosis y no es una instrucción de dosis.';

  @override
  String get acknowledgeReminder => 'Marcar como visto';

  @override
  String get acknowledgedToday => 'Visto hoy';

  @override
  String get plannedReminder => 'Aviso previsto';

  @override
  String get recordedDose => 'Dosis anotada';

  @override
  String get doseOutOfRange =>
      'Escriba una dosis mayor que 0 y como máximo 300. Es un control de escritura, no una dosis recomendada.';

  @override
  String get noTypesYet =>
      'Añada un nombre de insulina antes de anotar una dosis.';

  @override
  String get pickAtLeastOneDay => 'Elija al menos un día.';

  @override
  String get dayMon => 'Lun';

  @override
  String get dayTue => 'Mar';

  @override
  String get dayWed => 'Mié';

  @override
  String get dayThu => 'Jue';

  @override
  String get dayFri => 'Vie';

  @override
  String get daySat => 'Sáb';

  @override
  String get daySun => 'Dom';

  @override
  String get meals => 'Comidas';

  @override
  String get addMeal => 'Añadir comida';

  @override
  String get editMeal => 'Editar comida';

  @override
  String get mealLabel => 'Comida';

  @override
  String get mealFoods => 'Alimentos';

  @override
  String get mealCarbs => 'Gramos de hidratos';

  @override
  String get mealEmpty => 'No hay comidas en esta lista.';

  @override
  String get carbsInvalid =>
      'Los gramos de hidratos deben estar entre 0 y 1000, o dejarse en blanco.';

  @override
  String get ketones => 'Cetonas';

  @override
  String get addKetone => 'Añadir cetonas';

  @override
  String get editKetone => 'Editar cetonas';

  @override
  String get ketoneValue => 'Valor de cetonas';

  @override
  String get ketoneUnit => 'mmol/L';

  @override
  String get ketoneEmpty => 'Aún no hay cetonas.';

  @override
  String get ketoneNoAdvice =>
      'Se muestra el valor que usted anotó. Esta pantalla no lo interpreta ni propone un tratamiento.';

  @override
  String get today => 'Hoy';

  @override
  String get quickActions => 'Añadir un registro';

  @override
  String get nextReminders => 'Recordatorios';

  @override
  String get noReminders =>
      'Aún no hay recordatorios. Puede añadir uno desde Insulina.';

  @override
  String get lastGlucose => 'Última glucosa';

  @override
  String get noReadingsToday => 'Hoy no hay glucosa anotada.';

  @override
  String get gdmSchedule => 'Mediciones de hoy';

  @override
  String get gdmSlotDone => 'Anotada';

  @override
  String get gdmSlotOpen => 'Sin anotar';

  @override
  String get gdmNoSchedule =>
      'Aún no hay horarios. Añada las horas que le pidió su equipo médico.';

  @override
  String get gdmTitle => 'Configuración gestacional';

  @override
  String get gdmIntro =>
      'Estos campos describen el diario del embarazo. No son un diagnóstico ni un tratamiento.';

  @override
  String get dueDate => 'Fecha probable de parto';

  @override
  String get dueDateOptional =>
      'Déjela vacía si prefiere no guardar una fecha.';

  @override
  String get clearDueDate => 'Borrar la fecha';

  @override
  String get postMealInterval => 'Minutos después de la comida';

  @override
  String get postMealIntervalHelp =>
      'Solo sirve como etiqueta de los horarios posteriores a la comida. Elija el intervalo que usa su equipo.';

  @override
  String get measurementSlots => 'Horarios de medición';

  @override
  String get addSlot => 'Añadir un horario';

  @override
  String get slotLabel => 'Nombre del horario';

  @override
  String get useStarterTemplate => 'Usar una lista inicial';

  @override
  String get starterTemplateWarning =>
      'Esta lista es un punto de partida: en ayunas, después del desayuno, después de la comida y después de la cena. No es un protocolo médico. Ajústela a su equipo.';

  @override
  String get appointmentNotes => 'Notas para las citas';

  @override
  String get targets => 'Rangos objetivo';

  @override
  String get addTarget => 'Añadir un rango objetivo';

  @override
  String get editTarget => 'Editar rango objetivo';

  @override
  String get targetLow => 'Límite bajo';

  @override
  String get targetHigh => 'Límite alto';

  @override
  String get targetContext => 'Se aplica a';

  @override
  String get targetGeneral => 'Cualquier contexto sin rango propio';

  @override
  String get targetSource => 'De dónde viene este rango';

  @override
  String get targetSourceHint =>
      'Por ejemplo, el centro y la fecha en que se lo indicaron.';

  @override
  String get targetInvalid =>
      'El valor bajo debe ser menor que el alto, y ambos deben ser mayores que cero.';

  @override
  String get targetSourceRequired =>
      'Añada una nota breve sobre quién indicó este rango.';

  @override
  String get noTargets =>
      'No hay un rango objetivo. El tiempo en rango permanece oculto hasta que usted lo escriba.';

  @override
  String get belowRange => 'Por debajo del rango';

  @override
  String get inRange => 'En el rango';

  @override
  String get aboveRange => 'Por encima del rango';

  @override
  String get noTarget => 'Sin objetivo';

  @override
  String get targetContextHelp =>
      'Un objetivo es contexto para su gráfico. No significa que una lectura sea segura o insegura.';

  @override
  String get rangeDay => 'Día';

  @override
  String get rangeWeek => 'Semana';

  @override
  String get rangeMonth => 'Mes';

  @override
  String readingsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count registros',
      one: '$count registro',
      zero: 'No hay registros',
    );
    return '$_temp0';
  }

  @override
  String get averageLabel => 'Media';

  @override
  String get timeInRange => 'Tiempo en rango';

  @override
  String get insufficientForRange =>
      'Menos de 3 lecturas tienen objetivo, así que no se muestra el porcentaje de tiempo en rango.';

  @override
  String get noTargetCaveat =>
      'Ningún rango objetivo se aplica a estas lecturas, así que no se muestra el tiempo en rango.';

  @override
  String get insightDisclaimer =>
      'Este resumen describe valores anotados. No es un diagnóstico ni una recomendación de tratamiento.';

  @override
  String get exportPdf => 'Exportar PDF';

  @override
  String get exportXlsx => 'Exportar hoja de cálculo';

  @override
  String get exportCsv => 'Exportar CSV';

  @override
  String get printReport => 'Imprimir';

  @override
  String get reportTitle => 'Informe de Diabetes Companion';

  @override
  String generatedOn(String date) {
    return 'Generado el $date';
  }

  @override
  String get profileContext => 'Perfil';

  @override
  String get missingDataCaveat =>
      'Los huecos son momentos sin registro. No se estiman.';

  @override
  String dateRangeLabel(String start, String end) {
    return '$start – $end';
  }

  @override
  String get createAccount => 'Crear una cuenta';

  @override
  String get signIn => 'Iniciar sesión';

  @override
  String get signOut => 'Cerrar sesión';

  @override
  String get email => 'Correo electrónico';

  @override
  String get password => 'Contraseña';

  @override
  String get passwordTooShort => 'Use al menos 8 caracteres.';

  @override
  String get invalidEmail => 'Escriba un correo válido.';

  @override
  String get accountLocalNote =>
      'Sin cuenta, el diario permanece en este dispositivo. Crear una cuenta activa la sincronización de este perfil.';

  @override
  String get syncNow => 'Sincronizar ahora';

  @override
  String get syncIdle => 'La sincronización espera una conexión o una cuenta.';

  @override
  String get syncOffline =>
      'No hay conexión. Los registros nuevos permanecen en este dispositivo hasta que la sincronización pueda ejecutarse.';

  @override
  String get syncSuccess => 'Sincronización terminada.';

  @override
  String lastSynced(String when) {
    return 'Última sincronización $when';
  }

  @override
  String get deleteAccount => 'Eliminar cuenta';

  @override
  String get deleteAccountBody =>
      'Esto elimina la cuenta y la copia sincronizada en el servidor. Los registros de este dispositivo permanecen hasta que elimine los datos locales.';

  @override
  String get conflicts => 'Conflictos de sincronización';

  @override
  String get conflictTitle => 'Dos versiones de un registro';

  @override
  String get keepMine => 'Conservar este dispositivo';

  @override
  String get keepTheirs => 'Conservar la copia del servidor';

  @override
  String get conflictHelp =>
      'Las dos copias se conservan hasta que usted elija. La aplicación no descarta sola un dato de salud.';

  @override
  String get noConflicts => 'No hay conflictos.';

  @override
  String get providersUnavailable =>
      'El inicio de sesión con Google y Apple no está disponible en esta versión.';

  @override
  String get privacyTitle => 'Privacidad';

  @override
  String get privacyBody =>
      'El diario se guarda en este dispositivo. Se envía a su cuenta solo después de iniciar sesión y sincronizar. No se usa para publicidad.';

  @override
  String get whatStaysOnDevice =>
      'En este dispositivo: perfil, lecturas, dosis, comidas, cetonas, recordatorios, objetivos y la cola de sincronización.';

  @override
  String get whatIsSent =>
      'Tras iniciar sesión: los mismos datos de salud y su correo. La contraseña solo se guarda como hash en el servidor.';

  @override
  String get exportIncludes =>
      'Una exportación incluye la unidad, las fechas, el contexto del perfil y la hora de creación.';

  @override
  String get serverRejected =>
      'El servidor no ha aceptado los datos. Revise los campos e inténtelo de nuevo.';

  @override
  String get authFailed => 'El correo o la contraseña no se han aceptado.';

  @override
  String displayConverted(String unit) {
    return 'Mostrado en $unit';
  }

  @override
  String get openMeals => 'Comidas';

  @override
  String get openKetones => 'Cetonas';

  @override
  String get openTargets => 'Rangos objetivo';

  @override
  String get openGdm => 'Configuración gestacional';

  @override
  String get openConflicts => 'Conflictos de sincronización';
}
