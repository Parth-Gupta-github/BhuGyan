import 'dart:ui' show PointMode;

import 'package:flutter/material.dart';

import '../../data/curriculum_repository.dart';
import '../../models/chapter.dart';
import '../../models/geo_feature.dart';
import '../../services/geojson_loader.dart';
import '../../theme/app_theme.dart';
import '../../widgets/india_map.dart';

/// Full-screen classroom presentation: a large interactive India map with the
/// usual game chrome stripped away, big chapter/layer titles, simple
/// chapter/layer navigation and a freehand annotation toolbar so a teacher can
/// draw over the map while presenting.
class PresentationModeScreen extends StatefulWidget {
  /// Starting grade. Defaults to the first grade with authored content.
  final int? initialGrade;

  const PresentationModeScreen({super.key, this.initialGrade});

  @override
  State<PresentationModeScreen> createState() => _PresentationModeScreenState();
}

class _PresentationModeScreenState extends State<PresentationModeScreen> {
  final GeoJsonLoader _loader = GeoJsonLoader();
  bool _loading = true;

  late List<ClassLevel> _levels;
  late int _grade;
  int _chapterIndex = 0;
  int _layerIndex = 0;
  String? _selectedState;

  // --- annotation state ---
  bool _penOn = false;
  Color _penColor = const Color(0xFFFFD54F);
  final List<_Stroke> _strokes = [];
  _Stroke? _current;

  static const List<Color> _swatches = [
    Color(0xFFFFD54F), // amber
    Color(0xFFE53935), // red
    Color(0xFF43A047), // green
    Color(0xFF29B6F6), // blue
    Color(0xFFFFFFFF), // white
  ];

  @override
  void initState() {
    super.initState();
    _levels = CurriculumRepository.levels.where((l) => l.available).toList();
    final start = widget.initialGrade;
    _grade = (start != null && _levels.any((l) => l.grade == start))
        ? start
        : (_levels.isNotEmpty ? _levels.first.grade : 6);
    _init();
  }

  Future<void> _init() async {
    await _loader.load();
    if (!mounted) return;
    setState(() => _loading = false);
  }

  ClassLevel get _level => CurriculumRepository.byGrade(_grade);

  List<Chapter> get _chapters => _level.chapters;

  Chapter? get _chapter =>
      _chapters.isEmpty ? null : _chapters[_chapterIndex.clamp(0, _chapters.length - 1)];

  List<ThematicLayer> get _layers => _chapter?.layers ?? const [];

  ThematicLayer? get _layer =>
      _layers.isEmpty ? null : _layers[_layerIndex.clamp(0, _layers.length - 1)];

  void _setGrade(int? g) {
    if (g == null) return;
    setState(() {
      _grade = g;
      _chapterIndex = 0;
      _layerIndex = 0;
      _selectedState = null;
    });
  }

  void _setChapter(int? i) {
    if (i == null) return;
    setState(() {
      _chapterIndex = i;
      _layerIndex = 0;
      _selectedState = null;
    });
  }

