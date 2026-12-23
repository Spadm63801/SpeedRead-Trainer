class SpeedCheckpoint {
  const SpeedCheckpoint({
    required this.id,
    required this.targetWpm,
    required this.actualWpm,
    required this.accuracy,
    required this.retentionScore,
    required this.passageId,
    required this.passageTitle,
    required this.timestamp,
  });

  final String id;
  final int targetWpm;
  final int actualWpm;
  final double accuracy;
  final int retentionScore;
  final String passageId;
  final String passageTitle;
  final DateTime timestamp;

  Map<String, dynamic> toJson() => {
    'id': id,
    'targetWpm': targetWpm,
    'actualWpm': actualWpm,
    'accuracy': accuracy,
    'retentionScore': retentionScore,
    'passageId': passageId,
    'passageTitle': passageTitle,
    'timestamp': timestamp.toIso8601String(),
  };

  factory SpeedCheckpoint.fromJson(Map<String, dynamic> json) =>
      SpeedCheckpoint(
        id: json['id'] as String,
        targetWpm: (json['targetWpm'] as num?)?.toInt() ?? 300,
        actualWpm: (json['actualWpm'] as num?)?.toInt() ?? 300,
        accuracy: (json['accuracy'] as num?)?.toDouble() ?? 0.0,
        retentionScore: (json['retentionScore'] as num?)?.toInt() ?? 0,
        passageId: json['passageId'] as String? ?? '',
        passageTitle: json['passageTitle'] as String? ?? 'Checkpoint',
        timestamp:
            DateTime.tryParse(json['timestamp'] as String? ?? '') ??
            DateTime.now(),
      );
}
