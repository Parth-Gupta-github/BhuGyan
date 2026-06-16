import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/game.dart';

/// Holds and persists all gamification state (XP, coins, per-chapter stars,
/// badges, daily streak) and turns a finished quiz into a [QuizReward].
class GameService extends ChangeNotifier {
  GameService._();
  static final GameService instance = GameService._();

  static const _key = 'bhugyan.game.v1';

  int _xp = 0;
  int _coins = 0;
  int _dayStreak = 0;
  String _lastPlayed = ''; // yyyy-mm-dd
  int _quizzes = 0;
  int _bestCombo = 0;
  int _perfects = 0;
  bool _mixedPassed = false;
  final Map<String, ChapterProgress> _chapters = {};
  final Set<String> _badges = {};

  int get xp => _xp;
  int get coins => _coins;
  int get level => GameLevels.levelForXp(_xp);
  double get levelProgress => GameLevels.progress(_xp);
  int get xpToNext => GameLevels.xpToNext(_xp);
  int get dayStreak => _dayStreak;
  int get quizzesCompleted => _quizzes;
  Set<String> get unlockedBadges => Set.unmodifiable(_badges);

  ChapterProgress chapterProgress(int grade, int chapterNumber) =>
      _chapters['$grade|$chapterNumber'] ?? const ChapterProgress();

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw != null) {
      try {
        final j = jsonDecode(raw) as Map<String, dynamic>;
        _xp = (j['xp'] as num?)?.toInt() ?? 0;
        _coins = (j['coins'] as num?)?.toInt() ?? 0;
        _dayStreak = (j['dayStreak'] as num?)?.toInt() ?? 0;
        _lastPlayed = (j['lastPlayed'] ?? '') as String;
        _quizzes = (j['quizzes'] as num?)?.toInt() ?? 0;
        _bestCombo = (j['bestCombo'] as num?)?.toInt() ?? 0;
        _perfects = (j['perfects'] as num?)?.toInt() ?? 0;
        _mixedPassed = (j['mixedPassed'] ?? false) as bool;
        _badges
          ..clear()
          ..addAll((j['badges'] as List? ?? []).cast<String>());
        _chapters.clear();
        (j['chapters'] as Map?)?.forEach((k, v) {
          _chapters[k as String] =
              ChapterProgress.fromJson(v as Map<String, dynamic>);
        });
      } catch (_) {/* ignore corrupt store */}
    }
    notifyListeners();
  }

  /// Records a finished quiz, mutates state, persists, and returns the reward.
  QuizReward recordQuiz({
    required int grade,
    int? chapterNumber, // null => mixed test
    required int correct,
    required int total,
    required int maxCombo,
  }) {
    final levelBefore = level;
    final pct = total == 0 ? 0 : (correct / total * 100).round();
    final isPerfect = total > 0 && correct == total;
    final isMixed = chapterNumber == null;

    final starsThisQuiz = pct >= 90
        ? 3
        : pct >= 70
            ? 2
            : pct >= 40
                ? 1
                : 0;

    // XP: 10 per correct + combo bonus + perfect bonus.
    final comboBonus = maxCombo >= 3 ? maxCombo * 5 : 0;
    final perfectBonus = isPerfect ? 50 : 0;
    final xpGained = correct * 10 + comboBonus + perfectBonus;

    // Coins: 1 per correct + completion + perfect bonus.
    final coinsGained = correct + 5 + (isPerfect ? 10 : 0);

    _xp += xpGained;
    _coins += coinsGained;
    _quizzes += 1;
    _bestCombo = math.max(_bestCombo, maxCombo);
    if (isPerfect) _perfects += 1;
    if (isMixed && pct >= 70) _mixedPassed = true;

    if (!isMixed) {
      final k = '$grade|$chapterNumber';
      final prev = _chapters[k] ?? const ChapterProgress();
      _chapters[k] = ChapterProgress(
        bestPercent: math.max(prev.bestPercent, pct),
        stars: math.max(prev.stars, starsThisQuiz),
        attempts: prev.attempts + 1,
      );
    }

    _updateStreak();

    final newBadges = _evaluateBadges(
      total: total,
      correct: correct,
      maxCombo: maxCombo,
    );

    final levelAfter = level;
    _persist();
    notifyListeners();

    return QuizReward(
      xpGained: xpGained,
      coinsGained: coinsGained,
      starsThisQuiz: starsThisQuiz,
      levelBefore: levelBefore,
      levelAfter: levelAfter,
      totalXp: _xp,
      totalCoins: _coins,
      newBadges: newBadges,
    );
  }

  void _updateStreak() {
    final now = DateTime.now();
    final today = _fmt(now);
    if (_lastPlayed == today) return; // already counted today
    final yesterday = _fmt(now.subtract(const Duration(days: 1)));
    if (_lastPlayed == yesterday) {
      _dayStreak += 1;
    } else {
      _dayStreak = 1;
    }
    _lastPlayed = today;
  }

  String _fmt(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  List<Badge> _evaluateBadges({
    required int total,
    required int correct,
    required int maxCombo,
  }) {
    final unlocked = <Badge>[];
    void check(Badge b, bool cond) {
      if (cond && _badges.add(b.id)) unlocked.add(b);
    }

    check(GameBadges.rookie, _quizzes >= 1);
    check(GameBadges.perfect, _perfects >= 1);
    check(GameBadges.combo, _bestCombo >= 5);
    check(GameBadges.chapterStar, _chapters.values.any((c) => c.stars >= 3));
    check(GameBadges.mixed, _mixedPassed);
    check(GameBadges.streak3, _dayStreak >= 3);
    check(GameBadges.level5, level >= 5);
    check(GameBadges.sharpshooter, total >= 8 && correct == total);

    return unlocked;
  }

  Future<void> _persist() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _key,
      jsonEncode({
        'xp': _xp,
        'coins': _coins,
        'dayStreak': _dayStreak,
        'lastPlayed': _lastPlayed,
        'quizzes': _quizzes,
        'bestCombo': _bestCombo,
        'perfects': _perfects,
        'mixedPassed': _mixedPassed,
        'badges': _badges.toList(),
        'chapters': {
          for (final e in _chapters.entries) e.key: e.value.toJson()
        },
      }),
    );
  }
}
