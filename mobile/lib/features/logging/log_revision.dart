import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers.dart';
import '../../domain/records.dart';

final logRevisionProvider = NotifierProvider<LogRevision, int>(LogRevision.new);

class LogRevision extends Notifier<int> {
  @override
  int build() => 0;

  void bump() => state++;
}

final glucoseListProvider = FutureProvider<List<GlucoseReading>>((ref) async {
  ref.watch(logRevisionProvider);
  final profile = ref.watch(profileControllerProvider).value;
  if (profile == null) return const [];
  return ref.watch(logStoreProvider).listGlucose(profileId: profile.id);
});

final mealListProvider = FutureProvider<List<Meal>>((ref) async {
  ref.watch(logRevisionProvider);
  final profile = ref.watch(profileControllerProvider).value;
  if (profile == null) return const [];
  return ref.watch(logStoreProvider).listMeals(profile.id);
});

final ketoneListProvider = FutureProvider<List<KetoneReading>>((ref) async {
  ref.watch(logRevisionProvider);
  final profile = ref.watch(profileControllerProvider).value;
  if (profile == null) return const [];
  return ref.watch(logStoreProvider).listKetones(profile.id);
});

final insulinTypeListProvider = FutureProvider<List<InsulinType>>((ref) async {
  ref.watch(logRevisionProvider);
  final profile = ref.watch(profileControllerProvider).value;
  if (profile == null) return const [];
  return ref.watch(logStoreProvider).listInsulinTypes(profile.id);
});

final insulinEventListProvider = FutureProvider<List<InsulinEvent>>((
  ref,
) async {
  ref.watch(logRevisionProvider);
  final profile = ref.watch(profileControllerProvider).value;
  if (profile == null) return const [];
  return ref.watch(logStoreProvider).listInsulinEvents(profile.id);
});

final reminderListProvider = FutureProvider<List<Reminder>>((ref) async {
  ref.watch(logRevisionProvider);
  final profile = ref.watch(profileControllerProvider).value;
  if (profile == null) return const [];
  return ref.watch(logStoreProvider).listReminders(profile.id);
});

final slotListProvider = FutureProvider<List<MeasurementSlot>>((ref) async {
  ref.watch(logRevisionProvider);
  final profile = ref.watch(profileControllerProvider).value;
  if (profile == null) return const [];
  return ref.watch(logStoreProvider).listSlots(profile.id);
});

final targetListProvider = FutureProvider<List<TargetSet>>((ref) async {
  ref.watch(logRevisionProvider);
  final profile = ref.watch(profileControllerProvider).value;
  if (profile == null) return const [];
  return ref.watch(logStoreProvider).listTargets(profile.id);
});

final pregnancyProvider = FutureProvider<PregnancyDetails?>((ref) async {
  ref.watch(logRevisionProvider);
  final profile = ref.watch(profileControllerProvider).value;
  if (profile == null) return null;
  return ref.watch(logStoreProvider).pregnancyFor(profile.id);
});
