import '../core/utils/date_utils.dart';
import '../data/models/passage.dart';
import '../data/models/question.dart';
import '../data/models/reading_session.dart';
import '../data/models/weakness_insight.dart';

class AdaptiveRecommendation {
  const AdaptiveRecommendation({
    required this.passage,
    required this.targetDifficulty,
    required this.targetWpm,
    required this.targetWordCount,
    required this.suggestedMode,
    required this.reason,
  });

  final Passage passage;
  final DifficultyLevel targetDifficulty;
  final int targetWpm;
  final int targetWordCount;
  final ReadingMode suggestedMode;
  final String reason;
}

class AdaptiveEngine {
  AdaptiveEngine._();

  /// Effective reading speed / retention score = WPM * accuracy ratio.
  static int computeRetentionScore({
    required int wpm,
    required double accuracy,
  }) {
    return (wpm * accuracy.clamp(0.0, 1.0)).round();
  }

  /// Calculates WPM safely given word count and elapsed seconds.
  static int computeWpm({
    required int wordCount,
    required int durationSeconds,
  }) {
    final safeSeconds = durationSeconds < 5 ? 5 : durationSeconds;
    return (wordCount / (safeSeconds / 60.0)).round().clamp(40, 1400);
  }

  /// Picks an adaptive next passage, target difficulty, mode, and WPM.
  static AdaptiveRecommendation recommend({
    required List<ReadingSession> sessions,
    required List<Passage> library,
  }) {
    if (sessions.isEmpty) {
      final starter = library.firstWhere(
        (p) => p.difficulty == DifficultyLevel.easy,
        orElse: () => library.first,
      );
      return AdaptiveRecommendation(
        passage: starter,
        targetDifficulty: DifficultyLevel.easy,
        targetWpm: starter.recommendedWpm,
        targetWordCount: starter.wordCount,
        suggestedMode: ReadingMode.guided,
        reason: 'Start with a short warm-up passage to calibrate your baseline speed and retention.',
      );
    }

    final recent = sessions.take(4).toList();
    final avgAccuracy =
        recent.fold<double>(0, (s, e) => s + e.comprehensionAccuracy) /
        recent.length;
    final avgWpm = recent.fold<int>(0, (s, e) => s + e.wpm) / recent.length;
    final avgLength =
        recent.fold<int>(0, (s, e) => s + e.wordCount) / recent.length;
    final lastDifficulty = recent.first.difficulty;

    DifficultyLevel nextDifficulty = lastDifficulty;
    String reason;
    ReadingMode suggestedMode = ReadingMode.guided;
    int targetWpm = avgWpm.round();

    if (avgAccuracy >= 0.85 && avgWpm >= 260) {
      if (lastDifficulty == DifficultyLevel.easy) {
        nextDifficulty = DifficultyLevel.medium;
        reason =
            'Strong ${(avgAccuracy * 100).round()}% comprehension. Stepping up to Medium difficulty.';
      } else if (lastDifficulty == DifficultyLevel.medium) {
        nextDifficulty = DifficultyLevel.hard;
        reason =
            'High retention at ${avgWpm.round()} WPM. Ready for denser Hard passages.';
      } else {
        targetWpm = (avgWpm + 25).round().clamp(220, 750);
        suggestedMode = ReadingMode.rsvp;
        reason =
            'Consistent mastery on Hard text. Pushing RSVP speed toward $targetWpm WPM.';
      }
      targetWpm = (avgWpm + 20).round().clamp(220, 750);
    } else if (avgAccuracy < 0.65) {
      if (lastDifficulty == DifficultyLevel.hard) {
        nextDifficulty = DifficultyLevel.medium;
        reason =
            'Accuracy dipped to ${(avgAccuracy * 100).round()}%. Stepping down to rebuild retention.';
      } else if (lastDifficulty == DifficultyLevel.medium) {
        nextDifficulty = DifficultyLevel.easy;
        reason = 'Focus on comprehension first. Using a clearer Easy passage to lock in recall.';
      } else {
        reason = 'Slowing pace slightly to raise comprehension above 80%.';
      }
      targetWpm = (avgWpm - 30).round().clamp(180, 500);
      suggestedMode = ReadingMode.guided;
    } else {
      suggestedMode = avgWpm < 300 ? ReadingMode.rsvp : ReadingMode.guided;
      targetWpm = (avgWpm + 10).round().clamp(200, 700);
      reason =
          'Steady ${(avgAccuracy * 100).round()}% accuracy. Maintaining ${nextDifficulty.label} level at $targetWpm WPM.';
    }

    final recentIds = recent.map((s) => s.passageId).toSet();
    final candidates = library
        .where((p) => p.difficulty == nextDifficulty)
        .toList();
    final unseen = candidates.where((p) => !recentIds.contains(p.id)).toList();
    final pool = unseen.isNotEmpty ? unseen : candidates;
    final targetWordCount =
        (avgLength +
                (avgAccuracy >= 0.85
                    ? 30
                    : avgAccuracy < 0.65
                    ? -30
                    : 0))
            .round()
            .clamp(100, 280);
    pool.sort(
      (a, b) => (a.wordCount - targetWordCount).abs().compareTo(
        (b.wordCount - targetWordCount).abs(),
      ),
    );
    final chosen = pool.isNotEmpty ? pool.first : library.first;

    return AdaptiveRecommendation(
      passage: chosen,
      targetDifficulty: nextDifficulty,
      targetWpm: targetWpm,
      targetWordCount: targetWordCount,
      suggestedMode: suggestedMode,
      reason: reason,
    );
  }

