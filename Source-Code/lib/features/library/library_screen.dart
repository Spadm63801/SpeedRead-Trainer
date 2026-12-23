import 'package:material_ui/material_ui.dart';

import '../../core/widgets/responsive_container.dart';
import '../../core/widgets/section_header.dart';
import '../../data/models/passage.dart';
import '../../data/models/reading_session.dart';
import '../../state/app_state.dart';

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({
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
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  final _searchController = TextEditingController();
  DifficultyLevel? _difficulty;
  String? _category;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final query = _searchController.text.trim().toLowerCase();
    final passages = widget.appState.library.where((passage) {
      final matchesQuery =
          query.isEmpty ||
          passage.title.toLowerCase().contains(query) ||
          passage.summary.toLowerCase().contains(query) ||
          passage.category.toLowerCase().contains(query);
      return matchesQuery &&
          (_difficulty == null || passage.difficulty == _difficulty) &&
          (_category == null || passage.category == _category);
    }).toList();

    return ResponsiveContainer(
      child: ListView(
        children: [
          Text(
            'Practice library',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
              letterSpacing: -.4,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            'A complete offline library, ready whenever you are.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 18),
          TextField(
            controller: _searchController,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              hintText: 'Search topics or titles',
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: query.isNotEmpty
                  ? IconButton(
                      tooltip: 'Clear search',
                      onPressed: () {
                        _searchController.clear();
                        setState(() {});
                      },
                      icon: const Icon(Icons.close_rounded),
                    )
                  : null,
            ),
          ),
          const SizedBox(height: 16),
          const SectionHeader(title: 'Difficulty'),
          const SizedBox(height: 7),
          Wrap(
            spacing: 8,
            children: [
              _FilterChip(
                label: 'All levels',
                selected: _difficulty == null,
                onSelected: () => setState(() => _difficulty = null),
              ),
              ...DifficultyLevel.values.map(
                (level) => _FilterChip(
                  label: level.label,
                  selected: _difficulty == level,
                  onSelected: () => setState(() => _difficulty = level),
                ),
              ),
            ],
          ),
          const SizedBox(height: 13),
          const SectionHeader(title: 'Topic'),
          const SizedBox(height: 7),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              _FilterChip(
                label: 'All topics',
                selected: _category == null,
                onSelected: () => setState(() => _category = null),
              ),
              ...(widget.appState.library
                      .map((p) => p.category)
                      .toSet()
                      .toList()
                    ..sort())
                  .map(
                    (category) => _FilterChip(
                      label: category,
                      selected: _category == category,
                      onSelected: () => setState(() => _category = category),
                    ),
                  ),
            ],
          ),
          const SizedBox(height: 17),
          SectionHeader(
            title: '${passages.length} passages',
            subtitle: 'No internet connection needed',
          ),
          const SizedBox(height: 9),
          if (passages.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Text(
                  'No passages match these filters. Try another topic or level.',
                ),
              ),
            )
          else
            ...passages.map(
              (passage) => Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: InkWell(
                  borderRadius: BorderRadius.circular(18),
                  onTap: () => _showPreview(context, passage),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            _Tag(label: passage.difficulty.label),
                            const SizedBox(width: 7),
                            _Tag(label: passage.category),
                            const Spacer(),
                            Text(
                              '${passage.wordCount} words',
                              style: theme.textTheme.labelMedium?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 11),
                        Text(
                          passage.title,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          passage.summary,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Icon(
                              Icons.timer_outlined,
                              size: 15,
                              color: theme.colorScheme.primary,
                            ),
                            const SizedBox(width: 5),
                            Text(
                              '~${passage.estimatedMinutes} min',
                              style: theme.textTheme.labelMedium,
                            ),
                            const Spacer(),
                            Text(
                              'Preview',
                              style: theme.textTheme.labelLarge?.copyWith(
                                color: theme.colorScheme.primary,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(width: 4),
                            Icon(
                              Icons.arrow_forward_rounded,
                              size: 16,
                              color: theme.colorScheme.primary,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Future<void> _showPreview(BuildContext context, Passage passage) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(22, 6, 22, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                passage.title,
                style: Theme.of(context).textTheme.headlineSmall
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 8),
              Text(
                '${passage.category} · ${passage.difficulty.label} · ${passage.wordCount} words',
              ),
              const SizedBox(height: 13),
              Text(
                passage.summary,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Navigator.pop(context);
                        widget.onStart(passage, mode: ReadingMode.guided);
                      },
                      icon: const Icon(Icons.format_align_left_rounded),
                      label: const Text('Guided'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: () {
                        Navigator.pop(context);
                        widget.onStart(
                          passage,
                          mode: ReadingMode.rsvp,
                          targetWpm: widget.appState.settings.defaultRsvpWpm,
                        );
                      },
                      icon: const Icon(Icons.bolt_rounded),
                      label: const Text('RSVP'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onSelected,
  });

  final String label;
  final bool selected;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) => FilterChip(
    label: Text(label),
    selected: selected,
    onSelected: (_) => onSelected(),
    showCheckmark: false,
  );
}

class _Tag extends StatelessWidget {
  const _Tag({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: color.secondaryContainer,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: color.onSecondaryContainer,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
