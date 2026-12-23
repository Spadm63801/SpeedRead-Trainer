import 'package:material_ui/material_ui.dart';

import '../../core/utils/date_utils.dart';
import '../../core/utils/formatters.dart';
import '../../core/widgets/responsive_container.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/stat_card.dart';
import '../../data/models/passage.dart';
import '../../data/models/reading_session.dart';
import '../../state/app_state.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key, required this.appState});

  final AppState appState;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final insight = appState.weaknessInsight;
    final recent = appState.sessions.take(7).toList().reversed.toList();

    return ResponsiveContainer(
      child: ListView(
        children: [
          Text(
            'Your progress',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
              letterSpacing: -.4,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            'Build a clear picture of pace, recall, and consistency.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 18),
          LayoutBuilder(
            builder: (context, constraints) {
              final itemWidth = (constraints.maxWidth - 12) / 2;
              return Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  SizedBox(
                    width: itemWidth,
                    child: StatCard(
                      label: 'Average pace',
                      value: appState.sessions.isEmpty
                          ? '—'
                          : '${appState.averageWpm}',
                      subtitle: 'words per minute',
                      icon: Icons.speed_rounded,
                    ),
                  ),
                  SizedBox(
                    width: itemWidth,
                    child: StatCard(
                      label: 'Text retention',
                      value: appState.sessions.isEmpty
                          ? '—'
                          : '${appState.averageRetentionScore}',
                      subtitle: 'effective WPM',
                      icon: Icons.psychology_alt_outlined,
                      accentColor: const Color(0xFF6D63D8),
                    ),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 24),
          const SectionHeader(
            title: 'Reading activity',
            subtitle: 'Your last 28 days · darker means more sessions',
          ),
          const SizedBox(height: 11),
          _ActivityHeatmap(appState: appState),
          const SizedBox(height: 23),
          SectionHeader(
            title: 'Pace trend',
            subtitle: recent.isEmpty
                ? 'Finish a session to see your trend'
                : 'Latest sessions · WPM',
          ),
          const SizedBox(height: 11),
          _PaceChart(sessions: recent),
          const SizedBox(height: 23),
          const SectionHeader(
            title: 'Skill check',
            subtitle: 'Quiz tags show where your recall is strongest',
          ),
          const SizedBox(height: 10),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(17),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    insight.headline,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    insight.tip,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 15),
                  ...insight.breakdowns.map(
                    (skill) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _SkillBar(
                        label: skill.tag.label,
                        ratio: skill.sampleCount == 0 ? 0 : skill.averageScore,
                        count: skill.sampleCount,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 23),
          const SectionHeader(
            title: 'By reading level',
            subtitle: 'Average comprehension across difficulty',
          ),
          const SizedBox(height: 9),
          ...DifficultyLevel.values.map((level) {
            final sessions = appState.sessions
                .where((session) => session.difficulty == level)
                .toList();
            final accuracy = sessions.isEmpty
                ? 0.0
                : sessions.fold<double>(
                        0,
                        (sum, s) => sum + s.comprehensionAccuracy,
                      ) /
                      sessions.length;
            return Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                title: Text(level.label),
                subtitle: Text(
                  '${sessions.length} session${sessions.length == 1 ? '' : 's'}',
                ),
                trailing: Text(
                  sessions.isEmpty ? '—' : Formatters.percent(accuracy),
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            );
          }),
          if (appState.sessions.isNotEmpty) ...[
            const SizedBox(height: 15),
            const SectionHeader(
              title: 'By passage type',
              subtitle: 'Recall and pace across the topics you read',
            ),
            const SizedBox(height: 9),
            ..._groupByCategory(appState.sessions).entries.map((entry) {
              final sessions = entry.value;
              final accuracy =
                  sessions.fold<double>(
                    0,
                    (sum, session) => sum + session.comprehensionAccuracy,
                  ) /
                  sessions.length;
              final wpm =
                  sessions.fold<int>(0, (sum, session) => sum + session.wpm) ~/
                  sessions.length;
              return Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: const Icon(Icons.category_outlined),
                  title: Text(entry.key),
                  subtitle: Text(
                    '${sessions.length} session${sessions.length == 1 ? '' : 's'} · $wpm WPM average',
                  ),
                  trailing: Text(
                    Formatters.percent(accuracy),
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              );
            }),
          ],
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Map<String, List<ReadingSession>> _groupByCategory(
    List<ReadingSession> sessions,
  ) {
    final grouped = <String, List<ReadingSession>>{};
    for (final session in sessions) {
      grouped.putIfAbsent(session.category, () => []).add(session);
    }
    return grouped;
  }
}

class _ActivityHeatmap extends StatelessWidget {
  const _ActivityHeatmap({required this.appState});
  final AppState appState;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final today = AppDateUtils.dateOnly(DateTime.now());
    final sessions = appState.sessionsByDayKey;
    final start = today.subtract(const Duration(days: 27));
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: List.generate(7, (index) {
                final label = ['M', 'T', 'W', 'T', 'F', 'S', 'S'][index];
                return Expanded(
                  child: Center(
                    child: Text(
                      label,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 8),
            ...List.generate(
              4,
              (week) => Padding(
                padding: const EdgeInsets.only(bottom: 7),
                child: Row(
                  children: List.generate(7, (day) {
                    final date = start.add(Duration(days: week * 7 + day));
                    final count =
                        sessions[AppDateUtils.dayKey(date)]?.length ?? 0;
                    final intensity = count == 0
                        ? .06
                        : (0.25 + count * .2).clamp(.25, .95);
                    return Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 3),
                        child: Tooltip(
                          message:
                              '${AppDateUtils.shortDate(date)} · $count session${count == 1 ? '' : 's'}',
                          child: AspectRatio(
                            aspectRatio: 1,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                color: theme.colorScheme.primary.withValues(
                                  alpha: intensity,
                                ),
                                borderRadius: BorderRadius.circular(5),
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Text('Less', style: theme.textTheme.labelSmall),
                const SizedBox(width: 6),
                ...[.06, .3, .5, .7, .95].map(
                  (alpha) => Container(
                    width: 12,
                    height: 12,
                    margin: const EdgeInsets.only(right: 4),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary.withValues(alpha: alpha),
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                ),
                Text('More', style: theme.textTheme.labelSmall),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _PaceChart extends StatelessWidget {
  const _PaceChart({required this.sessions});
  final List<ReadingSession> sessions;

  @override
  Widget build(BuildContext context) {
    if (sessions.isEmpty) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Center(
            child: Text(
              'Complete your first reading drill to start tracking your pace.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ),
      );
    }
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 18, 16, 14),
        child: SizedBox(
          height: 160,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: sessions.map((session) {
              final maxWpm = sessions
                  .map((item) => item.wpm)
                  .fold<int>(1, (a, b) => a > b ? a : b);
              final height = 22 + (session.wpm / maxWpm) * 92;
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        '${session.wpm}',
                        style: Theme.of(context).textTheme.labelSmall
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 6),
                      Container(
                        height: height,
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.primary
                              .withValues(
                                alpha:
                                    .45 + session.comprehensionAccuracy * .55,
                              ),
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(7),
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        AppDateUtils.shortDate(session.timestamp),
                        maxLines: 1,
                        overflow: TextOverflow.clip,
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}

class _SkillBar extends StatelessWidget {
  const _SkillBar({
    required this.label,
    required this.ratio,
    required this.count,
  });

  final String label;
  final double ratio;
  final int count;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = ratio >= .75
        ? const Color(0xFF3B9C82)
        : ratio >= .5
        ? const Color(0xFFE99C4B)
        : const Color(0xFFE26774);
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: Text(label, style: theme.textTheme.labelLarge)),
            Text(
              count == 0 ? 'No data' : Formatters.percent(ratio),
              style: theme.textTheme.labelMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        LinearProgressIndicator(
          value: count == 0 ? 0 : ratio,
          minHeight: 8,
          borderRadius: BorderRadius.circular(10),
          color: color,
          backgroundColor: color.withValues(alpha: .13),
        ),
      ],
    );
  }
}
