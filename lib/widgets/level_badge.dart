import 'package:flutter/material.dart';

import '../models/user_profile.dart';

/// A small pill showing the active content level (Foundation / Core / …).
class LevelBadge extends StatelessWidget {
  final ContentLevel level;

  /// When true, styled for a light surface; when false, for a coloured header.
  final bool onLight;

  const LevelBadge({super.key, required this.level, this.onLight = true});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final fg = onLight ? scheme.primary : Colors.white;
    final bg =
        onLight ? scheme.primaryContainer.withOpacity(0.5) : Colors.white24;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.tune, size: 13, color: fg),
          const SizedBox(width: 5),
          Text(level.label,
              style: TextStyle(
                  fontSize: 11.5, fontWeight: FontWeight.w700, color: fg)),
        ],
      ),
    );
  }
}
