import 'dart:async';

import 'package:flutter/material.dart';

import '../../data/curriculum_repository.dart';
import '../../models/chapter.dart';
import '../../models/quiz.dart';
import '../../services/quiz_generator.dart';
import '../../theme/app_theme.dart';

/// Per-question state in the palette.
enum _QState { unattempted, answered, marked, current }

/// A full UPSC-style timed mock exam with negative marking, a question palette,
/// mark-for-review, and a reviewable results screen.
class MockExamScreen extends StatefulWidget {
  const MockExamScreen({super.key});

  @override
  State<MockExamScreen> createState() => _MockExamScreenState();
}

class _MockExamScreenState extends State<MockExamScreen> {
  static const double _markCorrect = 2.0;
  static const double _markWrong = -0.66;
  static const int _secondsPerQuestion = 36;

  late final List<QuizQuestion> _questions;
  late final List<int?> _answers;
  late final List<bool> _marked;

  int _index = 0;
  bool _submitted = false;

  Timer? _timer;
  int _remaining = 0;

  @override
  void initState() {
    super.initState();
    final allChapters = <Chapter>[];
    for (final level in CurriculumRepository.levels.where((l) => l.available)) {
      allChapters.addAll(level.chapters);
    }
    _questions = QuizGenerator().generate(
      chapters: allChapters,
      config: QuizConfig.mock,
    );
    _answers = List<int?>.filled(_questions.length, null);
    _marked = List<bool>.filled(_questions.length, false);
    _remaining = _questions.length * _secondsPerQuestion;
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    _timer?.cancel();
    if (_questions.isEmpty) return;
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return;
      setState(() {
        _remaining--;
        if (_remaining <= 0) {
          _remaining = 0;
          t.cancel();
          _submit();
        }
      });
    });
  }

  // --- Scoring ----------------------------------------------------------

  int get _correctCount {
    var n = 0;
    for (var i = 0; i < _questions.length; i++) {
      if (_answers[i] == _questions[i].answerIndex) n++;
    }
    return n;
  }

  int get _wrongCount {
    var n = 0;
    for (var i = 0; i < _questions.length; i++) {
      final a = _answers[i];
      if (a != null && a != _questions[i].answerIndex) n++;
    }
    return n;
  }

  int get _unattemptedCount =>
      _questions.length - _correctCount - _wrongCount;

  double get _netScore =>
      _correctCount * _markCorrect + _wrongCount * _markWrong;

  double get _maxScore => _questions.length * _markCorrect;

  // --- Navigation -------------------------------------------------------

  void _jumpTo(int i) => setState(() => _index = i);

  void _prev() {
    if (_index > 0) setState(() => _index--);
  }

  void _next() {
    if (_index < _questions.length - 1) setState(() => _index++);
  }

  void _toggleMark() => setState(() => _marked[_index] = !_marked[_index]);

  void _select(int option) {
    if (_submitted) return;
    setState(() => _answers[_index] = option);
  }

  void _submit() {
    _timer?.cancel();
    setState(() => _submitted = true);
  }

  _QState _stateOf(int i) {
    if (i == _index && !_submitted) return _QState.current;
    if (_marked[i]) return _QState.marked;
    if (_answers[i] != null) return _QState.answered;
    return _QState.unattempted;
  }

  String get _timeLabel {
    final m = (_remaining ~/ 60).toString().padLeft(2, '0');
    final s = (_remaining % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mock Exam'),
        actions: [
          if (!_submitted)
            Center(
              child: Padding(
                padding: const EdgeInsets.only(right: 16),
                child: Row(
                  children: [
                    Icon(Icons.timer_outlined,
                        size: 18, color: scheme.onPrimary),
                    const SizedBox(width: 4),
                    Text(_timeLabel,
                        style: TextStyle(
                            color: scheme.onPrimary,
                            fontWeight: FontWeight.bold,
                            fontSize: 16)),
                  ],
                ),
              ),
            ),
        ],
      ),
      body: _questions.isEmpty
          ? const Center(child: Text('No questions available.'))
          : _submitted
              ? _results(context)
              : _exam(context),
    );
  }

  // --- Exam view --------------------------------------------------------

  Widget _exam(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final q = _questions[_index];
    final chosen = _answers[_index];
    final isLast = _index == _questions.length - 1;

    return Column(
      children: [
        _palette(context),
        const Divider(height: 1),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text('Q ${_index + 1} / ${_questions.length}',
                        style: TextStyle(
                            color: scheme.primary,
                            fontWeight: FontWeight.w700)),
                    const Spacer(),
                    Text(q.topic,
                        style: TextStyle(
                            color: scheme.onSurfaceVariant, fontSize: 12)),
                  ],
                ),
                const SizedBox(height: 12),
                Text(q.prompt,
                    style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        height: 1.3)),
                const SizedBox(height: 20),
                for (var i = 0; i < q.options.length; i++)
                  _optionTile(context, i, chosen),
              ],
            ),
          ),
        ),
        _controls(context, isLast),
      ],
    );
  }

  Widget _palette(BuildContext context) {
    return Container(
      height: 56,
      alignment: Alignment.centerLeft,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        itemCount: _questions.length,
        separatorBuilder: (_, __) => const SizedBox(width: 6),
        itemBuilder: (context, i) => _paletteChip(context, i),
      ),
    );
  }

  Widget _paletteChip(BuildContext context, int i) {
    final scheme = Theme.of(context).colorScheme;
    final state = _stateOf(i);
    Color bg;
    Color fg = Colors.white;
    switch (state) {
      case _QState.answered:
        bg = const Color(0xFF2E7D32);
        break;
      case _QState.marked:
        bg = const Color(0xFFE6A700);
        break;
      case _QState.current:
        bg = AppTheme.seed;
        break;
      case _QState.unattempted:
        bg = scheme.surfaceContainerHighest;
        fg = scheme.onSurfaceVariant;
        break;
    }
    final isCurrent = i == _index;
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: () => _jumpTo(i),
      child: Container(
        width: 38,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(8),
          border: isCurrent
              ? Border.all(color: AppTheme.seed, width: 2.5)
              : null,
        ),
        child: Text('${i + 1}',
            style: TextStyle(
                color: fg, fontWeight: FontWeight.bold, fontSize: 13)),
      ),
    );
  }

  Widget _optionTile(BuildContext context, int i, int? chosen) {
    final scheme = Theme.of(context).colorScheme;
    final selected = chosen == i;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => _select(i),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          decoration: BoxDecoration(
            color: selected
                ? scheme.primaryContainer
                : scheme.surfaceContainerHighest.withOpacity(0.4),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: selected ? scheme.primary : scheme.outlineVariant,
              width: selected ? 2 : 1,
            ),
          ),
          child: Row(
            children: [
              Icon(
                selected
                    ? Icons.radio_button_checked
                    : Icons.radio_button_unchecked,
                size: 20,
                color: selected ? scheme.primary : scheme.onSurfaceVariant,
              ),
              const SizedBox(width: 12),
              Expanded(
                  child: Text(_questions[_index].options[i],
                      style: const TextStyle(fontSize: 15))),
            ],
          ),
        ),
      ),
    );
  }

  Widget _controls(BuildContext context, bool isLast) {
    final scheme = Theme.of(context).colorScheme;
    final marked = _marked[_index];
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Divider(height: 1),
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: Chip(
              avatar: const Icon(Icons.public, size: 16),
              label: const Text('Cross-class pool · Classes 6–12',
                  style: TextStyle(fontSize: 11)),
              visualDensity: VisualDensity.compact,
            ),
          ),
          Padding(
            padding:
                const EdgeInsets.fromLTRB(12, 0, 12, 12),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _index == 0 ? null : _prev,
                    icon: const Icon(Icons.chevron_left, size: 20),
                    label: const Text('Prev'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _toggleMark,
                    icon: Icon(
                        marked ? Icons.flag : Icons.flag_outlined,
                        size: 18,
                        color: marked ? const Color(0xFFE6A700) : null),
                    label: Text(marked ? 'Marked' : 'Review',
                        style: const TextStyle(fontSize: 13)),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: isLast
                      ? FilledButton(
                          onPressed: _confirmSubmit,
                          style: FilledButton.styleFrom(
                              backgroundColor: scheme.primary),
                          child: const Text('Submit'),
                        )
                      : FilledButton.icon(
                          onPressed: _next,
                          label: const Text('Next'),
                          icon: const Icon(Icons.chevron_right, size: 20),
                        ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _confirmSubmit() {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Submit exam?'),
        content: Text(
            '$_unattemptedCount unattempted. Negative marking applies '
            '(+2 / −0.66). This cannot be undone.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Keep going')),
          FilledButton(
            onPressed: () {
              Navigator.pop(ctx);
              _submit();
            },
            child: const Text('Submit'),
          ),
        ],
      ),
    );
  }

  // --- Results view -----------------------------------------------------

  Widget _results(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final net = _netScore;
    final pct = _maxScore == 0 ? 0 : (net / _maxScore * 100).round();
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Card(
          color: scheme.primary,
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              children: [
                Text('Net score',
                    style: TextStyle(color: scheme.onPrimary.withOpacity(0.8))),
                const SizedBox(height: 6),
                Text(
                    '${net.toStringAsFixed(2)} / ${_maxScore.toStringAsFixed(0)}',
                    style: TextStyle(
                        color: scheme.onPrimary,
                        fontSize: 34,
                        fontWeight: FontWeight.bold)),
                Text('$pct% (with negative marking)',
                    style: TextStyle(color: scheme.onPrimary.withOpacity(0.8))),
                const SizedBox(height: 8),
                Text('Raw: $_correctCount / ${_questions.length} correct',
                    style: TextStyle(color: scheme.onPrimary.withOpacity(0.9))),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            _statCard(context, 'Correct', _correctCount,
                const Color(0xFF2E7D32), Icons.check_circle),
            const SizedBox(width: 10),
            _statCard(context, 'Wrong', _wrongCount,
                const Color(0xFFC62828), Icons.cancel),
            const SizedBox(width: 10),
            _statCard(context, 'Skipped', _unattemptedCount,
                scheme.onSurfaceVariant, Icons.remove_circle_outline),
          ],
        ),
        const SizedBox(height: 18),
        Text('Review',
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        for (var i = 0; i < _questions.length; i++) _reviewTile(context, i),
        const SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          child: FilledButton(
            onPressed: () => Navigator.pop(context),
            child: const Padding(
              padding: EdgeInsets.symmetric(vertical: 12),
              child: Text('Done'),
            ),
          ),
        ),
      ],
    );
  }

  Widget _statCard(BuildContext context, String label, int value, Color color,
      IconData icon) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 6),
          child: Column(
            children: [
              Icon(icon, color: color),
              const SizedBox(height: 6),
              Text('$value',
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 2),
              Text(label,
                  style: TextStyle(
                      fontSize: 11,
                      color: Theme.of(context).colorScheme.onSurfaceVariant)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _reviewTile(BuildContext context, int i) {
    final q = _questions[i];
    final chosen = _answers[i];
    final ok = chosen == q.answerIndex;
    final skipped = chosen == null;
    final color = skipped
        ? Theme.of(context).colorScheme.onSurfaceVariant
        : (ok ? const Color(0xFF2E7D32) : const Color(0xFFC62828));
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
              skipped
                  ? Icons.remove_circle_outline
                  : (ok ? Icons.check_circle : Icons.cancel),
              color: color,
              size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Q${i + 1}. ${q.prompt}',
                    style: const TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text(
                  ok
                      ? 'Correct: ${q.answer}'
                      : 'Your answer: ${skipped ? '—' : q.options[chosen]}   →   Correct: ${q.answer}',
                  style: TextStyle(color: color, fontSize: 13),
                ),
                if (q.explanation != null) ...[
                  const SizedBox(height: 4),
                  Text(q.explanation!,
                      style: TextStyle(
                          fontSize: 12.5,
                          height: 1.3,
                          color: Theme.of(context)
                              .colorScheme
                              .onSurfaceVariant)),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
