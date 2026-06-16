import 'dart:async';

import 'package:flutter/material.dart';

import '../models/game.dart';
import '../models/quiz.dart';
import '../services/game_service.dart';
import '../services/quiz_service.dart';
import '../widgets/confetti.dart';

/// Plays a gamified quiz: one question at a time with immediate feedback, a
/// live combo streak, point bursts, an optional per-question timer, then an
/// animated rewards screen (stars, XP/coins, level-up, new badges, confetti).
class QuizScreen extends StatefulWidget {
  final List<QuizQuestion> questions;
  final int grade;
  final int? chapterNumber; // null => mixed mock test
  final String title;
  final String levelLabel;
  final int? secondsPerQuestion;

  const QuizScreen({
    super.key,
    required this.questions,
    required this.grade,
    required this.chapterNumber,
    required this.title,
    required this.levelLabel,
    this.secondsPerQuestion,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late final List<int?> _answers =
      List<int?>.filled(widget.questions.length, null);
  late final List<bool> _answered =
      List<bool>.filled(widget.questions.length, false);

  int _index = 0;
  int _combo = 0;
  int _maxCombo = 0;
  bool _finished = false;
  bool _saved = false;
  QuizReward? _reward;

  // Floating "+points" burst.
  String? _burst;
  bool _burstGood = true;

  Timer? _timer;
  int _remaining = 0;

  QuizQuestion get _q => widget.questions[_index];

  int get _correctCount {
    var n = 0;
    for (var i = 0; i < widget.questions.length; i++) {
      if (_answers[i] == widget.questions[i].answerIndex) n++;
    }
    return n;
  }

  @override
  void initState() {
    super.initState();
    _startTimerIfNeeded();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTimerIfNeeded() {
    _timer?.cancel();
    final secs = widget.secondsPerQuestion;
    if (secs == null || _answered[_index]) return;
    _remaining = secs;
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return;
      setState(() {
        _remaining--;
        if (_remaining <= 0) {
          t.cancel();
          _answered[_index] = true; // timed out
          _combo = 0;
        }
      });
    });
  }

  void _choose(int option) {
    if (_answered[_index]) return;
    _timer?.cancel();
    final correct = option == _q.answerIndex;
    setState(() {
      _answers[_index] = option;
      _answered[_index] = true;
      if (correct) {
        _combo++;
        if (_combo > _maxCombo) _maxCombo = _combo;
        final pts = 10 + (_combo >= 2 ? (_combo - 1) * 2 : 0);
        _burst = '+$pts${_combo >= 3 ? '  🔥x$_combo' : ''}';
        _burstGood = true;
      } else {
        _combo = 0;
        _burst = 'Oops!';
        _burstGood = false;
      }
    });
  }

  void _next() {
    if (_index < widget.questions.length - 1) {
      setState(() {
        _index++;
        _burst = null;
      });
      _startTimerIfNeeded();
    } else {
      _finish();
    }
  }

  void _finish() {
    _timer?.cancel();
    if (!_saved) {
      _saved = true;
      final correct = _correctCount;
      final total = widget.questions.length;
      _reward = GameService.instance.recordQuiz(
        grade: widget.grade,
        chapterNumber: widget.chapterNumber,
        correct: correct,
        total: total,
        maxCombo: _maxCombo,
      );
      QuizService.instance.record(QuizAttempt(
        grade: widget.grade,
        levelLabel: widget.levelLabel,
        correct: correct,
        total: total,
        createdAt: DateTime.now().millisecondsSinceEpoch,
      ));
    }
    setState(() => _finished = true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_finished
            ? 'Results'
            : 'Q ${_index + 1}/${widget.questions.length}'),
        actions: [
          if (!_finished && _combo >= 2)
            Center(
              child: Padding(
                padding: const EdgeInsets.only(right: 8),
                child: _ComboChip(combo: _combo),
              ),
            ),
          if (!_finished &&
              widget.secondsPerQuestion != null &&
              !_answered[_index])
            Center(
              child: Padding(
                padding: const EdgeInsets.only(right: 16),
                child: Text('$_remaining s',
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16)),
              ),
            ),
        ],
      ),
      body: _finished ? _ResultsView(state: this) : _question(context),
    );
  }

  // --- Question view ----------------------------------------------------

  Widget _question(BuildContext context) {
    final answered = _answered[_index];
    final chosen = _answers[_index];
    final correct = _q.answerIndex;

    return Column(
      children: [
        LinearProgressIndicator(
          value: (_index + (answered ? 1 : 0)) / widget.questions.length,
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(_q.topic,
                          style: TextStyle(
                              color: Theme.of(context).colorScheme.primary,
                              fontWeight: FontWeight.w700,
                              fontSize: 12.5)),
                    ),
                    if (_burst != null)
                      _PointsBurst(
                        key: ValueKey('${_index}_$_burst'),
                        text: _burst!,
                        good: _burstGood,
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(_q.prompt,
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.w600, height: 1.3)),
                const SizedBox(height: 20),
                for (var i = 0; i < _q.options.length; i++)
                  _optionTile(i, chosen, correct, answered),
                if (answered && chosen == null)
                  const Padding(
                    padding: EdgeInsets.only(top: 12),
                    child: Text('Time up — no answer recorded.',
                        style: TextStyle(
                            color: Color(0xFFC62828),
                            fontWeight: FontWeight.w600)),
                  ),
                if (answered && _q.explanation != null) ...[
                  const SizedBox(height: 16),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEFF4FB),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.info_outline, size: 18),
                        const SizedBox(width: 8),
                        Expanded(
                            child: Text(_q.explanation!,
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
                onPressed: answered ? _next : null,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Text(_index == widget.questions.length - 1
                      ? 'Finish'
                      : 'Next question'),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _optionTile(int i, int? chosen, int correct, bool answered) {
    Color? bg;
    Color border = const Color(0xFFD4DAE3);
    Widget? trailing;
    if (answered) {
      if (i == correct) {
        bg = const Color(0xFFE6F4EA);
        border = const Color(0xFF2E7D32);
        trailing = const Icon(Icons.check_circle, color: Color(0xFF2E7D32));
      } else if (i == chosen) {
        bg = const Color(0xFFFDECEA);
        border = const Color(0xFFC62828);
        trailing = const Icon(Icons.cancel, color: Color(0xFFC62828));
      }
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: answered ? null : () => _choose(i),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          decoration: BoxDecoration(
            color: bg ?? Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: border, width: answered ? 2 : 1),
          ),
          child: Row(
            children: [
              Expanded(
                  child: Text(_q.options[i],
                      style: const TextStyle(fontSize: 15))),
              if (trailing != null) trailing,
            ],
          ),
        ),
      ),
    );
  }

  void _restart() {
    setState(() {
      for (var i = 0; i < _answers.length; i++) {
        _answers[i] = null;
        _answered[i] = false;
      }
      _index = 0;
      _combo = 0;
      _maxCombo = 0;
      _finished = false;
      _saved = false;
      _reward = null;
      _burst = null;
    });
    _startTimerIfNeeded();
  }
}

