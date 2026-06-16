import 'package:flutter/material.dart';

import '../../models/chapter.dart';
import '../../models/geo_feature.dart';
import '../../services/geojson_loader.dart';
import '../../theme/app_theme.dart';
import '../../widgets/india_map.dart';

/// Content-authoring tool: build a [ThematicLayer] (choropleth / highlight /
/// markers placeholder) from a small form and see it rendered live on the
/// India map. "Saved" layers are kept in an in-memory list for the session.
class CustomLayerEditorScreen extends StatefulWidget {
  const CustomLayerEditorScreen({super.key});

  /// Demo in-memory store of saved layers (no persistence).
  static final List<ThematicLayer> savedLayers = [];

  @override
  State<CustomLayerEditorScreen> createState() =>
      _CustomLayerEditorScreenState();
}

class _Row {
  String? state;
  final TextEditingController value = TextEditingController();
}

class _CustomLayerEditorScreenState extends State<CustomLayerEditorScreen> {
  static const List<String> _states = [
    'Andhra Pradesh', 'Assam', 'Bihar', 'Chhattisgarh', 'Delhi', 'Goa',
    'Gujarat', 'Haryana', 'Himachal Pradesh', 'Jammu & Kashmir', 'Jharkhand',
    'Karnataka', 'Kerala', 'Madhya Pradesh', 'Maharashtra', 'Manipur',
    'Meghalaya', 'Mizoram', 'Nagaland', 'Odisha', 'Punjab', 'Rajasthan',
    'Sikkim', 'Tamil Nadu', 'Tripura', 'Uttar Pradesh', 'Uttarakhand',
    'West Bengal', 'Andaman & Nicobar', 'Chandigarh', 'Dadra & Nagar Haveli',
    'Daman & Diu', 'Lakshadweep', 'Puducherry',
  ];

  final GeoJsonLoader _loader = GeoJsonLoader();
  bool _loading = true;

  final TextEditingController _title =
      TextEditingController(text: 'My Custom Layer');
  LayerType _type = LayerType.choropleth;
  final List<_Row> _rows = [];

  @override
  void initState() {
    super.initState();
    _rows.add(_Row());
    _init();
  }

  Future<void> _init() async {
    await _loader.load();
    if (!mounted) return;
    setState(() => _loading = false);
  }

  @override
  void dispose() {
    _title.dispose();
    for (final r in _rows) {
      r.value.dispose();
    }
    super.dispose();
  }

  /// Build a live [ThematicLayer] from the current form state.
  ThematicLayer _buildLayer() {
    final title = _title.text.trim().isEmpty ? 'Untitled Layer' : _title.text.trim();
    switch (_type) {
      case LayerType.choropleth:
        // Each distinct value becomes a legend category with its own colour.
        final categories = <String>[];
        final stateCategories = <String, String>{};
        for (final r in _rows) {
          final s = r.state;
          final v = r.value.text.trim();
          if (s == null || v.isEmpty) continue;
          if (!categories.contains(v)) categories.add(v);
          stateCategories[s] = v;
        }
        final legend = <LegendItem>[
          for (var i = 0; i < categories.length; i++)
            LegendItem(
                categories[i],
                AppTheme.categorical[i % AppTheme.categorical.length]),
        ];
        return ThematicLayer(
          id: 'custom_choropleth',
          title: title,
          description: 'Custom choropleth layer',
          type: LayerType.choropleth,
          stateCategories: stateCategories,
          legend: legend,
        );
      case LayerType.highlight:
        final highlight = <String>{
          for (final r in _rows)
            if (r.state != null) r.state!,
        };
        return ThematicLayer(
          id: 'custom_highlight',
          title: title,
          description: 'Custom highlight layer',
          type: LayerType.highlight,
          highlightStates: highlight,
          highlightColor: AppTheme.seed,
          highlightLabel: title,
          legend: [LegendItem(title, AppTheme.seed)],
        );
      case LayerType.markers:
        return ThematicLayer(
          id: 'custom_markers',
          title: title,
          description: 'Custom markers layer',
          type: LayerType.markers,
        );
    }
  }

  void _save() {
    CustomLayerEditorScreen.savedLayers.add(_buildLayer());
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Layer saved (demo)')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final showRows =
        _type == LayerType.choropleth || _type == LayerType.highlight;
    final layer = _buildLayer();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Custom Layer Editor'),
        actions: [
          IconButton(
            tooltip: 'Save layer',
            icon: const Icon(Icons.save),
            onPressed: _save,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Live preview.
          Card(
            clipBehavior: Clip.antiAlias,
            child: SizedBox(
              height: 280,
              child: _loading
                  ? const Center(child: CircularProgressIndicator())
                  : _preview(layer),
            ),
          ),
          const SizedBox(height: 20),
          TextField(
            controller: _title,
            decoration: const InputDecoration(
              labelText: 'Layer title',
              border: OutlineInputBorder(),
            ),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 16),
          Text('Type',
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: [
              for (final t in LayerType.values)
                ChoiceChip(
                  label: Text(_typeLabel(t)),
                  selected: _type == t,
                  onSelected: (_) => setState(() => _type = t),
                ),
            ],
          ),
          const SizedBox(height: 20),
          if (showRows) ...[
            Row(
              children: [
                Text(
                  _type == LayerType.choropleth
                      ? 'State → value'
                      : 'Highlighted states',
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                const Spacer(),
                TextButton.icon(
                  onPressed: () => setState(() => _rows.add(_Row())),
                  icon: const Icon(Icons.add),
                  label: const Text('Add'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            for (var i = 0; i < _rows.length; i++) _rowEditor(i),
          ] else
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: scheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Text(
                'Markers preview shows the base map. Marker placement editing '
                'is not part of this demo tool.',
              ),
            ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              icon: const Icon(Icons.save),
              onPressed: _save,
              label: const Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Text('Save layer'),
              ),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _preview(ThematicLayer layer) {
    final features = _loader.features;
    final GeoBounds bounds = _loader.bounds;
    if (features.isEmpty) {
      return const Center(child: Text('Map data unavailable'));
    }
    return IndiaMap(
      features: features,
      bounds: bounds,
      layer: layer,
      selectedState: null,
      onStateTap: (_) {},
    );
  }

  Widget _rowEditor(int i) {
    final row = _rows[i];
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Expanded(
            flex: 5,
            child: DropdownButtonFormField<String>(
              value: row.state,
              isExpanded: true,
              decoration: const InputDecoration(
                labelText: 'State',
                border: OutlineInputBorder(),
                isDense: true,
              ),
              items: [
                for (final s in _states)
                  DropdownMenuItem(
                      value: s,
                      child: Text(s, overflow: TextOverflow.ellipsis)),
              ],
              onChanged: (v) => setState(() => row.state = v),
            ),
          ),
          if (_type == LayerType.choropleth) ...[
            const SizedBox(width: 8),
            Expanded(
              flex: 4,
              child: TextField(
                controller: row.value,
                decoration: const InputDecoration(
                  labelText: 'Value',
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
                onChanged: (_) => setState(() {}),
              ),
            ),
          ],
          IconButton(
            tooltip: 'Remove row',
            icon: const Icon(Icons.close),
            onPressed: _rows.length <= 1
                ? null
                : () => setState(() {
                      _rows.removeAt(i).value.dispose();
                    }),
          ),
        ],
      ),
    );
  }

  String _typeLabel(LayerType t) {
    switch (t) {
      case LayerType.choropleth:
        return 'Choropleth';
      case LayerType.highlight:
        return 'Highlight';
      case LayerType.markers:
        return 'Markers';
    }
  }
}
