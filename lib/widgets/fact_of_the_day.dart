import 'package:flutter/material.dart';

import '../data/curriculum_repository.dart';
import '../models/chapter.dart';

/// A compact card showing one curriculum fact, chosen deterministically for
/// the current calendar day. Meant to sit at the top of the Explore tab.
class FactOfTheDay extends StatelessWidget {
  const FactOfTheDay({super.key});

  /// Gathers facts from a couple of classes: per-state facts + key points.
  static List<String> _gatherFacts() {
    final facts = <String>[];
    for (final grade in const [10, 9]) {
      final level = CurriculumRepository.byGrade(grade);
      for (final Chapter chapter in level.chapters) {
        for (final layer in chapter.layers) {
          for (final v in layer.stateFacts.values) {
            final t = v.trim();
            if (t.isNotEmpty) facts.add(t);
          }
          for (final kp in layer.keyPoints) {
            final t = kp.text.trim();
            if (t.isNotEmpty) facts.add(t);
          }
        }
      }
    }
    return facts;
  }

  static int _dayOfYear(DateTime d) =>
      d.difference(DateTime(d.year)).inDays;

  @override
  Widget build(BuildContext context) {
    final facts = _gatherFacts();
    if (facts.isEmpty) return const SizedBox.shrink();

    final index = _dayOfYear(DateTime.now()) % facts.length;
    final fact = facts[index];

    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Card(
      color: scheme.tertiaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.lightbulb, color: scheme.onTertiaryContainer),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Fact of the day',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: scheme.onTertiaryContainer,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.4,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    fact,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: scheme.onTertiaryContainer,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
