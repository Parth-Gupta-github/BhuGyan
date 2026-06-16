import 'package:flutter/material.dart';

import '../data/curriculum_repository.dart';
import '../models/chapter.dart';
import '../services/game_service.dart';
import '../services/profile_service.dart';
import '../services/quiz_service.dart';

/// A read-only progress view a parent can open from the child's profile.
/// There is no separate login — it simply surfaces the locally stored
/// gamification + quiz data in a calm, glanceable layout.
class ParentProgressScreen extends StatelessWidget {
  const ParentProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final childName = ProfileService.instance.profile?.name.trim() ?? '';
    return Scaffold(
      appBar: AppBar(
          title: Text(childName.isEmpty ? "Child's Progress" : "$childName's Progress")),
      body: AnimatedBuilder(
        animation:
            Listenable.merge([GameService.instance, QuizService.instance]),
        builder: (context, _) => _buildBody(context),
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final game = GameService.instance;
    final quiz = QuizService.instance;

    final grade = ProfileService.instance.profile?.grade ?? 10;
    final classLevel = CurriculumRepository.byGrade(grade);
    final chapters = classLevel.chapters;

    final bestQuiz = quiz.best;
    final bestPct = bestQuiz?.percent ?? 0;

    final explored = chapters
        .where((c) => game.chapterProgress(grade, c.number).attempts > 0)
        .length;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _viewOnlyBanner(context),
        const SizedBox(height: 16),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.35,
          children: [
            _summaryCard(context, Icons.military_tech, 'Level',
                '${game.level}', scheme.primary),
            _summaryCard(context, Icons.local_fire_department, 'Day streak',
                '${game.dayStreak}', const Color(0xFFD84315)),
            _summaryCard(context, Icons.quiz, 'Best quiz',
                bestQuiz == null ? '—' : '$bestPct%', const Color(0xFF2E7D32)),
            _summaryCard(context, Icons.emoji_events, 'Badges earned',
                '${game.unlockedBadges.length}', const Color(0xFFE6A700)),
          ],
        ),
        const SizedBox(height: 24),
        Text(
          'Chapter progress · Class $grade',
          style: theme.textTheme.titleMedium
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
        Text(
          classLevel.subjectTitle,
          style: theme.textTheme.bodySmall
              ?.copyWith(color: scheme.onSurfaceVariant),
        ),
        const SizedBox(height: 12),
        if (chapters.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                'Content for this class is coming soon.',
                style: theme.textTheme.bodyMedium,
              ),
            ),
          )
        else
          ...chapters.map((c) => _chapterRow(context, grade, c)),
        const SizedBox(height: 20),
        Card(
          color: scheme.primaryContainer,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Icon(Icons.insights, color: scheme.onPrimaryContainer),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    chapters.isEmpty
                        ? 'No chapters available to explore yet.'
                        : 'Explored $explored of ${chapters.length} chapters. '
                            'Keep encouraging steady daily practice!',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: scheme.onPrimaryContainer,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _viewOnlyBanner(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: scheme.secondaryContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(Icons.visibility, size: 20, color: scheme.onSecondaryContainer),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'View only — this is a snapshot of your child\'s learning. '
              'Nothing here can be changed.',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: scheme.onSecondaryContainer,
                  ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _summaryCard(BuildContext context, IconData icon, String label,
      String value, Color accent) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: accent),
            const SizedBox(height: 8),
            Text(
              value,
              style: theme.textTheme.headlineSmall
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            Text(
              label,
              style: theme.textTheme.bodySmall
                  ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }

  Widget _chapterRow(BuildContext context, int grade, Chapter chapter) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final prog = GameService.instance.chapterProgress(grade, chapter.number);

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    '${chapter.number}. ${chapter.title}',
                    style: theme.textTheme.bodyMedium
                        ?.copyWith(fontWeight: FontWeight.w600),
                  ),
                ),
                const SizedBox(width: 8),
                _stars(prog.stars, scheme),
              ],
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: LinearProgressIndicator(
                value: (prog.bestPercent / 100).clamp(0.0, 1.0),
                minHeight: 8,
                backgroundColor: scheme.surfaceContainerHighest,
                color: scheme.primary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              prog.attempts == 0
                  ? 'Not attempted yet'
                  : 'Best ${prog.bestPercent}% · ${prog.attempts} '
                      'attempt${prog.attempts == 1 ? '' : 's'}',
              style: theme.textTheme.bodySmall
                  ?.copyWith(color: scheme.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }

  Widget _stars(int stars, ColorScheme scheme) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(3, (i) {
        final filled = i < stars;
        return Icon(
          filled ? Icons.star : Icons.star_border,
          size: 18,
          color: filled ? const Color(0xFFE6A700) : scheme.onSurfaceVariant,
        );
      }),
    );
  }
}
