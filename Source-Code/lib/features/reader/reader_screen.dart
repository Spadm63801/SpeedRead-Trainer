import 'dart:async';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../core/utils/formatters.dart';
import '../../data/models/passage.dart';
import '../../data/models/reading_session.dart';
import '../../data/models/speed_checkpoint.dart';
import '../../state/app_state.dart';
import 'quiz_screen.dart';
import 'session_result_screen.dart';

class ReaderScreen extends StatefulWidget {
  const ReaderScreen({
    super.key,
    required this.appState,
    required this.passage,
    required this.mode,
    this.targetWpm,
  });

  final AppState appState;
  final Passage passage;
  final ReadingMode mode;
  final int? targetWpm;

  @override
  State<ReaderScreen> createState() => _ReaderScreenState();
}

class _ReaderScreenState extends State<ReaderScreen> {
  late final Stopwatch _stopwatch;
  late final List<String> _words;
  Timer? _rsvpTimer;
  Timer? _elapsedTimer;
  int _wordIndex = 0;
  int _elapsed = 0;
  bool _isPaused = false;
  bool _showOriginal = false;
  bool _isFinishing = false;

  int get _speed => widget.targetWpm ?? widget.appState.settings.defaultRsvpWpm;

  bool get _isRsvp => widget.mode == ReadingMode.rsvp;

