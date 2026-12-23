import 'question.dart';

enum DifficultyLevel {
  easy,
  medium,
  hard;

  String get label {
    switch (this) {
      case DifficultyLevel.easy:
        return 'Easy';
      case DifficultyLevel.medium:
        return 'Medium';
      case DifficultyLevel.hard:
        return 'Hard';
    }
  }

  int get rank {
    switch (this) {
      case DifficultyLevel.easy:
        return 1;
      case DifficultyLevel.medium:
        return 2;
      case DifficultyLevel.hard:
        return 3;
    }
  }

  static DifficultyLevel fromName(String value) {
    return DifficultyLevel.values.firstWhere(
      (d) => d.name == value,
      orElse: () => DifficultyLevel.medium,
    );
  }
}

class Passage {
  const Passage({
    required this.id,
    required this.title,
    required this.category,
    required this.difficulty,
    required this.content,
    required this.questions,
    this.recommendedWpm = 260,
    this.summary = '',
  });

  final String id;
  final String title;
  final String category;
  final DifficultyLevel difficulty;
  final String content;
  final List<QuizQuestion> questions;
  final int recommendedWpm;
  final String summary;

  List<String> get words => content
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim()
      .split(' ')
      .where((w) => w.isNotEmpty)
      .toList(growable: false);

  int get wordCount => words.length;

  String get lengthBucket {
    if (wordCount < 160) return 'Short';
    if (wordCount < 230) return 'Medium';
    return 'Long';
  }

  int get estimatedMinutes => (wordCount / recommendedWpm).ceil().clamp(1, 15);
}
