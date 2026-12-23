import 'dart:async';
import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../../core/utils/formatters.dart';
import '../../data/models/schulte_result.dart';
import '../../state/app_state.dart';

class SchulteDrillScreen extends StatefulWidget {
  const SchulteDrillScreen({
    super.key,
    required this.appState,
    required this.gridSize,
    required this.mode,
  });

  final AppState appState;
  final int gridSize;
  final SchulteMode mode;

  @override
  State<SchulteDrillScreen> createState() => _SchulteDrillScreenState();
}

class _SchulteDrillScreenState extends State<SchulteDrillScreen> {
  static const _words = [
    'focus',
    'read',
    'learn',
    'clear',
    'think',
    'page',
    'calm',
    'ideas',
    'brain',
    'words',
    'study',
    'notes',
    'light',
    'eyes',
    'pause',
    'story',
    'sharp',
    'flow',
    'skill',
    'recall',
    'train',
    'quiet',
    'quick',
    'point',
    'meaning',
  ];

  late List<String> _targets;
  late List<String> _values;
  final Stopwatch _stopwatch = Stopwatch();
  int _next = 1;
  int _mistakes = 0;
  int _elapsed = 0;
  bool _complete = false;
  bool _saving = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _targets = widget.mode == SchulteMode.words
        ? _words.take(widget.gridSize * widget.gridSize).toList()
        : List.generate(
            widget.gridSize * widget.gridSize,
            (index) => '${index + 1}',
          );
    _values = List.of(_targets)..shuffle(Random());
    _stopwatch.start();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted || _complete) return;
      setState(() => _elapsed = _stopwatch.elapsed.inSeconds);
    });
  }

  Future<void> _tap(String value) async {
    if (_complete || _saving) return;
    if (value != _targets[_next - 1]) {
      setState(() => _mistakes++);
      return;
    }

    if (_next == _targets.length) {
      _stopwatch.stop();
      setState(() {
        _complete = true;
        _elapsed = _stopwatch.elapsed.inSeconds;
        _saving = true;
      });
      await widget.appState.addSchulteResult(
        SchulteResult(
          id: 'schulte_${DateTime.now().microsecondsSinceEpoch}',
          gridSize: widget.gridSize,
          mode: widget.mode,
          durationSeconds: _stopwatch.elapsedMilliseconds / 1000,
          mistakes: _mistakes,
          timestamp: DateTime.now(),
        ),
      );
      if (mounted) setState(() => _saving = false);
    } else {
      setState(() => _next++);
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _stopwatch.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final best = widget.appState.bestSchulteTime(widget.gridSize, widget.mode);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          '${widget.gridSize} × ${widget.gridSize} ${widget.mode.label.toLowerCase()}',
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Text(
                Formatters.timer(_elapsed),
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Text(
                    _complete
                        ? 'Great focus!'
                        : widget.mode == SchulteMode.numbers
                        ? 'Tap the numbers in order'
                        : 'Tap the words in order',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    _complete
                        ? 'You found every target with $_mistakes ${_mistakes == 1 ? 'mistake' : 'mistakes'}.'
                        : 'Keep your gaze near the center and use your peripheral vision.',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Expanded(
                    child: AspectRatio(
                      aspectRatio: 1,
                      child: GridView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: widget.gridSize,
                          crossAxisSpacing: 8,
                          mainAxisSpacing: 8,
                        ),
                        itemCount: _values.length,
                        itemBuilder: (context, index) {
                          final value = _values[index];
                          final targetIndex = _targets.indexOf(value);
                          final found =
                              targetIndex < _next ||
                              (_complete && targetIndex == _next);
                          return FilledButton.tonal(
                            onPressed: () => _tap(value),
                            style: FilledButton.styleFrom(
                              padding: EdgeInsets.zero,
                              backgroundColor: found
                                  ? theme.colorScheme.primary.withValues(
                                      alpha: .15,
                                    )
                                  : theme.colorScheme.surfaceContainerHighest,
                              foregroundColor: found
                                  ? theme.colorScheme.primary
                                  : theme.colorScheme.onSurface,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                            child: Text(
                              value,
                              style: theme.textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  if (best != null)
                    Text(
                      'Personal best · ${Formatters.tenths(best)}',
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  const SizedBox(height: 10),
                  if (_complete)
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: _saving
                            ? null
                            : () => Navigator.pop(context),
                        child: Text(_saving ? 'Saving result…' : 'Done'),
                      ),
                    )
                  else
                    Text(
                      'Next: ${_targets[_next - 1]} · $_next of ${_targets.length}',
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
