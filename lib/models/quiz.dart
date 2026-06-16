import 'user_profile.dart';

/// A single multiple-choice question generated from the curriculum data.
class QuizQuestion {
  final String prompt;
  final List<String> options;
  final int answerIndex;

  /// Where this came from, e.g. "Ch 1 · Major Soil Types".
  final String topic;
  final String? explanation;

  const QuizQuestion({
    required this.prompt,
    required this.options,
    required this.answerIndex,
    required this.topic,
    this.explanation,
  });

  String get answer => options[answerIndex];
}

/// How many / how hard, derived from the user's [ContentLevel].
class QuizConfig {
  final int questionCount;

  /// Allow simple True/False items (used for younger learners).
  final bool allowTrueFalse;

  /// Allow tougher "which state" multiple-choice items.
  final bool allowStateChoice;

  /// Seconds per question, or null for no timer.
  final int? secondsPerQuestion;

  const QuizConfig({
    required this.questionCount,
    required this.allowTrueFalse,
    required this.allowStateChoice,
    this.secondsPerQuestion,
  });

  /// The single standard quiz format used for all chapter & mixed quizzes,
  /// across every class and plan (content difficulty does not vary by plan).
  static const standard = QuizConfig(
    questionCount: 8,
    allowTrueFalse: true,
    allowStateChoice: true,
  );

  /// The aspirant full mock-exam format (more questions, timed).
  static const mock = QuizConfig(
    questionCount: 25,
    allowTrueFalse: false,
    allowStateChoice: true,
    secondsPerQuestion: 36,
  );

  static QuizConfig forLevel(ContentLevel level) {
    switch (level) {
      case ContentLevel.foundation:
        return const QuizConfig(
          questionCount: 6,
          allowTrueFalse: true,
          allowStateChoice: false,
        );
      case ContentLevel.core:
        return const QuizConfig(
          questionCount: 8,
          allowTrueFalse: true,
          allowStateChoice: true,
        );
      case ContentLevel.advanced:
        return const QuizConfig(
          questionCount: 12,
          allowTrueFalse: false,
          allowStateChoice: true,
          secondsPerQuestion: 30,
        );
      case ContentLevel.educator:
        return const QuizConfig(
          questionCount: 10,
          allowTrueFalse: true,
          allowStateChoice: true,
        );
    }
  }
}

/// A finished quiz, persisted for the history list.
class QuizAttempt {
  final int grade;
  final String levelLabel;
  final int correct;
  final int total;
  final int createdAt; // epoch millis

  const QuizAttempt({
    required this.grade,
    required this.levelLabel,
    required this.correct,
    required this.total,
    required this.createdAt,
  });

  double get fraction => total == 0 ? 0 : correct / total;
  int get percent => (fraction * 100).round();

  Map<String, dynamic> toJson() => {
        'grade': grade,
        'levelLabel': levelLabel,
        'correct': correct,
        'total': total,
        'createdAt': createdAt,
      };

  factory QuizAttempt.fromJson(Map<String, dynamic> j) => QuizAttempt(
        grade: (j['grade'] as num).toInt(),
        levelLabel: j['levelLabel'] as String,
        correct: (j['correct'] as num).toInt(),
        total: (j['total'] as num).toInt(),
        createdAt: (j['createdAt'] as num).toInt(),
      );
}
