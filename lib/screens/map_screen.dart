import 'package:flutter/material.dart';

import '../data/curriculum_repository.dart';
import '../models/chapter.dart';
import '../models/library_item.dart';
import '../services/geojson_loader.dart';
import '../services/library_service.dart';
import '../widgets/detail_panel.dart';
import '../widgets/india_map.dart';
import '../widgets/layer_selector.dart';
import '../widgets/legend_panel.dart';
import '../widgets/points_panel.dart';

class MapScreen extends StatefulWidget {
  final ClassLevel level;
  final int initialChapter;
  const MapScreen({super.key, required this.level, this.initialChapter = 0});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final GeoJsonLoader _loader = GeoJsonLoader();
  final TransformationController _viewController = TransformationController();
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  bool _loading = true;
  String? _error;

  late int _chapterIndex = widget.initialChapter
      .clamp(0, widget.level.chapters.length - 1);
  int _layerIndex = 0;
  String? _selectedState;
  MapMarker? _selectedMarker;

  Chapter get _chapter => widget.level.chapters[_chapterIndex];
  ThematicLayer get _layer => _chapter.layers[_layerIndex];

  @override
  void initState() {
    super.initState();
    _loader.load().then((_) {
      setState(() => _loading = false);
    }).catchError((e) {
      setState(() {
        _loading = false;
        _error = '$e';
      });
    });
  }

  @override
  void dispose() {
    _viewController.dispose();
    super.dispose();
  }

  void _selectChapter(int i) {
    setState(() {
      _chapterIndex = i;
      _layerIndex = 0;
      _selectedState = null;
      _selectedMarker = null;
    });
    Navigator.of(context).pop(); // close drawer
  }

  void _selectLayer(int i) {
    setState(() {
      _layerIndex = i;
      _selectedMarker = null;
      // a state selection is meaningless on a marker layer
      if (_layer.type == LayerType.markers) _selectedState = null;
    });
  }

  void _onStateTap(String name) {
    setState(() {
      _selectedState = name;
      _selectedMarker = null;
    });
  }

  void _resetView() {
    _viewController.value = Matrix4.identity();
  }

  // --- Bookmarks --------------------------------------------------------

  Bookmark _bookmarkFor({String? focus}) => Bookmark(
        grade: widget.level.grade,
        chapterNumber: _chapter.number,
        chapterTitle: _chapter.title,
        layerId: _layer.id,
        layerTitle: _layer.title,
        focus: focus,
        createdAt: DateTime.now().millisecondsSinceEpoch,
      );