  @override
  void initState() {
    super.initState();
    _words = widget.passage.words;
    _stopwatch = Stopwatch()..start();
    _elapsedTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() => _elapsed = _stopwatch.elapsed.inSeconds);
    });
    if (_isRsvp) _startRsvpTimer();
  }

  void _startRsvpTimer() {
    _rsvpTimer?.cancel();
    final milliseconds = (60000 / _speed).round().clamp(50, 5000);
    _rsvpTimer = Timer.periodic(Duration(milliseconds: milliseconds), (_) {
      if (!mounted || _isPaused) return;
      if (_wordIndex >= _words.length - 1) {
        _rsvpTimer?.cancel();
        _finishReading();
      } else {
        setState(() => _wordIndex++);
      }
    });
  }

  Future<void> _finishReading() async {
    if (_isFinishing) return;
    _isFinishing = true;
    _rsvpTimer?.cancel();
    _stopwatch.stop();
    final session = await Navigator.of(context).push<ReadingSession>(
      MaterialPageRoute(
        builder: (_) => QuizScreen(
          passage: widget.passage,
          mode: widget.mode,
          durationSeconds: math.max(1, _stopwatch.elapsed.inSeconds),
        ),
      ),
    );
    if (session == null || !mounted) {
      _isFinishing = false;
      if (mounted) {
        _stopwatch.start();
        if (_isRsvp && _wordIndex < _words.length - 1) {
          _startRsvpTimer();
        }
      }
      return;
    }
    await widget.appState.addSession(session);
    if (widget.mode == ReadingMode.checkpoint && mounted) {
      await widget.appState.addCheckpoint(
        SpeedCheckpoint(
          id: 'checkpoint_${DateTime.now().microsecondsSinceEpoch}',
          targetWpm: widget.targetWpm ?? _speed,
          actualWpm: session.wpm,
          accuracy: session.comprehensionAccuracy,
          retentionScore: session.retentionScore,
          passageId: session.passageId,
          passageTitle: session.passageTitle,
          timestamp: session.timestamp,
        ),
      );
    }
    if (!mounted) return;
    final navigator = Navigator.of(context);
    await navigator.pushReplacement<void, void>(
      MaterialPageRoute(
        builder: (_) =>
            SessionResultScreen(session: session, onDone: navigator.pop),
      ),
    );
  }

  @override
  void dispose() {
    _rsvpTimer?.cancel();
    _elapsedTimer?.cancel();
    _stopwatch.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final total = _words.length;
    final progress = _isRsvp ? (_wordIndex + 1) / total : 0.0;
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.mode == ReadingMode.checkpoint
                  ? 'Speed checkpoint'
                  : _isRsvp
                  ? 'RSVP reading'
                  : 'Guided reading',
            ),
            Text(
              '${widget.passage.difficulty.label} · ${widget.passage.category}',
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
        actions: [
          TextButton.icon(
            onPressed: () => _showExitDialog(context),
            icon: const Icon(Icons.close_rounded),
            label: const Text('Exit'),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: Column(
              children: [
                LinearProgressIndicator(
                  value: _isRsvp ? progress : null,
                  minHeight: 3,
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 22),
                    child: _isRsvp ? _buildRsvp(theme) : _buildGuided(theme),
                  ),
                ),
                _readerControls(theme),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGuided(ThemeData theme) {
    return Column(
      children: [
        const SizedBox(height: 18),
        Row(
          children: [
            Expanded(
              child: Text(
                widget.passage.title,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            Text(
              Formatters.timer(_elapsed),
              style: theme.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w700,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 22),
            child: Text(
              widget.passage.content.trim(),
              style: theme.textTheme.bodyLarge?.copyWith(
                height: 1.85,
                fontSize: 18,
                letterSpacing: .1,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRsvp(ThemeData theme) {
    final word = _words[math.min(_wordIndex, _words.length - 1)];
    final cleanWord = word.replaceAll(
      RegExp(r'^[^A-Za-z0-9]+|[^A-Za-z0-9]+$'),
      '',
    );
    final pivot = cleanWord.isEmpty ? 0 : (cleanWord.length / 2).floor();
    final pivotIndex = word.indexOf(cleanWord) + pivot;
    return Column(
      children: [
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: Text(
                widget.passage.title,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            Text(
              '${_wordIndex + 1} / ${_words.length}',
              style: theme.textTheme.labelLarge,
            ),
          ],
        ),
        const Spacer(),
        SizedBox(
          height: 230,
          width: double.infinity,
          child: _showOriginal
              ? SingleChildScrollView(
                  child: Text(
                    widget.passage.content.trim(),
                    style: theme.textTheme.bodyLarge?.copyWith(height: 1.8),
                  ),
                )
              : GestureDetector(
                  onTap: () => setState(() => _isPaused = !_isPaused),
                  child: Center(
                    child: RichText(
                      text: TextSpan(
                        style: theme.textTheme.displaySmall?.copyWith(
                          fontWeight: FontWeight.w700,
                          letterSpacing: -.5,
                        ),
                        children: [
                          TextSpan(text: word.substring(0, pivotIndex)),
                          TextSpan(
                            text: pivotIndex < word.length
                                ? word[pivotIndex]
                                : '',
                            style: TextStyle(color: theme.colorScheme.primary),
                          ),
                          TextSpan(
                            text: pivotIndex + 1 < word.length
                                ? word.substring(pivotIndex + 1)
                                : '',
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
        ),
        const Spacer(),
        Text(
          _isPaused
              ? 'Paused · tap word to continue'
              : '$_speed words per minute',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _readerControls(ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 18),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (_isRsvp)
            Row(
              children: [
                const Icon(Icons.slow_motion_video_rounded),
                Expanded(
                  child: Slider(
                    min: 180,
                    max: 700,
                    divisions: 52,
                    value: _speed.clamp(180, 700).toDouble(),
                    label: '$_speed WPM',
                    onChanged: widget.targetWpm != null
                        ? null
                        : (value) {
                            widget.appState.updateSettings(
                              widget.appState.settings.copyWith(
                                defaultRsvpWpm: value.round(),
                              ),
                            );
                            _rsvpTimer?.cancel();
                            _startRsvpTimer();
                            setState(() {});
                          },
                  ),
                ),
                Text('$_speed'),
              ],
            )
          else
            Row(
              children: [
                Expanded(
                  child: Text(
                    '${widget.passage.wordCount} words · ${Formatters.timer(_elapsed)} elapsed',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          if (_isRsvp)
            Row(
              children: [
                TextButton.icon(
                  onPressed: () =>
                      setState(() => _showOriginal = !_showOriginal),
                  icon: Icon(
                    _showOriginal
                        ? Icons.center_focus_strong
                        : Icons.visibility_outlined,
                  ),
                  label: Text(_showOriginal ? 'Hide passage' : 'Show passage'),
                ),
                const Spacer(),
                TextButton(
                  onPressed: () => setState(() => _isPaused = !_isPaused),
                  child: Text(_isPaused ? 'Resume' : 'Pause'),
                ),
              ],
            ),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: _finishReading,
              icon: const Icon(Icons.check_rounded),
              label: const Text('Finish reading & take quiz'),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showExitDialog(BuildContext context) async {
    final exit = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Leave this session?'),
        content: const Text(
          'Your reading progress will not be saved until you finish the quiz.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Keep reading'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Leave'),
          ),
        ],
      ),
    );
    if (exit == true && context.mounted) Navigator.pop(context);
  }
}
