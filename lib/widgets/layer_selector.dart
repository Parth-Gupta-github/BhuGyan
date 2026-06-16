import 'package:flutter/material.dart';

import '../models/chapter.dart';

/// Horizontally scrolling chips that switch the active thematic layer.
class LayerSelector extends StatelessWidget {
  final List<ThematicLayer> layers;
  final int activeIndex;
  final ValueChanged<int> onSelect;

  const LayerSelector({
    super.key,
    required this.layers,
    required this.activeIndex,
    required this.onSelect,
  });

  IconData _iconFor(LayerType t) {
    switch (t) {
      case LayerType.choropleth:
        return Icons.layers_outlined;
      case LayerType.highlight:
        return Icons.gradient_outlined;
      case LayerType.markers:
        return Icons.place_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SizedBox(
      height: 46,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: layers.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final selected = i == activeIndex;
          final l = layers[i];
          return ChoiceChip(
            selected: selected,
            onSelected: (_) => onSelect(i),
            avatar: Icon(_iconFor(l.type),
                size: 17,
                color: selected ? scheme.onPrimary : scheme.primary),
            label: Text(l.title),
            labelStyle: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: selected ? scheme.onPrimary : scheme.onSurface,
            ),
            selectedColor: scheme.primary,
            backgroundColor: Colors.white,
            shape: StadiumBorder(
              side: BorderSide(
                  color: selected ? scheme.primary : const Color(0xFFD4DAE3)),
            ),
          );
        },
      ),
    );
  }
}