  /// Computes current and longest consecutive-day streaks.
  static ({int current, int longest}) computeStreaks(
    List<ReadingSession> sessions, {
    DateTime? now,
  }) {
    if (sessions.isEmpty) return (current: 0, longest: 0);

    final activeDays =
        sessions.map((s) => AppDateUtils.dateOnly(s.timestamp)).toSet().toList()
          ..sort();

    int longest = 1;
    int run = 1;
    for (int i = 1; i < activeDays.length; i++) {
      final diff = activeDays[i].difference(activeDays[i - 1]).inDays;
      if (diff == 1) {
        run++;
        if (run > longest) longest = run;
      } else if (diff > 1) {
        run = 1;
      }
    }

    final today = AppDateUtils.dateOnly(now ?? DateTime.now());
    final yesterday = today.subtract(const Duration(days: 1));
    final latest = activeDays.last;

    int current = 0;
    if (latest == today || latest == yesterday) {
      current = 1;
      for (int i = activeDays.length - 2; i >= 0; i--) {
        final diff = activeDays[i + 1].difference(activeDays[i]).inDays;
        if (diff == 1) {
          current++;
        } else if (diff > 1) {
          break;
        }
      }
    }

    return (current: current, longest: longest);
  }

  /// Aggregates skill scores across sessions and pinpoints the weakest area.
  static WeaknessInsight analyzeWeaknesses(List<ReadingSession> sessions) {
    final totals = <SkillTag, double>{
      for (final tag in SkillTag.values) tag: 0.0,
    };
    final counts = <SkillTag, int>{for (final tag in SkillTag.values) tag: 0};

    for (final session in sessions) {
      for (final entry in session.skillScores.entries) {
        final tag = SkillTag.fromName(entry.key);
        totals[tag] = (totals[tag] ?? 0) + entry.value;
        counts[tag] = (counts[tag] ?? 0) + 1;
      }
    }

    final breakdowns = SkillTag.values.map((tag) {
      final count = counts[tag] ?? 0;
      final avg = count == 0 ? 0.0 : (totals[tag] ?? 0) / count;
      return SkillBreakdown(tag: tag, averageScore: avg, sampleCount: count);
    }).toList();

    final withSamples = breakdowns.where((b) => b.sampleCount > 0).toList();
    if (withSamples.isEmpty) {
      return WeaknessInsight(
        breakdowns: breakdowns,
        weakest: null,
        strongest: null,
        headline: 'Complete your first quiz to unlock weakness insights.',
        tip: 'Every comprehension question is tagged by Memory, Vocabulary, or Dense Text so you can focus where it counts.',
        recommendedAction: 'Start a session',
      );
    }

    withSamples.sort((a, b) => a.averageScore.compareTo(b.averageScore));
    final weakest = withSamples.first;
    final strongest = withSamples.last;

    String tip;
    String action;
    switch (weakest.tag) {
      case SkillTag.memory:
        tip = 'Details are fading during fast scans. Pause for 2 seconds after each paragraph to summarize the main point mentally.';
        action = 'Practice Guided Mode';
        break;
      case SkillTag.vocabulary:
        tip = 'Unfamiliar terminology is slowing retention. Try medium passages at a slightly lower RSVP tempo before speeding up.';
        action = 'Explore Medium Library';
        break;
      case SkillTag.density:
        tip = 'Complex multi-idea paragraphs need chunked focus. Use distraction-free Guided reading and compare scores in Speed Checkpoints.';
        action = 'Try Hard Passage';
        break;
    }

    return WeaknessInsight(
      breakdowns: breakdowns,
      weakest: weakest.tag,
      strongest: strongest.tag,
      headline:
          'Focus area: ${weakest.tag.label} (${(weakest.averageScore * 100).round()}%)',
      tip: tip,
      recommendedAction: action,
    );
  }
}