// --- Combo chip ---------------------------------------------------------

class _ComboChip extends StatelessWidget {
  final int combo;
  const _ComboChip({required this.combo});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      key: ValueKey(combo),
      tween: Tween(begin: 1.4, end: 1.0),
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
      builder: (_, scale, child) => Transform.scale(scale: scale, child: child),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: const Color(0xFFD84315),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.local_fire_department,
                color: Colors.white, size: 15),
            const SizedBox(width: 3),
            Text('x$combo',
                style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 13)),
          ],
        ),
      ),
    );
  }
}

// --- Floating points burst ---------------------------------------------

class _PointsBurst extends StatelessWidget {
  final String text;
  final bool good;
  const _PointsBurst({super.key, required this.text, required this.good});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 700),
      builder: (_, t, __) => Opacity(
        opacity: (1 - t).clamp(0.0, 1.0),
        child: Transform.translate(
          offset: Offset(0, -12 * t),
          child: Text(text,
              style: TextStyle(
                  color: good ? const Color(0xFF2E7D32) : const Color(0xFFC62828),
                  fontWeight: FontWeight.bold,
                  fontSize: 16)),
        ),
      ),
    );
  }
}

// --- Results view -------------------------------------------------------

class _ResultsView extends StatelessWidget {
  final _QuizScreenState state;
  const _ResultsView({required this.state});

