import 'package:material_ui/material_ui.dart';

class UserSettings {
  const UserSettings({
    this.themeMode = ThemeMode.system,
    this.dailyGoalMinutes = 10,
    this.dailyGoalPassages = 2,
    this.defaultRsvpWpm = 320,
    this.rsvpChunkSize = 1,
    this.distractionFreeDefault = true,
  });

  final ThemeMode themeMode;
  final int dailyGoalMinutes;
  final int dailyGoalPassages;
  final int defaultRsvpWpm;
  final int rsvpChunkSize;
  final bool distractionFreeDefault;

  UserSettings copyWith({
    ThemeMode? themeMode,
    int? dailyGoalMinutes,
    int? dailyGoalPassages,
    int? defaultRsvpWpm,
    int? rsvpChunkSize,
    bool? distractionFreeDefault,
  }) {
    return UserSettings(
      themeMode: themeMode ?? this.themeMode,
      dailyGoalMinutes: dailyGoalMinutes ?? this.dailyGoalMinutes,
      dailyGoalPassages: dailyGoalPassages ?? this.dailyGoalPassages,
      defaultRsvpWpm: defaultRsvpWpm ?? this.defaultRsvpWpm,
      rsvpChunkSize: rsvpChunkSize ?? this.rsvpChunkSize,
      distractionFreeDefault:
          distractionFreeDefault ?? this.distractionFreeDefault,
    );
  }

  Map<String, dynamic> toJson() => {
    'themeMode': themeMode.name,
    'dailyGoalMinutes': dailyGoalMinutes,
    'dailyGoalPassages': dailyGoalPassages,
    'defaultRsvpWpm': defaultRsvpWpm,
    'rsvpChunkSize': rsvpChunkSize,
    'distractionFreeDefault': distractionFreeDefault,
  };

  factory UserSettings.fromJson(Map<String, dynamic> json) {
    final modeName = json['themeMode'] as String? ?? 'system';
    final themeMode = ThemeMode.values.firstWhere(
      (m) => m.name == modeName,
      orElse: () => ThemeMode.system,
    );
    return UserSettings(
      themeMode: themeMode,
      dailyGoalMinutes: (json['dailyGoalMinutes'] as num?)?.toInt() ?? 10,
      dailyGoalPassages: (json['dailyGoalPassages'] as num?)?.toInt() ?? 2,
      defaultRsvpWpm: (json['defaultRsvpWpm'] as num?)?.toInt() ?? 320,
      rsvpChunkSize: (json['rsvpChunkSize'] as num?)?.toInt() ?? 1,
      distractionFreeDefault: json['distractionFreeDefault'] as bool? ?? true,
    );
  }
}
