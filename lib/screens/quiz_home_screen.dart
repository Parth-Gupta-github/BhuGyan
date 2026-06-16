import 'package:flutter/material.dart' hide Badge;

import '../data/curriculum_repository.dart';
import '../models/chapter.dart';
import '../models/entitlements.dart';
import '../models/game.dart';
import '../models/quiz.dart';
import '../models/user_profile.dart';
import '../services/entitlement_service.dart';
import '../services/game_service.dart';
import '../services/profile_service.dart';
import '../services/quiz_generator.dart';
import 'aspirant/analytics_screen.dart';
import 'aspirant/flashcards_screen.dart';
import 'aspirant/mock_exam_screen.dart';
import 'aspirant/pyq_screen.dart';
import 'quiz_screen.dart';
import 'teacher/custom_quiz_builder_screen.dart';
import 'upgrade_screen.dart';

/// The gamified "Quiz Arena": a player card with level/XP/coins/streak, a
/// random Mixed Mock Test, a per-chapter quiz list with earned stars, and the
/// badge collection.
class QuizHomeScreen extends StatefulWidget {
  const QuizHomeScreen({super.key});

  @override
  State<QuizHomeScreen> createState() => _QuizHomeScreenState();
}

class _QuizHomeScreenState extends State<QuizHomeScreen> {
  int? _selectedGrade; // for aspirants/teachers who can switch classes

  List<ClassLevel> get _availableLevels =>
      CurriculumRepository.levels.where((l) => l.available).toList();

  ClassLevel _activeLevel(UserProfile profile) {
    if (!profile.seesAllGrades) {
      return CurriculumRepository.byGrade(profile.grade ?? 10);
    }
    final g = _selectedGrade ?? 10;
    final lvl = CurriculumRepository.byGrade(g);
    return lvl.available ? lvl : _availableLevels.first;
  }

  Future<void> _start(
    UserProfile profile, {
    required ClassLevel level,
    Chapter? chapter,
  }) async {
    final questions = QuizGenerator().generate(
      chapters: chapter != null ? [chapter] : level.chapters,
      config: QuizConfig.standard,
    );
    if (questions.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('No quiz questions available for this selection.')));
      return;
    }
    await Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => QuizScreen(
        questions: questions,
        grade: level.grade,
        chapterNumber: chapter?.number,
        title: chapter == null
            ? 'Mixed Mock Test'
            : 'Ch ${chapter.number} · ${chapter.title}',
        levelLabel: 'Standard',
        secondsPerQuestion: QuizConfig.standard.secondsPerQuestion,
      ),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Quiz Arena')),
      body: AnimatedBuilder(
        animation:
            Listenable.merge([ProfileService.instance, GameService.instance]),
        builder: (context, _) {
          final profile = ProfileService.instance.profile;
          if (profile == null) return const SizedBox.shrink();
          final level = _activeLevel(profile);
          final game = GameService.instance;

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _PlayerCard(game: game),
              const SizedBox(height: 16),
              if (profile.seesAllGrades) ...[
                _classSelector(level),
                const SizedBox(height: 16),
              ],
              _MixedCard(
                level: level,
                onPlay: () => _start(profile, level: level),
              ),
              const SizedBox(height: 20),
              Text('Exam & practice tools',
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              _ToolTile(
                icon: Icons.timer_outlined,
                title: 'Mock Exam',
                subtitle: 'Timed, negative marking · cross-class pool',
                feature: Feature.fullMockExam,
                builder: (_) => const MockExamScreen(),
              ),
              _ToolTile(
                icon: Icons.help_outline,
                title: 'PYQ-style Questions',
                subtitle: 'Map-based previous-year-style MCQs',
                feature: Feature.pyqQuestions,
                builder: (_) => const PyqScreen(),
              ),
              _ToolTile(
                icon: Icons.insights_outlined,
                title: 'Performance Analytics',
                subtitle: 'Accuracy, topic mastery & trends',
                feature: Feature.analytics,
                builder: (_) => const AnalyticsScreen(),
              ),
              _ToolTile(
                icon: Icons.style_outlined,
                title: 'Flashcards',
                subtitle: 'Spaced-repetition revision deck',
                feature: Feature.flashcards,
                builder: (_) => const FlashcardsScreen(),
              ),
              _ToolTile(
                icon: Icons.tune,
                title: 'Custom Quiz',
                subtitle: 'Pick your own chapters',
                feature: Feature.customQuizBuilder,
                builder: (_) => const CustomQuizBuilderScreen(),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Text('Chapter quizzes',
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium
                          ?.copyWith(fontWeight: FontWeight.bold)),
                  const Spacer(),
                  Text('Class ${level.grade}',
                      style: const TextStyle(
                          color: Colors.black54, fontSize: 12.5)),
                ],
              ),
              const SizedBox(height: 8),
              for (final ch in level.chapters)
                _ChapterTile(
                  chapter: ch,
                  progress: game.chapterProgress(level.grade, ch.number),
                  onPlay: () => _start(profile, level: level, chapter: ch),
                ),
              const SizedBox(height: 24),
              Text('Badges',
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              _BadgeWrap(unlocked: game.unlockedBadges),
              const SizedBox(height: 16),
            ],
          );
        },
      ),
    );
  }

  Widget _classSelector(ClassLevel active) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Quiz on',
            style: Theme.of(context)
                .textTheme
                .titleSmall
                ?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final l in _availableLevels)
              ChoiceChip(
                label: Text('Class ${l.grade}'),
                selected: l.grade == active.grade,
                onSelected: (_) => setState(() => _selectedGrade = l.grade),
              ),
          ],
        ),
      ],
    );
  }
}

