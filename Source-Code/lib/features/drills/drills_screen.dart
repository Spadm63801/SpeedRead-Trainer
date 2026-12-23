import 'package:material_ui/material_ui.dart';

import '../../core/utils/formatters.dart';
import '../../core/widgets/responsive_container.dart';
import '../../core/widgets/section_header.dart';
import '../../data/models/passage.dart';
import '../../data/models/reading_session.dart';
import '../../data/models/schulte_result.dart';
import '../../state/app_state.dart';
import 'schulte_drill_screen.dart';

class DrillsScreen extends StatefulWidget {
  const DrillsScreen({
    super.key,
    required this.appState,
    required this.onStart,
  });

  final AppState appState;
  final Future<void> Function(
    Passage passage, {
    required ReadingMode mode,
    int? targetWpm,
  })
  onStart;

  @override
  State<DrillsScreen> createState() => _DrillsScreenState();
}

class _DrillsScreenState extends State<DrillsScreen> {
  SchulteMode _schulteMode = SchulteMode.numbers;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final latestCheckpoints = widget.appState.checkpoints.take(3).toList();
    return ResponsiveContainer(
      child: ListView(
        children: [
          Text(
            'Training drills',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
              letterSpacing: -.4,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            'Short, focused exercises to build speed and visual confidence.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 22),
          const SectionHeader(
            title: 'Focus your field of vision',
            subtitle: 'Keep your gaze centered and find each target in order',
          ),
          const SizedBox(height: 10),
          SegmentedButton<SchulteMode>(
            segments: const [
              ButtonSegment(
                value: SchulteMode.numbers,
                icon: Icon(Icons.pin_outlined),
                label: Text('Numbers'),
              ),
              ButtonSegment(
                value: SchulteMode.words,
                icon: Icon(Icons.text_fields_rounded),
                label: Text('Focus words'),
              ),
            ],
            selected: {_schulteMode},
            onSelectionChanged: (value) => setState(() {
              _schulteMode = value.first;
            }),
          ),
          const SizedBox(height: 10),
          ...[3, 4, 5].map(
            (size) => _DrillCard(
              title: '$size × $size Schulte grid',
              subtitle: size == 3
                  ? 'A quick peripheral-vision warm-up'
                  : size == 4
                  ? 'Build a steady, wider visual span'
                  : 'Challenge your focus under pressure',
              icon: Icons.grid_view_rounded,
              color: const Color(0xFF6D63D8),
              trailing:
                  widget.appState.bestSchulteTime(size, _schulteMode) == null
                  ? 'New'
                  : 'Best ${Formatters.tenths(widget.appState.bestSchulteTime(size, _schulteMode)!)}',
              onTap: () => Navigator.of(context).push<void>(
                MaterialPageRoute(
                  builder: (_) => SchulteDrillScreen(
                    appState: widget.appState,
                    gridSize: size,
                    mode: _schulteMode,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 23),
          const SectionHeader(
            title: 'Speed checkpoints',
            subtitle: 'Compare your pace and comprehension at each target',
          ),
          const SizedBox(height: 10),
          ...[200, 300, 400, 500].map(
            (speed) => _DrillCard(
              title: '$speed WPM checkpoint',
              subtitle: 'Read at a set pace, then test what stayed with you',
              icon: Icons.bolt_rounded,
              color: const Color(0xFFE99C4B),
              trailing: _checkpointResult(speed),
              onTap: () {
                final passage = _checkpointPassage(speed);
                widget.onStart(
                  passage,
                  mode: ReadingMode.checkpoint,
                  targetWpm: speed,
                );
              },
            ),
          ),
          if (latestCheckpoints.isNotEmpty) ...[
            const SizedBox(height: 18),
            const SectionHeader(title: 'Recent checkpoint results'),
            const SizedBox(height: 8),
            ...latestCheckpoints.map(
              (checkpoint) => Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: const Icon(Icons.speed_rounded),
                  title: Text('${checkpoint.targetWpm} WPM target'),
                  subtitle: Text(
                    '${checkpoint.passageTitle} · ${Formatters.percent(checkpoint.accuracy)} recall',
                  ),
                  trailing: Text(
                    '${checkpoint.actualWpm} WPM',
                    style: theme.textTheme.labelLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ),
          ],
          const SizedBox(height: 18),
        ],
      ),
    );
  }

  String _checkpointResult(int speed) {
    final matches = widget.appState.checkpoints.where(
      (item) => item.targetWpm == speed,
    );
    if (matches.isEmpty) return 'Try it';
    final result = matches.first;
    return '${Formatters.percent(result.accuracy)} recall';
  }

  Passage _checkpointPassage(int target) {
    final preferred = widget.appState.library.where((passage) {
      return passage.wordCount >= 100 &&
          passage.recommendedWpm <= target + 40 &&
          passage.recommendedWpm >= target - 90;
    }).toList()..sort((a, b) => a.wordCount.compareTo(b.wordCount));
    if (preferred.isNotEmpty) return preferred.first;
    return widget.appState.recommendation.passage;
  }
}

class _DrillCard extends StatelessWidget {
  const _DrillCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.trailing,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final String trailing;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.only(bottom: 9),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
        leading: CircleAvatar(
          backgroundColor: color.withValues(alpha: .13),
          foregroundColor: color,
          child: Icon(icon),
        ),
        title: Text(
          title,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 3),
          child: Text(subtitle, maxLines: 2, overflow: TextOverflow.ellipsis),
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              trailing,
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 3),
            Icon(
              Icons.arrow_forward_rounded,
              size: 17,
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ],
        ),
        onTap: onTap,
      ),
    );
  }
}
