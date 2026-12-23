import 'package:material_ui/material_ui.dart';

import '../../data/models/passage.dart';
import '../../data/models/question.dart';
import '../../data/models/reading_session.dart';
import '../../state/adaptive_engine.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({
    super.key,
    required this.passage,
    required this.mode,
    required this.durationSeconds,
  });

  final Passage passage;
  final ReadingMode mode;
  final int durationSeconds;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _index = 0;
  final Map<String, int> _answers = {};

  QuizQuestion get _question => widget.passage.questions[_index];
  int? get _selected => _answers[_question.id];

  void _continue() {
    if (_selected == null) return;
    if (_index < widget.passage.questions.length - 1) {
      setState(() => _index++);
      return;
    }
    _submit();
  }

  void _submit() {
    final correct = widget.passage.questions
        .where((question) => _answers[question.id] == question.correctIndex)
        .length;
    final accuracy = correct / widget.passage.questions.length;
    final skillTotals = <String, List<int>>{};
    for (final question in widget.passage.questions) {
      skillTotals.putIfAbsent(question.skillTag.name, () => []);
      skillTotals[question.skillTag.name]!.add(
        _answers[question.id] == question.correctIndex ? 1 : 0,
      );
    }
    final skillScores = skillTotals.map(
      (key, values) =>
          MapEntry(key, values.reduce((a, b) => a + b) / values.length),
    );
    final wpm = AdaptiveEngine.computeWpm(
      wordCount: widget.passage.wordCount,
      durationSeconds: widget.durationSeconds,
    );
    final session = ReadingSession(
      id: 'session_${DateTime.now().microsecondsSinceEpoch}',
      passageId: widget.passage.id,
      passageTitle: widget.passage.title,
      category: widget.passage.category,
      difficulty: widget.passage.difficulty,
      mode: widget.mode,
      wordCount: widget.passage.wordCount,
      durationSeconds: widget.durationSeconds,
      wpm: wpm,
      comprehensionAccuracy: accuracy,
      retentionScore: AdaptiveEngine.computeRetentionScore(
        wpm: wpm,
        accuracy: accuracy,
      ),
      skillScores: skillScores,
      timestamp: DateTime.now(),
      correctCount: correct,
      totalQuestions: widget.passage.questions.length,
    );
    Navigator.of(context).pop(session);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final questionCount = widget.passage.questions.length;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quick recall check'),
        automaticallyImplyLeading: false,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Text(
                '${_index + 1} / $questionCount',
                style: theme.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 650),
            child: Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  LinearProgressIndicator(value: (_index + 1) / questionCount),
                  const SizedBox(height: 26),
                  Text(
                    'Take a breath. What do you remember?',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    _question.prompt,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                      height: 1.25,
                    ),
                  ),
                  const SizedBox(height: 10),
                  _SkillPill(tag: _question.skillTag),
                  const SizedBox(height: 17),
                  Expanded(
                    child: ListView.separated(
                      itemCount: _question.options.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 9),
                      itemBuilder: (context, optionIndex) {
                        final selected = _selected == optionIndex;
                        return Card(
                          color: selected
                              ? theme.colorScheme.primaryContainer
                              : null,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(18),
                            onTap: () => setState(
                              () => _answers[_question.id] = optionIndex,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 15,
                                vertical: 15,
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 27,
                                    height: 27,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: selected
                                          ? theme.colorScheme.primary
                                          : theme
                                                .colorScheme
                                                .surfaceContainerHighest,
                                    ),
                                    child: Text(
                                      String.fromCharCode(65 + optionIndex),
                                      style: theme.textTheme.labelMedium
                                          ?.copyWith(
                                            fontWeight: FontWeight.w800,
                                            color: selected
                                                ? theme.colorScheme.onPrimary
                                                : theme
                                                      .colorScheme
                                                      .onSurfaceVariant,
                                          ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      _question.options[optionIndex],
                                      style: theme.textTheme.bodyLarge
                                          ?.copyWith(
                                            fontWeight: selected
                                                ? FontWeight.w700
                                                : FontWeight.w500,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: _selected == null ? null : _continue,
                      child: Text(
                        _index == questionCount - 1
                            ? 'See my results'
                            : 'Next question',
                      ),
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

class _SkillPill extends StatelessWidget {
  const _SkillPill({required this.tag});
  final SkillTag tag;

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: const Icon(Icons.psychology_alt_outlined, size: 16),
      label: Text('${tag.label} check'),
      visualDensity: VisualDensity.compact,
      side: BorderSide.none,
    );
  }
}
