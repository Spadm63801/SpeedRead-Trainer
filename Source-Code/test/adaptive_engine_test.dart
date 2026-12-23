import 'package:flutter_test/flutter_test.dart';
import 'package:speedread_trainer/data/models/passage.dart';
import 'package:speedread_trainer/data/models/reading_session.dart';
import 'package:speedread_trainer/data/passages/offline_library.dart';
import 'package:speedread_trainer/state/adaptive_engine.dart';

void main() {
  test('calculates speed and retention with safe bounds', () {
    expect(AdaptiveEngine.computeWpm(wordCount: 200, durationSeconds: 60), 200);
    expect(AdaptiveEngine.computeWpm(wordCount: 100, durationSeconds: 1), 1200);
    expect(AdaptiveEngine.computeRetentionScore(wpm: 300, accuracy: .75), 225);
    expect(AdaptiveEngine.computeRetentionScore(wpm: 300, accuracy: 1.5), 300);
  });

  test('recommends a starter and adapts difficulty after strong recall', () {
    final library = OfflineLibrary.allPassages;
    final starter = AdaptiveEngine.recommend(sessions: [], library: library);
    expect(starter.targetDifficulty, DifficultyLevel.easy);
    expect(starter.targetWordCount, greaterThan(0));

    final sessions = List.generate(
      4,
      (index) => ReadingSession(
        id: 's$index',
        passageId: 'old-$index',
        passageTitle: 'Practice',
        category: 'Science',
        difficulty: DifficultyLevel.easy,
        mode: ReadingMode.guided,
        wordCount: 140,
        durationSeconds: 30,
        wpm: 280,
        comprehensionAccuracy: .9,
        retentionScore: 252,
        skillScores: const {},
        timestamp: DateTime(2026, 12, 20 + index),
      ),
    );
    final next = AdaptiveEngine.recommend(sessions: sessions, library: library);
    expect(next.targetDifficulty, DifficultyLevel.medium);
    expect(next.targetWordCount, 170);
    expect(next.passage.difficulty, DifficultyLevel.medium);
  });
}