class _PlayerCard extends StatelessWidget {
  final GameService game;
  const _PlayerCard({required this.game});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [scheme.primary, scheme.primary.withOpacity(0.75)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 52,
                height: 52,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                    color: Colors.white24, shape: BoxShape.circle),
                child: Text('${game.level}',
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold)),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Level',
                        style: TextStyle(color: Colors.white70, fontSize: 12)),
                    Text('Level ${game.level}',
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: LinearProgressIndicator(
                        value: game.levelProgress,
                        minHeight: 8,
                        backgroundColor: Colors.white24,
                        valueColor:
                            const AlwaysStoppedAnimation(Color(0xFFE6A700)),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text('${game.xpToNext} XP to next level',
                        style: const TextStyle(
                            color: Colors.white70, fontSize: 11)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              _stat(Icons.bolt, '${game.xp}', 'XP'),
              _stat(Icons.monetization_on, '${game.coins}', 'Coins'),
              _stat(Icons.local_fire_department, '${game.dayStreak}',
                  'Day streak'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _stat(IconData icon, String value, String label) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, color: Colors.white, size: 20),
          const SizedBox(height: 3),
          Text(value,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold)),
          Text(label,
              style: const TextStyle(color: Colors.white70, fontSize: 10.5)),
        ],
      ),
    );
  }
}

/// A practice/exam tool row. Gated by [feature]: if the plan lacks it, tapping
/// routes to the Upgrade screen with a small lock badge instead of opening it.
class _ToolTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Feature feature;
  final WidgetBuilder builder;

  const _ToolTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.feature,
    required this.builder,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final unlocked = EntitlementService.instance.can(feature);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: scheme.primaryContainer,
          child: Icon(icon, color: scheme.primary, size: 20),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(subtitle, style: const TextStyle(fontSize: 12)),
        trailing: Icon(unlocked ? Icons.chevron_right : Icons.lock_outline,
            color: unlocked ? null : Colors.black38),
        onTap: () {
          if (unlocked) {
            Navigator.of(context).push(MaterialPageRoute(builder: builder));
          } else {
            UpgradeScreen.open(context, feature);
          }
        },
      ),
    );
  }
}

class _MixedCard extends StatelessWidget {
  final ClassLevel level;
  final VoidCallback onPlay;
  const _MixedCard({required this.level, required this.onPlay});

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      color: const Color(0xFF6A1B9A),
      child: InkWell(
        onTap: onPlay,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              const Icon(Icons.shuffle, color: Colors.white, size: 30),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Mixed Mock Test',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.bold)),
                    const SizedBox(height: 3),
                    Text(
                      'Random questions from all ${level.chapters.length} chapters of Class ${level.grade}.',
                      style: const TextStyle(
                          color: Colors.white70, height: 1.3, fontSize: 12.5),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.play_arrow, color: Color(0xFF6A1B9A)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ChapterTile extends StatelessWidget {
  final Chapter chapter;
  final ChapterProgress progress;
  final VoidCallback onPlay;
  const _ChapterTile({
    required this.chapter,
    required this.progress,
    required this.onPlay,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onPlay,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
          child: Row(
            children: [
              CircleAvatar(
                radius: 16,
                backgroundColor: scheme.primaryContainer,
                child: Text('${chapter.number}',
                    style: TextStyle(
                        color: scheme.primary, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(chapter.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                            fontWeight: FontWeight.w600, fontSize: 14)),
                    const SizedBox(height: 3),
                    Row(
                      children: [
                        for (int i = 0; i < 3; i++)
                          Icon(
                            i < progress.stars ? Icons.star : Icons.star_border,
                            size: 16,
                            color: i < progress.stars
                                ? const Color(0xFFE6A700)
                                : Colors.black26,
                          ),
                        const SizedBox(width: 8),
                        Text(
                          progress.attempts == 0
                              ? 'Not attempted'
                              : 'Best ${progress.bestPercent}%',
                          style: const TextStyle(
                              fontSize: 11.5, color: Colors.black54),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Icon(Icons.play_circle_fill, color: scheme.primary, size: 30),
            ],
          ),
        ),
      ),
    );
  }
}

class _BadgeWrap extends StatelessWidget {
  final Set<String> unlocked;
  const _BadgeWrap({required this.unlocked});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        for (final b in GameBadges.all)
          _BadgeChip(badge: b, unlocked: unlocked.contains(b.id)),
      ],
    );
  }
}

class _BadgeChip extends StatelessWidget {
  final Badge badge;
  final bool unlocked;
  const _BadgeChip({required this.badge, required this.unlocked});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: Row(
            children: [
              Icon(badge.icon, color: unlocked ? badge.color : Colors.black38),
              const SizedBox(width: 10),
              Expanded(child: Text(badge.title)),
            ],
          ),
          content: Text(unlocked
              ? badge.description
              : 'Locked — ${badge.description.toLowerCase()}.'),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Close')),
          ],
        ),
      ),
      child: Container(
        width: 64,
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: unlocked ? badge.color.withOpacity(0.12) : const Color(0xFFEEF1F5),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
              color: unlocked ? badge.color : const Color(0xFFD4DAE3)),
        ),
        child: Column(
          children: [
            Icon(badge.icon,
                color: unlocked ? badge.color : Colors.black26, size: 26),
            const SizedBox(height: 4),
            Text(
              unlocked ? badge.title : 'Locked',
              textAlign: TextAlign.center,
              maxLines: 2,
              style: TextStyle(
                  fontSize: 9.5,
                  height: 1.1,
                  fontWeight: FontWeight.w600,
                  color: unlocked ? badge.color : Colors.black38),
            ),
          ],
        ),
      ),
    );
  }
}
