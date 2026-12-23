import 'package:material_ui/material_ui.dart';

import '../core/utils/date_utils.dart';
import '../data/models/passage.dart';
import '../data/models/reading_session.dart';
import '../data/models/schulte_result.dart';
import '../data/models/speed_checkpoint.dart';
import '../data/models/user_settings.dart';
import '../data/models/weakness_insight.dart';
import '../data/passages/offline_library.dart';
import '../data/repositories/local_storage_repository.dart';
import 'adaptive_engine.dart';

class AppState extends ChangeNotifier {
  AppState({LocalStorageRepository? repository})
    : _repository = repository ?? LocalStorageRepository();

  final LocalStorageRepository _repository;

  bool _isLoaded = false;
  List<ReadingSession> _sessions = [];
  List<SchulteResult> _schulteResults = [];
  List<SpeedCheckpoint> _checkpoints = [];
  UserSettings _settings = const UserSettings();

  bool get isLoaded => _isLoaded;
  List<ReadingSession> get sessions => List.unmodifiable(_sessions);
  List<SchulteResult> get schulteResults => List.unmodifiable(_schulteResults);
  List<SpeedCheckpoint> get checkpoints => List.unmodifiable(_checkpoints);
  UserSettings get settings => _settings;
  List<Passage> get library => OfflineLibrary.allPassages;

  Future<void> load() async {
    _sessions = await _repository.loadSessions();
    _schulteResults = await _repository.loadSchulteResults();
    _checkpoints = await _repository.loadCheckpoints();
    _settings = await _repository.loadSettings();

    // Sort newest first
    _sessions.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    _schulteResults.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    _checkpoints.sort((a, b) => b.timestamp.compareTo(a.timestamp));

    _isLoaded = true;
    notifyListeners();
  }

  Future<void> addSession(ReadingSession session) async {
    _sessions = [session, ..._sessions];
    notifyListeners();
    await _repository.saveSessions(_sessions);
  }

  Future<void> addSchulteResult(SchulteResult result) async {
    _schulteResults = [result, ..._schulteResults];
    notifyListeners();
    await _repository.saveSchulteResults(_schulteResults);
  }

  Future<void> addCheckpoint(SpeedCheckpoint checkpoint) async {
    _checkpoints = [checkpoint, ..._checkpoints];
    notifyListeners();
    await _repository.saveCheckpoints(_checkpoints);
  }

  Future<void> updateSettings(UserSettings next) async {
    _settings = next;
    notifyListeners();
    await _repository.saveSettings(next);
  }

  Future<void> resetProgress() async {
    _sessions = [];
    _schulteResults = [];
    _checkpoints = [];
    notifyListeners();
    await _repository.clearAll();
  }

  // Computed metrics
  int get averageWpm {
    if (_sessions.isEmpty) return 0;
    final total = _sessions.fold<int>(0, (s, e) => s + e.wpm);
    return (total / _sessions.length).round();
  }

  int get bestWpm {
    if (_sessions.isEmpty) return 0;
    return _sessions.map((s) => s.wpm).reduce((a, b) => a > b ? a : b);
  }

  double get averageAccuracy {
    if (_sessions.isEmpty) return 0.0;
    final total = _sessions.fold<double>(
      0,
      (s, e) => s + e.comprehensionAccuracy,
    );
    return total / _sessions.length;
  }

  int get averageRetentionScore {
    if (_sessions.isEmpty) return 0;
    final total = _sessions.fold<int>(0, (s, e) => s + e.retentionScore);
    return (total / _sessions.length).round();
  }

  int get totalWordsRead => _sessions.fold<int>(0, (s, e) => s + e.wordCount);

  int get todaySessionCount {
    final today = DateTime.now();
    return _sessions
        .where((s) => AppDateUtils.isSameDay(s.timestamp, today))
        .length;
  }

  double get todayMinutesRead {
    final today = DateTime.now();
    final sec = _sessions
        .where((s) => AppDateUtils.isSameDay(s.timestamp, today))
        .fold<int>(0, (s, e) => s + e.durationSeconds);
    return sec / 60.0;
  }

  double get dailyGoalProgress {
    final byPassages = _settings.dailyGoalPassages > 0
        ? todaySessionCount / _settings.dailyGoalPassages
        : 0.0;
    final byMinutes = _settings.dailyGoalMinutes > 0
        ? todayMinutesRead / _settings.dailyGoalMinutes
        : 0.0;
    return (byPassages > byMinutes ? byPassages : byMinutes).clamp(0.0, 1.0);
  }

  ({int current, int longest}) get streaks =>
      AdaptiveEngine.computeStreaks(_sessions);

  AdaptiveRecommendation get recommendation =>
      AdaptiveEngine.recommend(sessions: _sessions, library: library);

  WeaknessInsight get weaknessInsight =>
      AdaptiveEngine.analyzeWeaknesses(_sessions);

  double? bestSchulteTime(int gridSize, SchulteMode mode) {
    final matches = _schulteResults
        .where((r) => r.gridSize == gridSize && r.mode == mode)
        .toList();
    if (matches.isEmpty) return null;
    return matches
        .map((r) => r.durationSeconds)
        .reduce((a, b) => a < b ? a : b);
  }

  Map<String, List<ReadingSession>> get sessionsByDayKey {
    final map = <String, List<ReadingSession>>{};
    for (final s in _sessions) {
      final key = AppDateUtils.dayKey(s.timestamp);
      map.putIfAbsent(key, () => []).add(s);
    }
    return map;
  }
}
