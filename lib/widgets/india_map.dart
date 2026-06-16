import 'package:flutter/material.dart';

import '../models/chapter.dart';
import '../models/geo_feature.dart';
import '../services/map_projection.dart';
import 'india_map_painter.dart';

/// Renders the interactive India map. Supports pinch-to-zoom / pan via
/// [InteractiveViewer], and tapping a state (or a marker) to select it.
class IndiaMap extends StatelessWidget {
  final List<GeoFeature> features;
  final GeoBounds bounds;
  final ThematicLayer? layer;
  final String? selectedState;
  final ValueChanged<String> onStateTap;
  final ValueChanged<MapMarker>? onMarkerTap;
  final TransformationController? controller;

  const IndiaMap({
    super.key,
    required this.features,
    required this.bounds,
    required this.layer,
    required this.selectedState,
    required this.onStateTap,
    this.onMarkerTap,
    this.controller,
  });

  void _handleTap(Offset local, Size size) {
    final proj = MapProjection(bounds: bounds, size: size);

    // Markers take priority (small touch targets sit on top of states).
    if (layer?.type == LayerType.markers && onMarkerTap != null) {
      MapMarker? best;
      double bestD = 22; // px threshold
      for (final m in layer!.markers) {
        final p = proj.projectLatLon(m.lat, m.lon);
        final d = (p - local).distance;
        if (d < bestD) {
          bestD = d;
          best = m;
        }
      }
      if (best != null) {
        onMarkerTap!(best);
      }
      // On a markers layer, an empty tap shouldn't select a state underneath.
      return;
    }

    final hit = proj.hitTest(features, local);
    if (hit != null) onStateTap(hit);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = Size(constraints.maxWidth, constraints.maxHeight);
        return InteractiveViewer(
          transformationController: controller,
          minScale: 1.0,
          maxScale: 7.0,
          boundaryMargin: const EdgeInsets.all(40),
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTapUp: (d) => _handleTap(d.localPosition, size),
            child: CustomPaint(
              size: size,
              painter: IndiaMapPainter(
                features: features,
                bounds: bounds,
                layer: layer,
                selectedState: selectedState,
              ),
            ),
          ),
        );
      },
    );
  }
}
