import 'dart:convert';
import 'dart:ui';

import 'package:flutter/services.dart' show rootBundle;

import '../models/geo_feature.dart';

/// Loads and parses the bundled India states GeoJSON.
class GeoJsonLoader {
  static const _assetPath = 'assets/data/india_states.geojson';

  // Shared across every loader instance: the bundled boundary never changes, so
  // it is parsed once and reused (avoids re-parsing on each map open).
  static List<GeoFeature>? _cache;
  static GeoBounds? _bounds;

  List<GeoFeature> get features => _cache ?? const [];
  GeoBounds get bounds => _bounds ?? const GeoBounds(68, 6, 98, 36);

  Future<List<GeoFeature>> load() async {
    if (_cache != null) return _cache!;
    final raw = await rootBundle.loadString(_assetPath);
    final json = jsonDecode(raw) as Map<String, dynamic>;
    final feats = <GeoFeature>[];

    double minLon = double.infinity, minLat = double.infinity;
    double maxLon = -double.infinity, maxLat = -double.infinity;

    void track(double lon, double lat) {
      if (lon < minLon) minLon = lon;
      if (lon > maxLon) maxLon = lon;
      if (lat < minLat) minLat = lat;
      if (lat > maxLat) maxLat = lat;
    }

    GeoRing parseRing(List<dynamic> ring) {
      final pts = <Offset>[];
      for (final c in ring) {
        final lon = (c[0] as num).toDouble();
        final lat = (c[1] as num).toDouble();
        track(lon, lat);
        pts.add(Offset(lon, lat));
      }
      return pts;
    }

    for (final f in (json['features'] as List)) {
      final name = (f['properties']?['name'] ?? 'Unknown').toString();
      final geom = f['geometry'] as Map<String, dynamic>;
      final type = geom['type'] as String;
      final coords = geom['coordinates'] as List;
      final polygons = <GeoPolygon>[];

      if (type == 'Polygon') {
        polygons.add(GeoPolygon(
            [for (final ring in coords) parseRing(ring as List)]));
      } else if (type == 'MultiPolygon') {
        for (final poly in coords) {
          polygons.add(GeoPolygon(
              [for (final ring in (poly as List)) parseRing(ring as List)]));
        }
      }
      if (polygons.isNotEmpty) {
        feats.add(GeoFeature(name: name, polygons: polygons));
      }
    }

    _bounds = GeoBounds(minLon, minLat, maxLon, maxLat);
    _cache = feats;
    return feats;
  }
}
