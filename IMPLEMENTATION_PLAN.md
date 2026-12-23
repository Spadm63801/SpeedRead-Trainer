# SpeedRead Trainer — Implementation Plan

## Goal
Build **SpeedRead Trainer**, an offline-first Flutter mobile application that helps students and professionals improve reading speed while retaining key information through guided speed-reading drills, RSVP mode, Schulte-style focus drills, speed checkpoints, and short tagged comprehension quizzes.

The app opens directly to a clean Material 3 training dashboard (no login required) where users can start an adaptive timed reading exercise, complete a comprehension quiz, view their WPM, accuracy, and text-retention scores, and track progress over time with local persistence.

## Package & Target
- **App name**: SpeedRead Trainer
- **Project name**: `speedread_trainer`
- **Package ID**: `com.speedread.speedread_trainer`
- **Working folder**: `Source-Code/`
- **Platforms**: Android, Web
- **Theme**: Material 3 (Light + Dark + System)
- **Persistence**: `shared_preferences` (local JSON storage, 100% offline-first)

## Bottom Navigation & Screens
1. **Dashboard** (`lib/features/dashboard/dashboard_screen.dart`): Daily goal progress ring, streak banner, adaptive session recommendation card, quick mode launcher (Guided / RSVP / Schulte / Checkpoint), and recent sessions.
2. **Library** (`lib/features/library/library_screen.dart`): Offline practice library with search, difficulty chips (Easy / Medium / Hard), category filters, and passage preview sheet with mode selection.
3. **Drills** (`lib/features/drills/drills_screen.dart`): Hub for Schulte-style peripheral-vision focus drills (`3×3`, `4×4`, `5×5`, numbers & words) and standardized Speed Checkpoints (200 / 300 / 400 / 500 WPM targets).
4. **Analytics** (`lib/features/analytics/analytics_screen.dart`): Reading activity heatmap (by day, difficulty, and passage type), WPM & comprehension trend chart, weakness analysis (`memory`, `vocabulary`, `density`), and speed checkpoint comparison.

Additional full-screen / modal flows:
- **Reader Screen** (`lib/features/reader/reader_screen.dart`): Distraction-free reading mode (hides navigation and system chrome) with toggleable **Guided Highlight** and **RSVP (ORP pivot)** reading views.
- **Quiz Screen** (`lib/features/reader/quiz_screen.dart`): Timed/untimed comprehension quiz with tagged questions (`memory`, `vocabulary`, `density`).
- **Session Result Screen** (`lib/features/reader/session_result_screen.dart`): Speed (WPM), Comprehension Accuracy (%), Text-Retention Score, question-by-question review, and adaptive next-step feedback.
- **Settings Sheet** (`lib/features/settings/settings_sheet.dart`): Theme mode, default RSVP WPM, daily reading goal, distraction-free preference, and local data reset.

## Data Model & Local Persistence
Stored via `shared_preferences` as versioned JSON strings inside `LocalStorageRepository`:
- `ReadingSession`: id, passageId, passageTitle, category, difficulty, mode (`guided` / `rsvp` / `checkpoint`), wordCount, durationSeconds, wpm, comprehensionAccuracy, retentionScore, skillScores (`memory`, `vocabulary`, `density`), timestamp.
- `SchulteResult`: id, gridSize (`3` / `4` / `5`), mode (`numbers` / `words`), durationSeconds, mistakes, timestamp.
- `SpeedCheckpoint`: id, targetWpm, actualWpm, accuracy, retentionScore, passageId, timestamp.
- `UserSettings`: themeMode, dailyGoalMinutes, dailyGoalPassages, defaultRsvpWpm, rsvpChunkSize, distractionFreeDefault, sampleDataSeeded.
- `WeaknessInsight`: computed dynamically from quiz skill breakdowns.

## Architecture (`lib/`)
```text
lib/
  main.dart
  app.dart
  core/
    theme/        (app_colors.dart, app_theme.dart)
    utils/        (date_utils.dart, formatters.dart)
    widgets/      (responsive_container.dart, stat_card.dart, section_header.dart)
  data/
    models/       (passage.dart, question.dart, reading_session.dart,
                   schulte_result.dart, speed_checkpoint.dart,
                   user_settings.dart, weakness_insight.dart)
    passages/     (offline_library.dart, passage_pack_easy.dart,
                   passage_pack_medium.dart, passage_pack_hard.dart)
    repositories/ (local_storage_repository.dart)
  state/
    app_state.dart
    adaptive_engine.dart
  features/
    dashboard/    (dashboard_screen.dart + widgets/)
    library/      (library_screen.dart + widgets/)
    reader/       (reader_screen.dart, guided_reader_view.dart,
                   rsvp_reader_view.dart, quiz_screen.dart,
                   session_result_screen.dart)
    drills/       (drills_screen.dart, schulte_drill_screen.dart,
                   speed_checkpoint_screen.dart)
    analytics/    (analytics_screen.dart + widgets/)
    settings/     (settings_sheet.dart)
```

## 21-Phase Roadmap
1. Audit template & remote GitHub repository
2. Draft `IMPLEMENTATION_PLAN.md`
3. Scaffold Flutter project in `Source-Code/` (`android`, `web`)
4. Configure dependencies (`shared_preferences`) and Material 3 light/dark theme
5. Implement core utilities & reusable responsive UI widgets
6. Implement data models with JSON serialization
7. Build offline passage library — Easy pack
8. Build offline passage library — Medium pack
9. Build offline passage library — Hard pack & library index
10. Build `LocalStorageRepository` for offline-first persistence
11. Build `AdaptiveEngine` (difficulty/length/target WPM recommendation & weakness analysis)
12. Build `AppState` (`ChangeNotifier`) managing sessions, streaks, drills, checkpoints, and settings
13. Build Dashboard screen (goal ring, streak banner, adaptive CTA, recent sessions)
14. Build Library screen (search, difficulty/category filters, preview sheet)
15. Build Distraction-Free Reader with Guided Highlight view
16. Build RSVP reading mode with ORP pivot letter & dynamic punctuation pacing
17. Build Comprehension Quiz & Session Result scoring screens
18. Build Schulte-style peripheral-vision focus drills (`3×3` / `4×4` / `5×5`, numbers & words)
19. Build Speed Checkpoints & speed-vs-comprehension comparison
20. Build Analytics screen (reading heatmap, WPM trend chart, weakness analysis, checkpoint chart) & Settings sheet
21. Verify (`flutter analyze`, `flutter test`, web/release build), commit progression, and push to GitHub

## Verification Strategy
- `flutter analyze` must report 0 errors and 0 warnings.
- Unit & widget tests in `test/`:
  - `adaptive_engine_test.dart` (difficulty escalation/step-down, weakness detection, retention score math)
  - `models_test.dart` (JSON round-trip serialization for all models)
  - `widget_test.dart` (app boots to Dashboard, bottom navigation switches tabs, Schulte drill renders, RSVP renders)
