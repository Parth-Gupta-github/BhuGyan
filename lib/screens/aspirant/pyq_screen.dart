import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../data/curriculum_repository.dart';
import '../../models/chapter.dart';
import '../../models/quiz.dart';
import '../../theme/app_theme.dart';

/// Map-based previous-year-style MCQs built from curriculum highlight layers
/// and state facts, with curated fallbacks. Immediate feedback per question.
class PyqScreen extends StatefulWidget {
  const PyqScreen({super.key});

  @override
  State<PyqScreen> createState() => _PyqScreenState();
}

class _PyqScreenState extends State<PyqScreen> {
  late final List<QuizQuestion> _questions;
  int _index = 0;
  int? _chosen;
  bool _answered = false;
  int _score = 0;
  bool _done = false;

  @override
  void initState() {
    super.initState();
    _questions = _build();
  }

  // --- Question building ------------------------------------------------

  List<QuizQuestion> _build() {
    final rng = math.Random();
    final out = <QuizQuestion>[];

    // Gather highlight layers and choropleth state facts from a few grades.
    final highlights = <ThematicLayer>[];
    final facts = <MapEntry<String, String>>[];
    final allStates = <String>{};

    for (final grade in [10, 9, 8]) {
      for (final ch in CurriculumRepository.byGrade(grade).chapters) {
        for (final l in ch.layers) {
          allStates.addAll(l.highlightStates);
          allStates.addAll(l.stateCategories.keys);
          if (l.type == LayerType.highlight && l.highlightStates.length >= 3) {
            highlights.add(l);
          }
          l.stateFacts.forEach((state, fact) {
            if (fact.trim().isNotEmpty) facts.add(MapEntry(state, fact));
          });
        }
      }
    }
    final statePool = allStates.toList();

    // "Which is NOT a major <X> state?" questions.
    highlights.shuffle(rng);
    for (final l in highlights) {
      if (out.length >= 5) break;
      final outsiders = statePool
          .where((s) => !l.highlightStates.contains(s))
          .toList()
        ..shuffle(rng);
      if (outsiders.isEmpty) continue;
      final answer = outsiders.first; // the odd one out
      final insiders = l.highlightStates.toList()..shuffle(rng);
      if (insiders.length < 3) continue;
      final options = <String>[answer, ...insiders.take(3)]..shuffle(rng);
      final label = l.highlightLabel.isEmpty
          ? l.title.toLowerCase()
          : l.highlightLabel.toLowerCase();
      out.add(QuizQuestion(
        prompt:
            'Which of the following is NOT a $label?',
        options: options,
        answerIndex: options.indexOf(answer),
        topic: 'PYQ · ${l.title}',
        explanation:
            '$answer is not among the major states for "${l.title}".',
      ));
    }

    // "Identify the state" from a state fact.
    facts.shuffle(rng);
    for (final f in facts) {
      if (out.length >= 8) break;
      final distractors = statePool
          .where((s) => s != f.key)
          .toList()
        ..shuffle(rng);
      if (distractors.length < 3) continue;
      final options = <String>[f.key, ...distractors.take(3)]..shuffle(rng);
      out.add(QuizQuestion(
        prompt: 'Identify the state: "${f.value}"',
        options: options,
        answerIndex: options.indexOf(f.key),
        topic: 'PYQ · State identification',
      ));
    }

    // Top up / fall back to curated PYQ-style MCQs if data was thin.
    for (final q in _curated) {
      if (out.length >= 8) break;
      out.add(q);
    }

    out.shuffle(rng);
    return out.take(8).toList();
  }

