class Formatters {
  Formatters._();

  static String duration(num seconds) {
    final total = seconds.round().clamp(0, 86400);
    final m = total ~/ 60;
    final s = total % 60;
    if (m == 0) return '${s}s';
    return '${m}m ${s.toString().padLeft(2, '0')}s';
  }

  static String timer(num seconds) {
    final total = seconds.round().clamp(0, 86400);
    final m = total ~/ 60;
    final s = total % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  static String tenths(double seconds) => '${seconds.toStringAsFixed(1)}s';

  static String percent(double ratio) => '${(ratio * 100).round()}%';

  static String wpm(num value) => '${value.round()} WPM';

  static String capitalize(String value) {
    if (value.isEmpty) return value;
    return value[0].toUpperCase() + value.substring(1);
  }
}
