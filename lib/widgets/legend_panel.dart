import 'package:flutter/material.dart';

import '../models/chapter.dart';

/// A compact floating legend for the active layer.
class LegendPanel extends StatelessWidget {
  final ThematicLayer layer;
  const LegendPanel({super.key, required this.layer});

  @override
  Widget build(BuildContext context) {
    final items = <Widget>[];

    if (layer.type == LayerType.choropleth) {
      for (final item in layer.legend) {
        items.add(_row(item.color, item.label));
      }
    } else if (layer.type == LayerType.highlight) {
      items.add(_row(layer.highlightColor,
          layer.highlightLabel.isEmpty ? 'Highlighted' : layer.highlightLabel));
      items.add(_row(const Color(0xFFE8EDF2), 'Other states'));
    } else {
      items.add(_row(const Color(0xFFD32F2F), 'Location', circle: true));
    }

    return Container(
      constraints: const BoxConstraints(maxWidth: 230),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.94),
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(color: Color(0x22000000), blurRadius: 8, offset: Offset(0, 2)),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Legend',
              style: Theme.of(context)
                  .textTheme
                  .labelLarge
                  ?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          ...items,
        ],
      ),
    );
  }

  Widget _row(Color c, String label, {bool circle = false}) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 2.5),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 14,
              height: 14,
              margin: const EdgeInsets.only(top: 1),
              decoration: BoxDecoration(
                color: c,
                shape: circle ? BoxShape.circle : BoxShape.rectangle,
                borderRadius: circle ? null : BorderRadius.circular(3),
                border: Border.all(color: const Color(0x33000000)),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(label, style: const TextStyle(fontSize: 11.5)),
            ),
          ],
        ),
      );
}