  Future<void> _toggleBookmark({String? focus}) async {
    final on = await LibraryService.instance.toggleBookmark(_bookmarkFor(focus: focus));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(on ? 'Bookmarked' : 'Bookmark removed'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  // --- Notes ------------------------------------------------------------

  Future<void> _addNote() async {
    final controller = TextEditingController();
    final text = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Note · ${_layer.title}'),
        content: TextField(
          controller: controller,
          autofocus: true,
          maxLines: 4,
          decoration: const InputDecoration(
            hintText: 'Write something to remember…',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, controller.text.trim()),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    if (text == null || text.isEmpty) return;
    await LibraryService.instance.addNote(Note(
      id: 'n${DateTime.now().microsecondsSinceEpoch}',
      grade: widget.level.grade,
      chapterNumber: _chapter.number,
      chapterTitle: _chapter.title,
      layerTitle: _layer.title,
      text: text,
      createdAt: DateTime.now().millisecondsSinceEpoch,
    ));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
          content: Text('Note saved to Library'),
          duration: Duration(seconds: 1)),
    );
  }

  void _openPoints() {
    showModalBottomSheet(
      context: context,
      showDragHandle: false,
      isScrollControlled: true,
      builder: (_) => PointsPanel(layer: _layer),
    );
  }

  void _showChapterInfo() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Chapter ${_chapter.number}: ${_chapter.title}'),
        content: Text(_chapter.summary),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Got it'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hasSelection = _selectedState != null || _selectedMarker != null;
    final focus = _selectedMarker?.label ?? _selectedState;

    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(
        // Explicit back button so it isn't replaced by the drawer's hamburger.
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          tooltip: 'Back',
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Ch ${_chapter.number} · ${_chapter.title}',
                style: const TextStyle(fontSize: 16)),
            Text('Class ${widget.level.grade} · ${widget.level.subjectTitle}',
                style:
                    const TextStyle(fontSize: 11, fontWeight: FontWeight.w400)),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Chapters',
            onPressed: () => _scaffoldKey.currentState?.openDrawer(),
            icon: const Icon(Icons.menu_book_outlined),
          ),
          // Bookmark the whole layer; reflects current saved state live.
          AnimatedBuilder(
            animation: LibraryService.instance,
            builder: (context, _) {
              final saved =
                  LibraryService.instance.isBookmarked(_bookmarkFor().key);
              return IconButton(
                tooltip: saved ? 'Remove bookmark' : 'Bookmark this layer',
                onPressed: () => _toggleBookmark(),
                icon: Icon(saved ? Icons.bookmark : Icons.bookmark_border),
              );
            },
          ),
          IconButton(
            tooltip: 'Add a note',
            onPressed: _addNote,
            icon: const Icon(Icons.edit_note),
          ),
          IconButton(
            tooltip: 'Points to remember',
            onPressed: _openPoints,
            icon: const Icon(Icons.lightbulb_outline),
          ),
          IconButton(
            tooltip: 'About this chapter',
            onPressed: _showChapterInfo,
            icon: const Icon(Icons.info_outline),
          ),
        ],
      ),
      drawer: _ChapterDrawer(
        level: widget.level,
        activeIndex: _chapterIndex,
        onSelect: _selectChapter,
      ),
      floatingActionButton: FloatingActionButton.small(
        heroTag: 'reset',
        onPressed: _resetView,
        tooltip: 'Reset zoom',
        child: const Icon(Icons.zoom_out_map),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? Center(
                  child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text('Could not load map data.\n$_error',
                      textAlign: TextAlign.center),
                ))
              : Column(
                  children: [
                    const SizedBox(height: 8),
                    LayerSelector(
                      layers: _chapter.layers,
                      activeIndex: _layerIndex,
                      onSelect: _selectLayer,
                    ),
                    const SizedBox(height: 4),
                    _LayerCaption(layer: _layer),
                    Expanded(
                      child: Stack(
                        children: [
                          Positioned.fill(
                            child: IndiaMap(
                              features: _loader.features,
                              bounds: _loader.bounds,
                              layer: _layer,
                              selectedState: _selectedState,
                              controller: _viewController,
                              onStateTap: _onStateTap,
                              onMarkerTap: (m) =>
                                  setState(() => _selectedMarker = m),
                            ),
                          ),
                          if (!hasSelection)
                            Positioned(
                              left: 12,
                              bottom: 12,
                              child: LegendPanel(layer: _layer),
                            ),
                          AnimatedPositioned(
                            duration: const Duration(milliseconds: 220),
                            curve: Curves.easeOut,
                            left: 0,
                            right: 0,
                            bottom: hasSelection ? 0 : -360,
                            child: hasSelection
                                ? AnimatedBuilder(
                                    animation: LibraryService.instance,
                                    builder: (context, _) {
                                      final saved = LibraryService.instance
                                          .isBookmarked(
                                              _bookmarkFor(focus: focus).key);
                                      return DetailPanel(
                                        chapter: _chapter,
                                        activeLayer: _layer,
                                        selectedState: _selectedState,
                                        selectedMarker: _selectedMarker,
                                        bookmarked: saved,
                                        onToggleBookmark: () =>
                                            _toggleBookmark(focus: focus),
                                        onClose: () => setState(() {
                                          _selectedState = null;
                                          _selectedMarker = null;
                                        }),
                                      );
                                    },
                                  )
                                : const SizedBox.shrink(),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
    );
  }
}

class _LayerCaption extends StatelessWidget {
  final ThematicLayer layer;
  const _LayerCaption({required this.layer});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 2, 16, 6),
      child: Row(
        children: [
          Expanded(
            child: Text(
              layer.description,
              style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(color: Colors.black54),
            ),
          ),
        ],
      ),
    );
  }
}

class _ChapterDrawer extends StatelessWidget {
  final ClassLevel level;
  final int activeIndex;
  final ValueChanged<int> onSelect;

  const _ChapterDrawer({
    required this.level,
    required this.activeIndex,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Drawer(
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Class ${level.grade}',
                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall
                          ?.copyWith(fontWeight: FontWeight.bold)),
                  Text(level.subjectTitle,
                      style: TextStyle(color: scheme.primary)),
                ],
              ),
            ),
            const Divider(),
            Expanded(
              child: ListView.builder(
                itemCount: level.chapters.length,
                itemBuilder: (context, i) {
                  final c = level.chapters[i];
                  final active = i == activeIndex;
                  return ListTile(
                    selected: active,
                    selectedTileColor: scheme.primaryContainer.withOpacity(0.4),
                    leading: CircleAvatar(
                      radius: 14,
                      backgroundColor:
                          active ? scheme.primary : scheme.surfaceVariant,
                      child: Text('${c.number}',
                          style: TextStyle(
                              fontSize: 12,
                              color: active
                                  ? scheme.onPrimary
                                  : scheme.onSurfaceVariant)),
                    ),
                    title: Text(c.title,
                        style: const TextStyle(
                            fontSize: 14, fontWeight: FontWeight.w600)),
                    subtitle: Text('${c.layers.length} map layers',
                        style: const TextStyle(fontSize: 11.5)),
                    onTap: () => onSelect(i),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
