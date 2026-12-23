import 'passage.dart';

enum ReadingMode {
  guided,
  rsvp,
  checkpoint;

  String get label {
    switch (this) {
      case ReadingMode.guided:
        return 'Guided';
      case ReadingMode.rsvp:
        return 'RSVP';
      case ReadingMode.checkpoint:
        return 'Checkpoint';
    }
  }

  static ReadingMode fromName(String value) {
    return ReadingMode.values.firstWhere(
      (m) => m.name == value,
      orElse: () => ReadingMode.guided,
    );
  }
}

class ReadingSession {
  const ReadingSession({
    required this.id,
    required this.passageId,
    required this.passageTitle,
    required this.category,
    required this.difficulty,
    required this.mode,
    required this.wordCount,
    required this.durationSeconds,
    required this.wpm,
    required this.comprehensionAccuracy,
    required this.retentionScore,
    required this.skillScores,
    required this.timestamp,
    this.correctCount = 0,
    this.totalQuestions = 0,
  });

  final String id;
  final String passageId;
  final String passageTitle;
  final String category;
  final DifficultyLevel difficulty;
  final ReadingMode mode;
  final int wordCount;
  final int durationSeconds;
  final int wpm;
  final double comprehensionAccuracy; // 0.0 to 1.0
  final int retentionScore; // Effective reading score: WPM * accuracy
  final Map<String, double> skillScores; // skillTag.name -> 0.0..1.0
  final DateTime timestamp;
  final int correctCount;
  final int totalQuestions;

  Map<String, dynamic> toJson() => {
    'id': id,
    'passageId': passageId,
    'passageTitle': passageTitle,
    'category': category,
    'difficulty': difficulty.name,
    'mode': mode.name,
    'wordCount': wordCount,
    'durationSeconds': durationSeconds,
    'wpm': wpm,
    'comprehensionAccuracy': comprehensionAccuracy,
    'retentionScore': retentionScore,
    'skillScores': skillScores,
    'timestamp': timestamp.toIso8601String(),
    'correctCount': correctCount,
    'totalQuestions': totalQuestions,
  };

  factory ReadingSession.fromJson(Map<String, dynamic> json) {
    final rawSkills = json['skillScores'] as Map<String, dynamic>? ?? const {};
    return ReadingSession(
      id: json['id'] as String,
      passageId: json['passageId'] as String,
      passageTitle: json['passageTitle'] as String,
      category: json['category'] as String? ?? 'General',
      difficulty: DifficultyLevel.fromName(
        json['difficulty'] as String? ?? 'medium',
      ),
      mode: ReadingMode.fromName(json['mode'] as String? ?? 'guided'),
      wordCount: (json['wordCount'] as num?)?.toInt() ?? 0,
      durationSeconds: (json['durationSeconds'] as num?)?.toInt() ?? 1,
      wpm: (json['wpm'] as num?)?.toInt() ?? 0,
      comprehensionAccuracy:
          (json['comprehensionAccuracy'] as num?)?.toDouble() ?? 0.0,
      retentionScore: (json['retentionScore'] as num?)?.toInt() ?? 0,
      skillScores: rawSkills.map((k, v) => MapEntry(k, (v as num).toDouble())),
      timestamp:
          DateTime.tryParse(json['timestamp'] as String? ?? '') ??
          DateTime.now(),
      correctCount: (json['correctCount'] as num?)?.toInt() ?? 0,
      totalQuestions: (json['totalQuestions'] as num?)?.toInt() ?? 0,
    );
  }
}
