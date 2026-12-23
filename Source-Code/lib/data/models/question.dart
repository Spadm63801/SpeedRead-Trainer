enum SkillTag {
  memory,
  vocabulary,
  density;

  String get label {
    switch (this) {
      case SkillTag.memory:
        return 'Memory';
      case SkillTag.vocabulary:
        return 'Vocabulary';
      case SkillTag.density:
        return 'Dense Text';
    }
  }

  static SkillTag fromName(String value) {
    return SkillTag.values.firstWhere(
      (tag) => tag.name == value,
      orElse: () => SkillTag.memory,
    );
  }
}

class QuizQuestion {
  const QuizQuestion({
    required this.id,
    required this.prompt,
    required this.options,
    required this.correctIndex,
    required this.skillTag,
    this.explanation,
  });

  final String id;
  final String prompt;
  final List<String> options;
  final int correctIndex;
  final SkillTag skillTag;
  final String? explanation;
}
