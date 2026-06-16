import 'package:flutter/material.dart';

import '../models/chapter.dart';

/// Slide-up detail card describing the selected state (or marker) in the
/// context of the current chapter.
class DetailPanel extends StatelessWidget {
  final Chapter chapter;
  final ThematicLayer activeLayer;
  final String? selectedState;
  final MapMarker? selectedMarker;
  final VoidCallback onClose;

  /// Whether this exact selection is bookmarked, and the toggle callback.
  final bool bookmarked;
  final VoidCallback? onToggleBookmark;

  const DetailPanel({
    super.key,
    required this.chapter,
    required this.activeLayer,
    required this.selectedState,
    required this.selectedMarker,
    required this.onClose,
    this.bookmarked = false,
    this.onToggleBookmark,
  });

  String _statusUnder(ThematicLayer l, String state) {
    switch (l.type) {
      case LayerType.choropleth:
        return l.categoryFor(state) ?? '—';
      case LayerType.highlight:
        return l.isHighlighted(state)
            ? (l.highlightLabel.isEmpty ? 'Yes' : l.highlightLabel)
            : '—';
      case LayerType.markers:
        final n = l.markers.length;
        return '$n location${n == 1 ? '' : 's'} mapped';
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    final header = selectedMarker?.label ?? selectedState ?? '';
    final isMarker = selectedMarker != null;

    return Material(
      elevation: 8,
      color: Colors.white,
      borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxHeight: 320),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 10, 12, 16),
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
              const SizedBox(height: 10),
              Row(
                children: [
                  Icon(isMarker ? Icons.place : Icons.map_outlined,
                      color: scheme.primary),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(header,
                        style: theme.textTheme.titleLarge
                            ?.copyWith(fontWeight: FontWeight.bold)),
                  ),
                  if (onToggleBookmark != null)
                    IconButton(
                      onPressed: onToggleBookmark,
                      tooltip: bookmarked ? 'Remove bookmark' : 'Bookmark',
                      icon: Icon(
                          bookmarked ? Icons.bookmark : Icons.bookmark_border,
                          color: bookmarked ? scheme.primary : null),
                      visualDensity: VisualDensity.compact,
                    ),
                  IconButton(
                    onPressed: onClose,
                    icon: const Icon(Icons.close),
                    visualDensity: VisualDensity.compact,
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Expanded(
                child: SingleChildScrollView(
                  child: isMarker
                      ? _markerBody(theme)
                      : _stateBody(theme, scheme, selectedState!),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _markerBody(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(activeLayer.title,
            style: theme.textTheme.labelLarge
                ?.copyWith(color: theme.colorScheme.primary)),
        const SizedBox(height: 6),
        if (selectedMarker?.note != null)
          Text(selectedMarker!.note!, style: theme.textTheme.bodyMedium),
      ],
    );
  }

  Widget _stateBody(ThemeData theme, ColorScheme scheme, String state) {
    final fact = activeLayer.stateFacts[state];
    final activeStatus = _statusUnder(activeLayer, state);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Active layer status
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: scheme.primaryContainer.withOpacity(0.45),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(activeLayer.title,
                  style: theme.textTheme.labelLarge
                      ?.copyWith(color: scheme.primary)),
              const SizedBox(height: 4),
              Text(activeStatus,
                  style: theme.textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.w700)),
              if (fact != null) ...[
                const SizedBox(height: 6),
                Text(fact, style: theme.textTheme.bodyMedium),
              ],
            ],
          ),
        ),
        const SizedBox(height: 14),
        Text('In "${chapter.title}":',
            style: theme.textTheme.labelLarge
                ?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        ...chapter.layers.map((l) {
          final status = _statusUnder(l, state);
          final relevant = status != '—';
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 3),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  relevant ? Icons.check_circle : Icons.remove_circle_outline,
                  size: 16,
                  color: relevant ? const Color(0xFF2E7D32) : Colors.black26,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: RichText(
                    text: TextSpan(
                      style: theme.textTheme.bodyMedium
                          ?.copyWith(color: Colors.black87),
                      children: [
                        TextSpan(
                            text: '${l.title}: ',
                            style:
                                const TextStyle(fontWeight: FontWeight.w600)),
                        TextSpan(text: status),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}
