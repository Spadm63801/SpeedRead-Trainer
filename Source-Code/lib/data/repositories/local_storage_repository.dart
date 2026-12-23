import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/reading_session.dart';
import '../models/schulte_result.dart';
import '../models/speed_checkpoint.dart';
import '../models/user_settings.dart';

class LocalStorageRepository {
  static const _sessionsKey = 'sr_sessions_v1';
  static const _schulteKey = 'sr_schulte_v1';
  static const _checkpointsKey = 'sr_checkpoints_v1';
  static const _settingsKey = 'sr_settings_v1';

  Future<List<ReadingSession>> loadSessions() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_sessionsKey);
    if (raw == null || raw.isEmpty) return [];
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((e) => ReadingSession.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> saveSessions(List<ReadingSession> sessions) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(sessions.map((e) => e.toJson()).toList());
    await prefs.setString(_sessionsKey, encoded);
  }

  Future<List<SchulteResult>> loadSchulteResults() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_schulteKey);
    if (raw == null || raw.isEmpty) return [];
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((e) => SchulteResult.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> saveSchulteResults(List<SchulteResult> results) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(results.map((e) => e.toJson()).toList());
    await prefs.setString(_schulteKey, encoded);
  }

  Future<List<SpeedCheckpoint>> loadCheckpoints() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_checkpointsKey);
    if (raw == null || raw.isEmpty) return [];
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((e) => SpeedCheckpoint.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> saveCheckpoints(List<SpeedCheckpoint> checkpoints) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(checkpoints.map((e) => e.toJson()).toList());
    await prefs.setString(_checkpointsKey, encoded);
  }

  Future<UserSettings> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_settingsKey);
    if (raw == null || raw.isEmpty) return const UserSettings();
    return UserSettings.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }

  Future<void> saveSettings(UserSettings settings) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_settingsKey, jsonEncode(settings.toJson()));
  }

  Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_sessionsKey);
    await prefs.remove(_schulteKey);
    await prefs.remove(_checkpointsKey);
  }
}
