enum SchulteMode {
  numbers,
  words;

  String get label => this == SchulteMode.numbers ? 'Numbers' : 'Focus Words';

  static SchulteMode fromName(String value) {
    return value == 'words' ? SchulteMode.words : SchulteMode.numbers;
  }
}

class SchulteResult {
  const SchulteResult({
    required this.id,
    required this.gridSize,
    required this.mode,
    required this.durationSeconds,
    required this.mistakes,
    required this.timestamp,
  });

  final String id;
  final int gridSize;
  final SchulteMode mode;
  final double durationSeconds;
  final int mistakes;
  final DateTime timestamp;

  Map<String, dynamic> toJson() => {
    'id': id,
    'gridSize': gridSize,
    'mode': mode.name,
    'durationSeconds': durationSeconds,
    'mistakes': mistakes,
    'timestamp': timestamp.toIso8601String(),
  };

  factory SchulteResult.fromJson(Map<String, dynamic> json) => SchulteResult(
    id: json['id'] as String,
    gridSize: (json['gridSize'] as num?)?.toInt() ?? 4,
    mode: SchulteMode.fromName(json['mode'] as String? ?? 'numbers'),
    durationSeconds: (json['durationSeconds'] as num?)?.toDouble() ?? 0.0,
    mistakes: (json['mistakes'] as num?)?.toInt() ?? 0,
    timestamp:
        DateTime.tryParse(json['timestamp'] as String? ?? '') ?? DateTime.now(),
  );
}