  @override
  Widget build(BuildContext context) {
    final total = state.widget.questions.length;
    final correct = state._correctCount;
    final pct = (correct / total * 100).round();
    final reward = state._reward!;
    final scheme = Theme.of(context).colorScheme;
    final celebrate = reward.starsThisQuiz >= 2;

    return Stack(
      children: [
        ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Card(
              color: scheme.primary,
              child: Padding(
                padding: const EdgeInsets.all(22),
                child: Column(
                  children: [
                    _StarsRow(stars: reward.starsThisQuiz),
                    const SizedBox(height: 12),
                    TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0, end: correct.toDouble()),
                      duration: const Duration(milliseconds: 900),
                      builder: (_, v, __) => Text('${v.round()} / $total',
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 36,
                              fontWeight: FontWeight.bold)),
                    ),
                    Text('$pct% · ${state.widget.levelLabel} level',
                        style: const TextStyle(color: Colors.white70)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                    child: _RewardStat(
                        icon: Icons.bolt,
                        label: 'XP earned',
                        value: reward.xpGained,
                        color: const Color(0xFF1565C0))),
                const SizedBox(width: 12),
                Expanded(
                    child: _RewardStat(
                        icon: Icons.monetization_on,
                        label: 'Coins',
                        value: reward.coinsGained,
                        color: const Color(0xFFE6A700))),
                const SizedBox(width: 12),
                Expanded(
                    child: _RewardStat(
                        icon: Icons.local_fire_department,
                        label: 'Best combo',
                        value: state._maxCombo,
                        color: const Color(0xFFD84315))),
              ],
            ),
            if (reward.leveledUp) ...[
              const SizedBox(height: 14),
              _Banner(
                icon: Icons.military_tech,
                color: const Color(0xFF2E7D32),
                text: 'Level up! You reached Level ${reward.levelAfter}',
              ),
            ],
            if (reward.newBadges.isNotEmpty) ...[
              const SizedBox(height: 14),
              Text('New badges',
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              for (final b in reward.newBadges)
                Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: b.color.withOpacity(0.15),
                      child: Icon(b.icon, color: b.color),
                    ),
                    title: Text(b.title,
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(b.description),
                  ),
                ),
            ],
            const SizedBox(height: 16),
            Text('Review',
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            for (var i = 0; i < total; i++) _reviewTile(context, i),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Padding(
                      padding: EdgeInsets.symmetric(vertical: 10),
                      child: Text('Done'),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    onPressed: state._restart,
                    child: const Padding(
                      padding: EdgeInsets.symmetric(vertical: 10),
                      child: Text('Play again'),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        if (celebrate) const Positioned.fill(child: Confetti()),
      ],
    );
  }

  Widget _reviewTile(BuildContext context, int i) {
    final q = state.widget.questions[i];
    final chosen = state._answers[i];
    final ok = chosen == q.answerIndex;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(ok ? Icons.check_circle : Icons.cancel,
              color: ok ? const Color(0xFF2E7D32) : const Color(0xFFC62828),
              size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(q.prompt,
                    style: const TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 2),
                Text(
                  ok
                      ? q.answer
                      : '${chosen == null ? 'No answer' : q.options[chosen]}  →  ${q.answer}',
                  style: TextStyle(
                      color: ok ? const Color(0xFF2E7D32) : Colors.black54,
                      fontSize: 13),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StarsRow extends StatelessWidget {
  final int stars;
  const _StarsRow({required this.stars});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (int i = 0; i < 3; i++)
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: 1),
            duration: Duration(milliseconds: 400 + i * 250),
            curve: Curves.elasticOut,
            builder: (_, t, __) => Transform.scale(
              scale: i < stars ? t : 1,
              child: Icon(
                i < stars ? Icons.star : Icons.star_border,
                color: i < stars ? const Color(0xFFFFD54F) : Colors.white38,
                size: 46,
              ),
            ),
          ),
      ],
    );
  }
}

class _RewardStat extends StatelessWidget {
  final IconData icon;
  final String label;
  final int value;
  final Color color;
  const _RewardStat(
      {required this.icon,
      required this.label,
      required this.value,
      required this.color});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 6),
        child: Column(
          children: [
            Icon(icon, color: color),
            const SizedBox(height: 6),
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: value.toDouble()),
              duration: const Duration(milliseconds: 900),
              builder: (_, v, __) => Text('${v.round()}',
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 2),
            Text(label,
                style: const TextStyle(fontSize: 11, color: Colors.black54)),
          ],
        ),
      ),
    );
  }
}

class _Banner extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String text;
  const _Banner(
      {required this.icon, required this.color, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color),
      ),
      child: Row(
        children: [
          Icon(icon, color: color),
          const SizedBox(width: 10),
          Expanded(
              child: Text(text,
                  style:
                      TextStyle(color: color, fontWeight: FontWeight.bold))),
        ],
      ),
    );
  }
}
