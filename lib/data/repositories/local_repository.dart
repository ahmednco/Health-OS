import 'dart:convert';

import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';

import '../../domain/models/app_models.dart';

class LocalRepository {
  LocalRepository(this._logsBox, this._settingsBox);

  final Box<dynamic> _logsBox;
  final Box<dynamic> _settingsBox;

  static const _settingsKey = 'settings';

  DailyLog logFor(DateTime date) {
    final key = DateFormat('yyyy-MM-dd').format(date);
    final raw = _logsBox.get(key);
    if (raw is Map) return DailyLog.fromMap(raw);
    return DailyLog(dateKey: key);
  }

  Future<void> saveLog(DailyLog log) => _logsBox.put(log.dateKey, log.toMap());

  List<DailyLog> allLogs() => _logsBox.values
      .whereType<Map<dynamic, dynamic>>()
      .map(DailyLog.fromMap)
      .toList()
    ..sort((a, b) => a.dateKey.compareTo(b.dateKey));

  AppSettings settings() {
    final raw = _settingsBox.get(_settingsKey);
    if (raw is Map) return AppSettings.fromMap(raw);
    final today = DateFormat('yyyy-MM-dd').format(DateTime.now());
    return AppSettings(programStartIso: today);
  }

  Future<void> saveSettings(AppSettings settings) => _settingsBox.put(_settingsKey, settings.toMap());

  Future<void> resetProgram() async {
    await _logsBox.clear();
    await _settingsBox.clear();
  }

  String exportJson() {
    return const JsonEncoder.withIndent('  ').convert({
      'settings': settings().toMap(),
      'logs': allLogs().map((log) => log.toMap()).toList(),
    });
  }

  Future<void> importJson(String source) async {
    final decoded = jsonDecode(source) as Map<String, dynamic>;
    final settingsMap = decoded['settings'];
    final logs = decoded['logs'];
    if (settingsMap is Map) await _settingsBox.put(_settingsKey, settingsMap);
    if (logs is List) {
      for (final item in logs.whereType<Map>()) {
        final log = DailyLog.fromMap(item);
        await saveLog(log);
      }
    }
  }
}