  void _stepLayer(int delta) {
    if (_layers.isEmpty) return;
    setState(() {
      _layerIndex = (_layerIndex + delta) % _layers.length;
      if (_layerIndex < 0) _layerIndex += _layers.length;
      _selectedState = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: const Color(0xFF0B0E13),
      body: SafeArea(
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : Column(
                children: [
                  _topBar(scheme),
                  _titleBlock(),
                  Expanded(child: _mapArea(scheme)),
                ],
              ),
      ),
    );
  }

  // --- top bar -----------------------------------------------------------

  Widget _topBar(ColorScheme scheme) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      color: const Color(0xFF12161D),
      child: Row(
        children: [
          IconButton(
            tooltip: 'Exit',
            icon: const Icon(Icons.close, color: Colors.white),
            onPressed: () => Navigator.of(context).maybePop(),
          ),
          _darkDropdown<int>(
            value: _grade,
            items: [
              for (final l in _levels)
                DropdownMenuItem(value: l.grade, child: Text('Class ${l.grade}')),
            ],
            onChanged: _setGrade,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _darkDropdown<int>(
              expand: true,
              value: _chapterIndex.clamp(0, _chapters.isEmpty ? 0 : _chapters.length - 1),
              items: [
                for (var i = 0; i < _chapters.length; i++)
                  DropdownMenuItem(
                    value: i,
                    child: Text('Ch ${_chapters[i].number}. ${_chapters[i].title}',
                        overflow: TextOverflow.ellipsis),
                  ),
              ],
              onChanged: _setChapter,
            ),
          ),
          const SizedBox(width: 8),
          IconButton(
            tooltip: 'Previous layer',
            icon: const Icon(Icons.chevron_left, color: Colors.white),
            onPressed: _layers.isEmpty ? null : () => _stepLayer(-1),
          ),
          IconButton(
            tooltip: 'Next layer',
            icon: const Icon(Icons.chevron_right, color: Colors.white),
            onPressed: _layers.isEmpty ? null : () => _stepLayer(1),
          ),
        ],
      ),
    );
  }

  Widget _darkDropdown<T>({
    required T value,
    required List<DropdownMenuItem<T>> items,
    required ValueChanged<T?> onChanged,
    bool expand = false,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF1B212B),
        borderRadius: BorderRadius.circular(8),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<T>(
          value: value,
          isDense: true,
          isExpanded: expand,
          dropdownColor: const Color(0xFF1B212B),
          iconEnabledColor: Colors.white70,
          style: const TextStyle(color: Colors.white, fontSize: 14),
          items: items,
          onChanged: onChanged,
        ),
      ),
    );
  }

  // --- title block -------------------------------------------------------

  Widget _titleBlock() {
    final ch = _chapter;
    final ly = _layer;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 6),
      color: const Color(0xFF0B0E13),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            ly?.title ?? ch?.title ?? 'No content',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.bold,
              height: 1.1,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            ch == null ? '' : 'Class $_grade  ·  Ch ${ch.number}. ${ch.title}',
            style: const TextStyle(color: Colors.white60, fontSize: 15),
          ),
          if (ly != null && ly.description.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              ly.description,
              style: const TextStyle(color: Colors.white54, fontSize: 14),
            ),
          ],
        ],
      ),
    );
  }

  // --- map + annotation overlay -----------------------------------------

  Widget _mapArea(ColorScheme scheme) {
    final features = _loader.features;
    final GeoBounds bounds = _loader.bounds;
    return Stack(
      children: [
        Positioned.fill(
          child: IgnorePointer(
            ignoring: _penOn,
            child: features.isEmpty
                ? const Center(
                    child: Text('Map data unavailable',
                        style: TextStyle(color: Colors.white54)))
                : IndiaMap(
                    features: features,
                    bounds: bounds,
                    layer: _layer,
                    selectedState: _selectedState,
                    onStateTap: (s) => setState(
                        () => _selectedState = s == _selectedState ? null : s),
                  ),
          ),
        ),
        // Drawing capture + render overlay.
        if (_penOn)
          Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onPanStart: (d) {
                setState(() {
                  _current = _Stroke(_penColor, [d.localPosition]);
                  _strokes.add(_current!);
                });
              },
              onPanUpdate: (d) {
                setState(() => _current?.points.add(d.localPosition));
              },
              onPanEnd: (_) => _current = null,
              child: CustomPaint(painter: _AnnotationPainter(_strokes)),
            ),
          )
        else
          // Render existing strokes without intercepting touches.
          Positioned.fill(
            child: IgnorePointer(
              child: CustomPaint(painter: _AnnotationPainter(_strokes)),
            ),
          ),
        Positioned(
          right: 12,
          bottom: 12,
          child: _annotateToolbar(scheme),
        ),
        if (_selectedState != null)
          Positioned(
            left: 12,
            bottom: 12,
            child: _selectedStateChip(),
          ),
      ],
    );
  }

  Widget _selectedStateChip() {
    final fact = _layer?.stateFacts[_selectedState];
    return Container(
      constraints: const BoxConstraints(maxWidth: 320),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF12161D),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppTheme.seed),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(_selectedState!,
              style: const TextStyle(
                  color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
          if (fact != null && fact.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(fact,
                  style: const TextStyle(color: Colors.white70, fontSize: 13)),
            ),
        ],
      ),
    );
  }

  Widget _annotateToolbar(ColorScheme scheme) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFF12161D),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.white12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            tooltip: _penOn ? 'Pen on' : 'Pen off',
            icon: Icon(Icons.edit,
                color: _penOn ? AppTheme.seed : Colors.white54),
            onPressed: () => setState(() => _penOn = !_penOn),
          ),
          for (final c in _swatches)
            GestureDetector(
              onTap: () => setState(() {
                _penColor = c;
                _penOn = true;
              }),
              child: Container(
                width: 22,
                height: 22,
                margin: const EdgeInsets.symmetric(horizontal: 3),
                decoration: BoxDecoration(
                  color: c,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: _penColor == c ? Colors.white : Colors.white24,
                    width: _penColor == c ? 2.5 : 1,
                  ),
                ),
              ),
            ),
          IconButton(
            tooltip: 'Clear annotations',
            icon: const Icon(Icons.layers_clear, color: Colors.white54),
            onPressed: _strokes.isEmpty
                ? null
                : () => setState(() {
                      _strokes.clear();
                      _current = null;
                    }),
          ),
        ],
      ),
    );
  }
}

class _Stroke {
  final Color color;
  final List<Offset> points;
  _Stroke(this.color, this.points);
}

class _AnnotationPainter extends CustomPainter {
  final List<_Stroke> strokes;
  _AnnotationPainter(this.strokes);

  @override
  void paint(Canvas canvas, Size size) {
    for (final s in strokes) {
      if (s.points.isEmpty) continue;
      final paint = Paint()
        ..color = s.color
        ..strokeWidth = 4
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..style = PaintingStyle.stroke;
      if (s.points.length == 1) {
        canvas.drawPoints(PointMode.points, s.points, paint);
        continue;
      }
      final path = Path()..moveTo(s.points.first.dx, s.points.first.dy);
      for (var i = 1; i < s.points.length; i++) {
        path.lineTo(s.points[i].dx, s.points[i].dy);
      }
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _AnnotationPainter old) => true;
}
