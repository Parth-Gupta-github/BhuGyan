import 'package:flutter/material.dart';

/// XP → level maths. Each level needs progressively more XP:
/// L1: 0, L2: 100, L3: 300, L4: 600, L5: 1000, … (threshold = 50·L·(L-1)).
class GameLevels {
  static int xpForLevel(int level) => 50 * level * (level - 1);

  static int levelForXp(int xp) {
    var l = 1;
    while (xpForLevel(l + 1) <= xp) {
      l++;
    }
    return l;
  }

  /// Fraction (0..1) of progress from the current level to the next.
  static double progress(int xp) {
    final l = levelForXp(xp);
    final cur = xpForLevel(l);
    final next = xpForLevel(l + 1);
    if (next == cur) return 0;
    return ((xp - cur) / (next - cur)).clamp(0.0, 1.0);
  }

  /// XP still needed to reach the next level.
  static int xpToNext(int xp) {
    final l = levelForXp(xp);
    return xpForLevel(l + 1) - xp;
  }
}

/// Per-chapter best result, used to award up to 3 stars.
class ChapterProgress {
  final int bestPercent;
  final int stars; // 0..3
  final int attempts;

  const ChapterProgress({
    this.bestPercent = 0,
    this.stars = 0,
    this.attempts = 0,
  });

  Map<String, dynamic> toJson() =>
      {'bestPercent': bestPercent, 'stars': stars, 'attempts': attempts};

  factory ChapterProgress.fromJson(Map<String, dynamic> j) => ChapterProgress(
        bestPercent: (j['bestPercent'] as num?)?.toInt() ?? 0,
        stars: (j['stars'] as num?)?.toInt() ?? 0,
        attempts: (j['attempts'] as num?)?.toInt() ?? 0,
      );
}

/// An unlockable achievement.
class Badge {
  final String id;
  final String title;
  final String description;
  final IconData icon;
  final Color color;

  const Badge(this.id, this.title, this.description, this.icon, this.color);
}

/// The full badge catalogue. Unlock rules live in GameService.
class GameBadges {
  static const rookie = Badge('rookie', 'First Steps',
      'Complete your first quiz', Icons.flag, Color(0xFF4E79A7));
  static const perfect = Badge('perfect', 'Flawless',
      'Score 100% on a quiz', Icons.workspace_premium, Color(0xFFE6A700));
  static const combo = Badge('combo', 'On Fire',
      'Hit a 5-answer streak', Icons.local_fire_department, Color(0xFFD84315));
  static const chapterStar = Badge('chapter_star', 'Chapter Master',
      'Earn 3 stars on a chapter', Icons.auto_awesome, Color(0xFF6A1B9A));
  static const mixed = Badge('mixed', 'Mock Champion',
      'Pass a mixed mock test (70%+)', Icons.emoji_events, Color(0xFF2E7D32));
  static const streak3 = Badge('streak3', 'Consistent',
      'Play 3 days in a row', Icons.calendar_month, Color(0xFF00897B));
  static const level5 = Badge('level5', 'Rising Star',
      'Reach level 5', Icons.military_tech, Color(0xFF1565C0));
  static const sharpshooter = Badge('sharpshooter', 'Sharpshooter',
      'No mistakes on an 8+ question quiz', Icons.gps_fixed,
      Color(0xFFC2185B));

  static const all = [
    rookie,
    perfect,
    combo,
    chapterStar,
    mixed,
    streak3,
    level5,
    sharpshooter,
  ];

  static Badge? byId(String id) {
    for (final b in all) {
      if (b.id == id) return b;
    }
    return null;
  }
}

/// What a finished quiz earned — shown on the animated results screen.
class QuizReward {
  final int xpGained;
  final int coinsGained;
  final int starsThisQuiz; // 0..3
  final int levelBefore;
  final int levelAfter;
  final int totalXp;
  final int totalCoins;
  final List<Badge> newBadges;

  const QuizReward({
    required this.xpGained,
    required this.coinsGained,
    required this.starsThisQuiz,
    required this.levelBefore,
    required this.levelAfter,
    required this.totalXp,
    required this.totalCoins,
    required this.newBadges,
  });

  bool get leveledUp => levelAfter > levelBefore;
}
