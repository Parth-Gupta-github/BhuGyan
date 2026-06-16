import 'dart:ui';

/// A single closed ring of a polygon, stored as raw geographic coordinates
/// where [Offset.dx] is longitude and [Offset.dy] is latitude.
typedef GeoRing = List<Offset>;

/// One polygon (an outer ring + optional holes). Holes are ignored for
/// painting/hit-testing at this fidelity but kept for completeness.
class GeoPolygon {
  final List<GeoRing> rings;
  const GeoPolygon(this.rings);

  GeoRing get outer => rings.first;
}

/// A state / union territory boundary made of one or more polygons
/// (islands, exclaves, etc.).
class GeoFeature {
  final String name;
  final List<GeoPolygon> polygons;

  const GeoFeature({required this.name, required this.polygons});
}

/// The geographic bounding box of a feature collection.
class GeoBounds {
  final double minLon, minLat, maxLon, maxLat;
  const GeoBounds(this.minLon, this.minLat, this.maxLon, this.maxLat);

  double get midLat => (minLat + maxLat) / 2;
}
