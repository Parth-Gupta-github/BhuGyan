import 'package:flutter/material.dart';

import '../models/chapter.dart';
import '../models/user_profile.dart';

/// Bottom-sheet content listing the "points to remember" for a layer, filtered
/// to the user's content level.
class PointsPanel extends StatelessWidget {
  final ThematicLayer layer;
  final ContentLevel level;

  const PointsPanel({super.key, required this.layer, required this.level});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final points = layer.pointsFor(level);

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 38,
              height: 4,
              decoration: BoxDecoration(
                color: const Color(0xFFD0D5DD),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Icon(Icons.lightbulb_outline, color: scheme.primary),
              const SizedBox(width: 8),
              Expanded(
                child: Text('Points to Remember',
                    style: Theme.of(context)
                        .textTheme
                        .titleLarge
                        ?.copyWith(fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          const SizedBox(height: 2),
          Text('${layer.title} · ${level.label} level',
              style: const TextStyle(color: Colors.black54, fontSize: 12.5)),
          const SizedBox(height: 14),
          if (points.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 12),
              child: Text(
                'No quick points for this layer yet. Tap a state or marker on '
                'the map to read its details.',
                style: TextStyle(color: Colors.black54),
              ),
            )
          else
            Flexible(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final p in points)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 5),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 2),
                              child: Icon(Icons.check_circle,
                                  size: 18, color: scheme.primary),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(p.text,
                                  style: const TextStyle(height: 1.35)),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
