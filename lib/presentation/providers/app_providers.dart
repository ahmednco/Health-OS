import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/local_repository.dart';
import '../../domain/models/app_models.dart';

final localRepositoryProvider = Provider<LocalRepository>((ref) {
  throw StateError('LocalRepository must be injected in main.dart');
});

final selectedDateProvider = StateProvider<DateTime>((ref) => DateTime.now());

final settingsProvider = StateNotifierProvider<SettingsController, AppSettings>((ref) {
  return SettingsController(ref.watch(localRepositoryProvider));
});

class SettingsController extends StateNotifier<AppSettings> {
  SettingsController(this._repo) : super(_repo.settings());

  final LocalRepository _repo;

  Future<void> update(AppSettings settings) async {
    state = settings;
    await _repo.saveSettings(settings);
  }

  int programWeek(DateTime date) {
    final start = DateTime.parse(state.programStartIso);
    final days = date.difference(DateTime(start.year, start.month, start.day)).inDays;
    if (days < 0) return 1;
    return (days ~/ 7 + 1).clamp(1, state.programLengthWeeks).toInt();
  }

  int programDay(DateTime date) {
    final start = DateTime.parse(state.programStartIso);
    final days = date.difference(DateTime(start.year, start.month, start.day)).inDays;
    if (days < 0) return 1;
    return (days + 1).clamp(1, state.programLengthWeeks * 7).toInt();
  }
}

final dailyLogProvider = StateNotifierProvider<DailyLogController, DailyLog>((ref) {
  final repo = ref.watch(localRepositoryProvider);
  final date = ref.watch(selectedDateProvider);
  return DailyLogController(repo, date);
});

class DailyLogController extends StateNotifier<DailyLog> {
  DailyLogController(this._repo, DateTime date) : super(_repo.logFor(date));

  final LocalRepository _repo;

  Future<void> save(DailyLog log) async {
    state = log;
    await _repo.saveLog(log);
  }
}

final allLogsProvider = Provider<List<DailyLog>>((ref) {
  ref.watch(dailyLogProvider);
  return ref.watch(localRepositoryProvider).allLogs();
});
