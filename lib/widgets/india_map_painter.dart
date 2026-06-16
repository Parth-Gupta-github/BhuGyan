import 'package:flutter/material.dart';

import '../models/chapter.dart';
import '../models/geo_feature.dart';
import '../services/map_projection.dart';
import '../theme/app_theme.dart';

class IndiaMapPainter extends CustomPainter {
  final List<GeoFeature> features;
  final GeoBounds bounds;
  final ThematicLayer? layer;
  final String? selectedState;

  IndiaMapPainter({
    required this.features,
    required this.bounds,
    required this.layer,
    required this.selectedState,
  });

  Color _fillFor(String state, Map<String, Color> legendColors) {
    final l = layer;
    if (l == null) return AppTheme.landFill;
    switch (l.type) {
      case LayerType.choropleth:
        final cat = l.categoryFor(state);
        return cat == null
            ? AppTheme.landFill
            : (legendColors[cat] ?? AppTheme.landFill);
      case LayerType.highlight:
        return l.isHighlighted(state)
            ? l.highlightColor
            : AppTheme.landFill;
      case LayerType.markers:
        return AppTheme.landFill;
    }
  }

  @override
  void paint(Canvas canvas, Size size) {
    final proj = MapProjection(bounds: bounds, size: size);

    // Legend label -> colour, for choropleth lookups.
    final legendColors = <String, Color>{
      for (final item in (layer?.legend ?? const <LegendItem>[]))
        item.label: item.color,
    };

    final stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8
      ..color = AppTheme.landStroke;

    // 1) States
    for (final f in features) {
      final path = Path();
      for (final poly in f.polygons) {
        final ring = poly.outer;
        if (ring.isEmpty) continue;
        path.moveTo(proj.project(ring.first).dx, proj.project(ring.first).dy);
        for (int i = 1; i < ring.length; i++) {
          final p = proj.project(ring[i]);
          path.lineTo(p.dx, p.dy);
        }
        path.close();
      }
      final isSel = f.name == selectedState;
      final fill = Paint()
        ..style = PaintingStyle.fill
        ..color = _fillFor(f.name, legendColors);
      canvas.drawPath(path, fill);
      canvas.drawPath(path, stroke);
      if (isSel) {
        final selPaint = Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.4
          ..color = AppTheme.selectedStroke;
        canvas.drawPath(path, selPaint);
      }
    }

    // 2) Markers (drawn on top)
    if (layer?.type == LayerType.markers) {
      for (final m in layer!.markers) {
        final p = proj.projectLatLon(m.lat, m.lon);
        _drawPin(canvas, p, m.label);
      }
    }
  }

  void _drawPin(Canvas canvas, Offset p, String label) {
    final ring = Paint()
      ..style = PaintingStyle.fill
      ..color = Colors.white;
    final dot = Paint()
      ..style = PaintingStyle.fill
      ..color = const Color(0xFFD32F2F);
    canvas.drawCircle(p, 6, ring);
    canvas.drawCircle(p, 4, dot);

    final tp = TextPainter(
      text: TextSpan(
        text: label,
        style: const TextStyle(
          fontSize: 9.5,
          fontWeight: FontWeight.w600,
          color: Color(0xFF1A1A1A),
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: 110);

    final lblPos = Offset(p.dx + 8, p.dy - tp.height / 2);
    // white halo behind label for legibility over filled states
    final bg = Paint()..color = Colors.white.withOpacity(0.82);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(lblPos.dx - 2, lblPos.dy - 1, tp.width + 4, tp.height + 2),
        const Radius.circular(3),
      ),
      bg,
    );
    tp.paint(canvas, lblPos);
  }

  @override
  bool shouldRepaint(covariant IndiaMapPainter old) =>
      old.layer?.id != layer?.id ||
      old.selectedState != selectedState ||
      old.features != features;
}
