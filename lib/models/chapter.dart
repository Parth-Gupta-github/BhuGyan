import 'dart:ui';

import 'user_profile.dart';

/// A single "point to remember" for a layer, tagged with the minimum content
/// level at which it becomes relevant. Foundation learners see only the
/// simplest points; aspirants and teachers see everything.
class KeyPoint {
  final String text;
  final ContentLevel minLevel;
  const KeyPoint(this.text, {this.minLevel = ContentLevel.foundation});
}

/// How a thematic layer colours the map.
enum LayerType {
  /// Each state is filled by a category colour (e.g. soil type, forest band).
  choropleth,

  /// States that match a condition are highlighted in a single colour
  /// (e.g. "major producers of coal").
  highlight,

  /// Point markers are drawn on top of the map (e.g. ports, steel plants).
  markers,
}

/// One entry in a map legend: a label and the colour it maps to.
class LegendItem {
  final String label;
  final Color color;
  const LegendItem(this.label, this.color);
}

/// A point of interest placed on the map by latitude/longitude.
class MapMarker {
  final String label;
  final double lat;
  final double lon;
  final String? note;
  const MapMarker(this.label, this.lat, this.lon, {this.note});
}

/// A single switchable thematic overlay belonging to a chapter.
///
/// The map recolours dynamically when the active [ThematicLayer] changes —
/// this is the core "dynamic + interactive" behaviour of the app.
class ThematicLayer {
  final String id;
  final String title;
  final String description;
  final LayerType type;

  /// For [LayerType.choropleth]: state name -> category label.
  final Map<String, String> stateCategories;

  /// For [LayerType.highlight]: the set of state names to highlight,
  /// plus the colour + label used for them.
  final Set<String> highlightStates;
  final Color highlightColor;
  final String highlightLabel;

  /// Legend entries (used by choropleth + highlight layers).
  final List<LegendItem> legend;

  /// For [LayerType.markers].
  final List<MapMarker> markers;

  /// Optional per-state fact shown in the detail sheet while this layer
  /// is active (state name -> short fact).
  final Map<String, String> stateFacts;

  /// "Points to remember" for this layer, level-tagged. Filter with
  /// [pointsFor] to show only what suits the active user.
  final List<KeyPoint> keyPoints;

  const ThematicLayer({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    this.stateCategories = const {},
    this.highlightStates = const {},
    this.highlightColor = const Color(0xFF2E7D32),
    this.highlightLabel = '',
    this.legend = const [],
    this.markers = const [],
    this.stateFacts = const {},
    this.keyPoints = const [],
  });

  /// Returns the category label for [state] under this layer, or null.
  String? categoryFor(String state) => stateCategories[state];

  bool isHighlighted(String state) => highlightStates.contains(state);

  /// The points appropriate for [level]: anything whose [KeyPoint.minLevel]
  /// is at or below the user's level. So a foundation learner sees only the
  /// simplest points, an aspirant sees those plus the advanced ones.
  List<KeyPoint> pointsFor(ContentLevel level) =>
      keyPoints.where((p) => p.minLevel.rank <= level.rank).toList();
}

/// A textbook chapter and the thematic layers it offers.
class Chapter {
  final int number;
  final String title;
  final String summary;
  final List<ThematicLayer> layers;

  const Chapter({
    required this.number,
    required this.title,
    required this.summary,
    required this.layers,
  });
}
