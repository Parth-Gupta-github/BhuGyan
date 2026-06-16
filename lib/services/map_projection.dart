import 'dart:math' as math;
import 'dart:ui';

import '../models/geo_feature.dart';

/// Projects geographic coordinates (lon/lat) into screen space, fitting the
/// supplied [GeoBounds] into a [Size] while preserving aspect ratio.
///
/// Uses a simple equirectangular projection with a cos(midLat) correction on
/// longitude so India doesn't look stretched east-west. Good enough for an
/// educational thematic map (we are not doing precise cartography).
class MapProjection {
  final GeoBounds bounds;
  final Size size;
  final double padding;

  late final double _lonScale; // cos(midLat)
  late final double _scale;
  late final double _offsetX;
  late final double _offsetY;

  MapProjection({
    required this.bounds,
    required this.size,
    this.padding = 12,
  }) {
    _lonScale = math.cos(bounds.midLat * math.pi / 180.0);
    final geoW = (bounds.maxLon - bounds.minLon) * _lonScale;
    final geoH = (bounds.maxLat - bounds.minLat);
    final availW = size.width - 2 * padding;
    final availH = size.height - 2 * padding;
    _scale = math.min(availW / geoW, availH / geoH);
    _offsetX = (size.width - geoW * _scale) / 2;
    _offsetY = (size.height - geoH * _scale) / 2;
  }

  /// Project a single geographic point (dx = lon, dy = lat) to screen space.
  Offset project(Offset geo) {
    final x = (geo.dx - bounds.minLon) * _lonScale * _scale + _offsetX;
    // latitude grows upward, screen y grows downward -> invert
    final y = (bounds.maxLat - geo.dy) * _scale + _offsetY;
    return Offset(x, y);
  }

  Offset projectLatLon(double lat, double lon) => project(Offset(lon, lat));

  /// Ray-casting point-in-polygon test in screen space against the projected
  /// outer ring of a polygon.
  bool _ringContains(GeoRing ring, Offset p) {
    bool inside = false;
    final n = ring.length;
    for (int i = 0, j = n - 1; i < n; j = i++) {
      final a = project(ring[i]);
      final b = project(ring[j]);
      final intersect = ((a.dy > p.dy) != (b.dy > p.dy)) &&
          (p.dx < (b.dx - a.dx) * (p.dy - a.dy) / (b.dy - a.dy) + a.dx);
      if (intersect) inside = !inside;
    }
    return inside;
  }

  /// Returns the name of the feature whose geometry contains screen point [p],
  /// or null if the tap missed all states.
  String? hitTest(List<GeoFeature> features, Offset p) {
    for (final f in features) {
      for (final poly in f.polygons) {
        if (_ringContains(poly.outer, p)) return f.name;
      }
    }
    return null;
  }
}
