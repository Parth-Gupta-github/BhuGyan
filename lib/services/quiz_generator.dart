import 'dart:math';

import '../models/chapter.dart';
import '../models/quiz.dart';

/// Builds quiz questions directly from the curriculum data, so every layer is
/// automatically quizzable and content + quiz never drift apart.
class QuizGenerator {
  final Random _rng;
  QuizGenerator([int? seed]) : _rng = Random(seed);

  /// Generate a fresh quiz for [chapters]. All standard quizzes use the same
  /// [QuizConfig.standard]; the aspirant mock passes [QuizConfig.mock].
  List<QuizQuestion> generate({
    required List<Chapter> chapters,
    QuizConfig config = QuizConfig.standard,
  }) {

    // Shared pools used to build plausible distractors.
    final allStates = <String>{};
    final markerLabels = <String>[]; // every marker across all layers
    for (final ch in chapters) {
      for (final l in ch.layers) {
        allStates.addAll(l.stateCategories.keys);
        allStates.addAll(l.highlightStates);
        if (l.type == LayerType.markers) {
          markerLabels.addAll(l.markers.map((m) => m.label));
        }
      }
    }
    final statePool = allStates.toList();

    final pool = <QuizQuestion>[];
    for (final ch in chapters) {
      final tag = 'Ch ${ch.number} · ';
      for (final l in ch.layers) {
        switch (l.type) {
          case LayerType.choropleth:
            pool.addAll(_choropleth(l, tag));
            break;
          case LayerType.highlight:
            pool.addAll(_highlight(l, tag, statePool, config));
            break;
          case LayerType.markers:
            pool.addAll(_markers(l, tag, markerLabels));
            break;
        }
      }
    }

    pool.shuffle(_rng);
    final wanted = min(config.questionCount, pool.length);
    return pool.take(wanted).toList();
  }

  // "Which category does <state> fall under in <layer>?"
  List<QuizQuestion> _choropleth(ThematicLayer l, String tag) {
    final categories = l.legend.map((e) => e.label).toList();
    if (categories.length < 2) return const [];
    final out = <QuizQuestion>[];
    l.stateCategories.forEach((state, cat) {
      if (!categories.contains(cat)) return;
      final distractors = categories.where((c) => c != cat).toList()
        ..shuffle(_rng);
      final options = <String>[cat, ...distractors.take(3)]..shuffle(_rng);
      out.add(QuizQuestion(
        prompt: 'Under "${l.title}", which category does $state belong to?',
        options: options,
        answerIndex: options.indexOf(cat),
        topic: '$tag${l.title}',
        explanation: l.stateFacts[state],
      ));
    });
    return out;
  }

  // "Which of these is a <highlight label>?" and, for younger users, T/F items.
  List<QuizQuestion> _highlight(
    ThematicLayer l,
    String tag,
    List<String> statePool,
    QuizConfig config,
  ) {
    final out = <QuizQuestion>[];
    final yes = l.highlightStates.toList();
    final no = statePool.where((s) => !l.highlightStates.contains(s)).toList();
    final what = (l.highlightLabel.isEmpty ? l.title : l.highlightLabel)
        .toLowerCase();
    if (yes.isEmpty) return out;

    if (config.allowStateChoice && no.length >= 3) {
      final correct = (yes.toList()..shuffle(_rng)).first;
      final distractors = (no.toList()..shuffle(_rng)).take(3).toList();
      final options = <String>[correct, ...distractors]..shuffle(_rng);
      out.add(QuizQuestion(
        prompt: 'Which of these is a $what?',
        options: options,
        answerIndex: options.indexOf(correct),
        topic: '$tag${l.title}',
      ));
    }

    if (config.allowTrueFalse) {
      // One "true" and one "false" item for variety.
      final trueState = (yes.toList()..shuffle(_rng)).first;
      out.add(_trueFalse('$trueState is a $what.', true, '$tag${l.title}'));
      if (no.isNotEmpty) {
        final falseState = (no.toList()..shuffle(_rng)).first;
        out.add(_trueFalse('$falseState is a $what.', false, '$tag${l.title}'));
      }
    }
    return out;
  }

  // "Which of these belongs to <markers layer>?" with cross-layer distractors.
  List<QuizQuestion> _markers(
    ThematicLayer l,
    String tag,
    List<String> allMarkerLabels,
  ) {
    final mine = l.markers.map((m) => m.label).toSet();
    final others = allMarkerLabels.where((m) => !mine.contains(m)).toList();
    if (mine.isEmpty || others.length < 3) return const [];
    final out = <QuizQuestion>[];
    for (final m in l.markers) {
      final distractors = (others.toList()..shuffle(_rng)).take(3).toList();
      final options = <String>[m.label, ...distractors]..shuffle(_rng);
      out.add(QuizQuestion(
        prompt: 'Which of these belongs to "${l.title}"?',
        options: options,
        answerIndex: options.indexOf(m.label),
        topic: '$tag${l.title}',
        explanation: m.note,
      ));
    }
    return out;
  }

  QuizQuestion _trueFalse(String statement, bool isTrue, String topic) {
    const options = ['True', 'False'];
    return QuizQuestion(
      prompt: 'True or False: $statement',
      options: options,
      answerIndex: isTrue ? 0 : 1,
      topic: topic,
    );
  }
}
