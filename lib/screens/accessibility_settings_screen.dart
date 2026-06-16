import 'package:flutter/material.dart';

import '../services/app_settings_service.dart';

/// Accessibility & display controls. Dark mode and text size already take
/// effect app-wide through [AppSettingsService] (a ChangeNotifier); this
/// screen simply drives the toggles.
class AccessibilitySettingsScreen extends StatelessWidget {
  const AccessibilitySettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Accessibility & Display')),
      body: AnimatedBuilder(
        animation: AppSettingsService.instance,
        builder: (context, _) => _buildBody(context),
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final s = AppSettingsService.instance;

    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 8),
      children: [
        SwitchListTile(
          secondary: const Icon(Icons.dark_mode),
          title: const Text('Dark mode'),
          subtitle: const Text('Easier on the eyes in low light'),
          value: s.darkMode,
          onChanged: (v) =>
              AppSettingsService.instance.update(darkMode: v),
        ),
        SwitchListTile(
          secondary: const Icon(Icons.contrast),
          title: const Text('High contrast'),
          subtitle: const Text('Stronger colours for readability'),
          value: s.highContrast,
          onChanged: (v) =>
              AppSettingsService.instance.update(highContrast: v),
        ),
        SwitchListTile(
          secondary: const Icon(Icons.record_voice_over),
          title: const Text('Audio read-aloud (TTS)'),
          subtitle: const Text('Read notes and questions aloud'),
          value: s.readAloud,
          onChanged: (v) =>
              AppSettingsService.instance.update(readAloud: v),
        ),
        SwitchListTile(
          secondary: const Icon(Icons.accessibility_new),
          title: const Text('Screen-reader labels'),
          subtitle: const Text('Describe map and markers for screen readers'),
          value: s.screenReaderLabels,
          onChanged: (v) =>
              AppSettingsService.instance.update(screenReaderLabels: v),
        ),
        const Divider(height: 24),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.format_size),
                  const SizedBox(width: 12),
                  Text('Text size',
                      style: theme.textTheme.titleMedium),
                  const Spacer(),
                  Text(
                    '${(s.textScale * 100).round()}%',
                    style: theme.textTheme.bodyMedium
                        ?.copyWith(color: scheme.onSurfaceVariant),
                  ),
                ],
              ),
              Slider(
                min: 0.85,
                max: 1.6,
                divisions: 15,
                value: s.textScale.clamp(0.85, 1.6),
                label: '${(s.textScale * 100).round()}%',
                onChanged: (v) =>
                    AppSettingsService.instance.update(textScale: v),
              ),
              const SizedBox(height: 8),
              Card(
                color: scheme.surfaceContainerHighest,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Sample text',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'India has 28 states and 8 union territories.',
                        style: theme.textTheme.bodyLarge?.copyWith(
                          fontSize:
                              (theme.textTheme.bodyLarge?.fontSize ?? 16) *
                                  s.textScale,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Icon(Icons.info_outline,
                  size: 18, color: scheme.onSurfaceVariant),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Applies across all screens.',
                  style: theme.textTheme.bodySmall
                      ?.copyWith(color: scheme.onSurfaceVariant),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
