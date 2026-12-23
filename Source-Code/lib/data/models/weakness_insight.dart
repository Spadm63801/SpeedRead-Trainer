import 'question.dart';

class SkillBreakdown {
  const SkillBreakdown({
    required this.tag,
    required this.averageScore,
    required this.sampleCount,
  });

  final SkillTag tag;
  final double averageScore; // 0.0 to 1.0
  final int sampleCount;
}

class WeaknessInsight {
  const WeaknessInsight({
    required this.breakdowns,
    required this.weakest,
    required this.strongest,
    required this.headline,
    required this.tip,
    required this.recommendedAction,
  });

  final List<SkillBreakdown> breakdowns;
  final SkillTag? weakest;
  final SkillTag? strongest;
  final String headline;
  final String tip;
  final String recommendedAction;
}
