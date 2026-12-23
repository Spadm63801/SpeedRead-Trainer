import 'package:material_ui/material_ui.dart';

import '../../core/utils/formatters.dart';
import '../../core/widgets/responsive_container.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/stat_card.dart';
import '../../data/models/passage.dart';
import '../../data/models/reading_session.dart';
import '../../state/app_state.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({
    super.key,
    required this.appState,
    required this.onStart,
    required this.onNavigate,
  });

  final AppState appState;
  final Future<void> Function(
    Passage passage, {
    required ReadingMode mode,
    int? targetWpm,
  })
  onStart;
  final ValueChanged<int> onNavigate;

  @override
  Widget build(BuildContext context) {
    final recommendation = appState.recommendation;
    final progress = appState.dailyGoalProgress;
    final today = appState.todaySessionCount;
    final streak = appState.streaks.current;
    final theme = Theme.of(context);

    return ResponsiveContainer(
      child: ListView(
        children: [
          const SizedBox(height: 6),
          Text(
            _greeting(),
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            'A few focused minutes can change your reading rhythm.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 22),
          _DailyGoalCard(
            progress: progress,
            sessions: today,
            minutes: appState.todayMinutesRead,
            goalPassages: appState.settings.dailyGoalPassages,
            goalMinutes: appState.settings.dailyGoalMinutes,
            streak: streak,
          ),
          const SizedBox(height: 14),
          LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth < 500
                  ? (constraints.maxWidth - 12) / 2
                  : (constraints.maxWidth - 36) / 4;
              return Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  SizedBox(
                    width: width,
                    child: StatCard(
                      label: 'Average pace',
                      value: appState.averageWpm == 0
                          ? '—'
                          : '${appState.averageWpm}',
                      subtitle: 'words per minute',
                      icon: Icons.speed_rounded,
                    ),
                  ),
                  SizedBox(
                    width: width,
                    child: StatCard(
                      label: 'Comprehension',
                      value: appState.sessions.isEmpty
                          ? '—'
                          : Formatters.percent(appState.averageAccuracy),
                      subtitle: 'average accuracy',
                      icon: Icons.psychology_alt_outlined,
                      accentColor: const Color(0xFF6D63D8),
                    ),
                  ),
                  SizedBox(
                    width: width,
                    child: StatCard(
                      label: 'Words read',
                      value: _compact(appState.totalWordsRead),
                      subtitle: 'across all sessions',
                      icon: Icons.menu_book_outlined,
                      accentColor: const Color(0xFFE99C4B),
                    ),
                  ),
                  SizedBox(
                    width: width,
                    child: StatCard(
                      label: 'Best pace',
                      value: appState.bestWpm == 0
                          ? '—'
                          : '${appState.bestWpm}',
                      subtitle: 'words per minute',
                      icon: Icons.bolt_rounded,
                      accentColor: const Color(0xFFE26774),
                    ),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 25),
          const SectionHeader(
            title: 'Your next session',
            subtitle: 'Picked for your current level',
          ),
          const SizedBox(height: 11),
          _RecommendationCard(
            passage: recommendation.passage,
            reason: recommendation.reason,
            targetWpm: recommendation.targetWpm,
            onStart: () => onStart(
              recommendation.passage,
              mode: recommendation.suggestedMode,
              targetWpm: recommendation.targetWpm,
            ),
          ),
          const SizedBox(height: 25),
          const SectionHeader(
            title: 'Quick practice',
            subtitle: 'Choose a way to train',
          ),
          const SizedBox(height: 11),
          Row(
            children: [
              Expanded(
                child: _QuickModeCard(
                  icon: Icons.center_focus_weak_rounded,
                  title: 'Focus drill',
                  caption: 'Train your visual span',
                  color: const Color(0xFF6D63D8),
                  onTap: () => onNavigate(2),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _QuickModeCard(
                  icon: Icons.flash_on_rounded,
                  title: 'Speed test',
                  caption: 'Find your pace',
                  color: const Color(0xFFE99C4B),
                  onTap: () => onNavigate(2),
                ),
              ),
            ],
          ),
          const SizedBox(height: 25),
          SectionHeader(
            title: 'Recent sessions',
            actionLabel: 'See progress',
            onAction: () => onNavigate(3),
          ),
          const SizedBox(height: 10),
          if (appState.sessions.isEmpty)
            const _EmptyRecentCard()
          else
            ...appState.sessions
                .take(3)
                .map(
                  (session) => Card(
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: theme.colorScheme.primary.withValues(
                          alpha: .12,
                        ),
                        child: Icon(
                          Icons.menu_book_rounded,
                          color: theme.colorScheme.primary,
                          size: 20,
                        ),
                      ),
                      title: Text(
                        session.passageTitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      subtitle: Text(
                        '${session.difficulty.label} · ${session.mode.label} · ${Formatters.percent(session.comprehensionAccuracy)} recall',
                      ),
                      trailing: Text(
                        '${session.wpm} WPM',
                        style: theme.textTheme.labelLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }

  String _compact(int value) {
    if (value >= 1000000) return '${(value / 1000000).toStringAsFixed(1)}M';
    if (value >= 1000) return '${(value / 1000).toStringAsFixed(1)}k';
    return '$value';
  }
}

class _DailyGoalCard extends StatelessWidget {
  const _DailyGoalCard({
    required this.progress,
    required this.sessions,
    required this.minutes,
    required this.goalPassages,
    required this.goalMinutes,
    required this.streak,
  });

  final double progress;
  final int sessions;
  final double minutes;
  final int goalPassages;
  final int goalMinutes;
  final int streak;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Card(
      color: colors.primary,
      child: Padding(
        padding: const EdgeInsets.all(19),
        child: Row(
          children: [
            SizedBox(
              width: 66,
              height: 66,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  CircularProgressIndicator(
                    value: progress,
                    strokeWidth: 6,
                    backgroundColor: colors.onPrimary.withValues(alpha: .18),
                    valueColor: AlwaysStoppedAnimation(colors.onPrimary),
                  ),
                  Center(
                    child: Text(
                      '${(progress * 100).round()}%',
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: colors.onPrimary,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Your daily goal',
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: colors.onPrimary,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '$sessions of $goalPassages sessions · ${minutes.floor()} of $goalMinutes min',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.onPrimary.withValues(alpha: .85),
                    ),
                  ),
                  const SizedBox(height: 11),
                  Wrap(
                    spacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Icon(
                        Icons.local_fire_department_rounded,
                        color: colors.onPrimary,
                        size: 17,
                      ),
                      Text(
                        '$streak day${streak == 1 ? '' : 's'} in a row',
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: colors.onPrimary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Icon(
              Icons.auto_awesome_rounded,
              color: colors.onPrimary.withValues(alpha: .85),
              size: 28,
            ),
          ],
        ),
      ),
    );
  }
}

class _RecommendationCard extends StatelessWidget {
  const _RecommendationCard({
    required this.passage,
    required this.reason,
    required this.targetWpm,
    required this.onStart,
  });

  final Passage passage;
  final String reason;
  final int targetWpm;
  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(17),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _Badge(label: passage.difficulty.label),
                const SizedBox(width: 7),
                _Badge(label: '${passage.wordCount} words'),
                const Spacer(),
                Icon(
                  Icons.auto_awesome,
                  size: 16,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: 5),
                Text(
                  '$targetWpm WPM',
                  style: theme.textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 13),
            Text(
              passage.title,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              passage.summary,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              reason,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 15),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: onStart,
                icon: const Icon(Icons.play_arrow_rounded),
                label: const Text('Start adaptive session'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickModeCard extends StatelessWidget {
  const _QuickModeCard({
    required this.icon,
    required this.title,
    required this.caption,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String caption;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: color.withValues(alpha: .12),
                foregroundColor: color,
                child: Icon(icon),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      caption,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: colors.primary.withValues(alpha: .09),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall
            ?.copyWith(color: colors.primary, fontWeight: FontWeight.w700),
      ),
    );
  }
}

class _EmptyRecentCard extends StatelessWidget {
  const _EmptyRecentCard();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          children: [
            Icon(
              Icons.auto_stories_outlined,
              color: theme.colorScheme.primary,
              size: 28,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'Your sessions will show up here after your first quiz.',
                style: theme.textTheme.bodyMedium,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