  /// Curated, factually-correct Indian-geography PYQ-style MCQs.
  static const _curated = [
    QuizQuestion(
      prompt: 'Which one of the following is NOT a major coal-producing state?',
      options: ['Jharkhand', 'Chhattisgarh', 'Kerala', 'Odisha'],
      answerIndex: 2,
      topic: 'PYQ · Minerals & Energy',
      explanation: 'Kerala has no significant coal reserves; coal lies mainly '
          'in the Gondwana rocks of the eastern plateau.',
    ),
    QuizQuestion(
      prompt: 'The Tropic of Cancer does NOT pass through which state?',
      options: ['Rajasthan', 'Madhya Pradesh', 'Tamil Nadu', 'Jharkhand'],
      answerIndex: 2,
      topic: 'PYQ · Location',
      explanation: 'The Tropic of Cancer (23.5°N) passes through 8 states; '
          'Tamil Nadu lies south of it.',
    ),
    QuizQuestion(
      prompt: 'Identify the state: largest producer of tea in India.',
      options: ['Assam', 'Kerala', 'Punjab', 'Gujarat'],
      answerIndex: 0,
      topic: 'PYQ · Agriculture',
      explanation: 'Assam, with its Brahmaputra valley plantations, leads tea '
          'production.',
    ),
    QuizQuestion(
      prompt: 'Which state is the largest producer of bauxite in India?',
      options: ['Odisha', 'Punjab', 'Haryana', 'West Bengal'],
      answerIndex: 0,
      topic: 'PYQ · Minerals',
      explanation: 'Odisha leads bauxite (aluminium ore) production.',
    ),
    QuizQuestion(
      prompt: 'Which of the following is NOT a Himalayan state?',
      options: ['Uttarakhand', 'Sikkim', 'Chhattisgarh', 'Himachal Pradesh'],
      answerIndex: 2,
      topic: 'PYQ · Physiography',
      explanation: 'Chhattisgarh is a peninsular-plateau state, not Himalayan.',
    ),
    QuizQuestion(
      prompt: 'Black (regur) soil is most suited to which crop?',
      options: ['Cotton', 'Tea', 'Coffee', 'Rubber'],
      answerIndex: 0,
      topic: 'PYQ · Soils',
      explanation: 'Black soil retains moisture and is the classic cotton soil '
          'of the Deccan.',
    ),
    QuizQuestion(
      prompt: 'The Western Ghats are also known as the:',
      options: ['Sahyadris', 'Aravallis', 'Nilgiris', 'Vindhyas'],
      answerIndex: 0,
      topic: 'PYQ · Physiography',
      explanation: 'The Western Ghats are called the Sahyadris.',
    ),
    QuizQuestion(
      prompt: 'Which state has the longest coastline in India?',
      options: ['Gujarat', 'Tamil Nadu', 'Maharashtra', 'Kerala'],
      answerIndex: 0,
      topic: 'PYQ · Location',
      explanation: 'Gujarat has the longest coastline among Indian states.',
    ),
  ];

  // --- Interaction ------------------------------------------------------

  void _choose(int i) {
    if (_answered) return;
    setState(() {
      _chosen = i;
      _answered = true;
      if (i == _questions[_index].answerIndex) _score++;
    });
  }

  void _next() {
    if (_index < _questions.length - 1) {
      setState(() {
        _index++;
        _chosen = null;
        _answered = false;
      });
    } else {
      setState(() => _done = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('PYQ-style Questions')),
      body: _questions.isEmpty
          ? const Center(child: Text('No questions available.'))
          : _done
              ? _results(context)
              : _question(context),
    );
  }

  Widget _question(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final q = _questions[_index];
    final isLast = _index == _questions.length - 1;

    return Column(
      children: [
        LinearProgressIndicator(
          value: (_index + (_answered ? 1 : 0)) / _questions.length,
        ),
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
                        style: const TextStyle(
                            color: AppTheme.seed,
                            fontWeight: FontWeight.w600,
                            fontSize: 12)),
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
                  _optionTile(context, i, q),
                if (_answered && q.explanation != null) ...[
                  const SizedBox(height: 16),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: scheme.surfaceContainerHighest.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.info_outline, size: 18),
                        const SizedBox(width: 8),
                        Expanded(
                            child: Text(q.explanation!,
                                style: const TextStyle(height: 1.35))),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _answered ? _next : null,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Text(isLast ? 'Finish' : 'Next question'),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _optionTile(BuildContext context, int i, QuizQuestion q) {
    final scheme = Theme.of(context).colorScheme;
    final correct = q.answerIndex;
    Color bg = scheme.surfaceContainerHighest.withOpacity(0.4);
    Color border = scheme.outlineVariant;
    Widget? trailing;
    if (_answered) {
      if (i == correct) {
        bg = const Color(0xFFE6F4EA);
        border = const Color(0xFF2E7D32);
        trailing = const Icon(Icons.check_circle, color: Color(0xFF2E7D32));
      } else if (i == _chosen) {
        bg = const Color(0xFFFDECEA);
        border = const Color(0xFFC62828);
        trailing = const Icon(Icons.cancel, color: Color(0xFFC62828));
      }
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: _answered ? null : () => _choose(i),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: border, width: _answered ? 2 : 1),
          ),
          child: Row(
            children: [
              Expanded(
                  child: Text(q.options[i],
                      style: TextStyle(
                          fontSize: 15,
                          color: _answered &&
                                  (i == correct || i == _chosen)
                              ? Colors.black87
                              : scheme.onSurface))),
              if (trailing != null) trailing,
            ],
          ),
        ),
      ),
    );
  }

  Widget _results(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final pct = (_score / _questions.length * 100).round();
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Card(
          color: scheme.primary,
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Icon(Icons.public, color: scheme.onPrimary, size: 40),
                const SizedBox(height: 10),
                Text('$_score / ${_questions.length}',
                    style: TextStyle(
                        color: scheme.onPrimary,
                        fontSize: 36,
                        fontWeight: FontWeight.bold)),
                Text('$pct% correct',
                    style:
                        TextStyle(color: scheme.onPrimary.withOpacity(0.85))),
              ],
            ),
          ),
        ),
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
}
