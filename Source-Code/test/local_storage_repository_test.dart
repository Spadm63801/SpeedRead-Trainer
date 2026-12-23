import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:speedread_trainer/data/models/passage.dart';
import 'package:speedread_trainer/data/models/reading_session.dart';
import 'package:speedread_trainer/data/models/user_settings.dart';
import 'package:speedread_trainer/data/repositories/local_storage_repository.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('persists session history and settings locally', () async {
    final repository = LocalStorageRepository();
    final timestamp = DateTime(2026, 12, 23, 12);
    final session = ReadingSession(
      id: 'local-session',
      passageId: 'easy_sleep_focus',
      passageTitle: 'A short rest',
      category: 'Psychology',
      difficulty: DifficultyLevel.easy,
      mode: ReadingMode.guided,
      wordCount: 150,
      durationSeconds: 45,
      wpm: 200,
      comprehensionAccuracy: .8,
      retentionScore: 160,
      skillScores: const {'memory': 1, 'vocabulary': .5},
      timestamp: timestamp,
      correctCount: 2,
      totalQuestions: 3,
    );
    const settings = UserSettings(
      themeMode: ThemeMode.dark,
      defaultRsvpWpm: 360,
      dailyGoalMinutes: 15,
    );

    await repository.saveSessions([session]);
    await repository.saveSettings(settings);

    final restored = (await repository.loadSessions()).single;
    expect(restored.id, session.id);
    expect(restored.timestamp, timestamp);
    expect(restored.skillScores, session.skillScores);
    expect(restored.comprehensionAccuracy, .8);
    final restoredSettings = await repository.loadSettings();
    expect(restoredSettings.themeMode, ThemeMode.dark);
    expect(restoredSettings.defaultRsvpWpm, 360);
    expect(restoredSettings.dailyGoalMinutes, 15);
  });
}
