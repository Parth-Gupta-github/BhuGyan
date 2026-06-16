import 'package:flutter/material.dart';

import '../models/library_item.dart';
import '../services/library_service.dart';

/// A clean, document-style preview of the user's notes & bookmarks, framed as
/// something that could be exported to PDF. The actual PDF generation is a
/// demo placeholder (real export would need a print/share module).
class ExportPreviewScreen extends StatelessWidget {
  const ExportPreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final lib = LibraryService.instance;
    final bookmarks = lib.bookmarks;
    final notes = lib.notes;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Export'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: TextButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    const SnackBar(
                      content:
                          Text('PDF export — coming soon (demo)'),
                    ),
                  );
              },
              icon: Icon(Icons.picture_as_pdf,
                  color: theme.appBarTheme.foregroundColor),
              label: Text(
                'Export to PDF',
                style: TextStyle(color: theme.appBarTheme.foregroundColor),
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'BhuGyan — My Notes & Bookmarks',
            style: theme.textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            'A printable summary of everything you have saved.',
            style: theme.textTheme.bodySmall
                ?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const Divider(height: 28),
          _sectionTitle(context, 'Bookmarks', bookmarks.length),
          const SizedBox(height: 8),
          if (bookmarks.isEmpty)
            _placeholder(context, 'No bookmarks saved yet.')
          else
            ...bookmarks.map((b) => _bookmarkRow(context, b)),
          const SizedBox(height: 24),
          _sectionTitle(context, 'Notes', notes.length),
          const SizedBox(height: 8),
          if (notes.isEmpty)
            _placeholder(context, 'No notes written yet.')
          else
            ...notes.map((n) => _noteRow(context, n)),
          const Divider(height: 32),
          Text(
            'Note: This is a preview. Real PDF export requires the '
            'print/share module to be added.',
            style: theme.textTheme.bodySmall?.copyWith(
              fontStyle: FontStyle.italic,
              color: scheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(BuildContext context, String title, int count) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Text(
          title,
          style: theme.textTheme.titleLarge
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(width: 8),
        Text(
          '($count)',
          style: theme.textTheme.titleMedium
              ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
        ),
      ],
    );
  }

  Widget _placeholder(BuildContext context, String text) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(
        text,
        style: theme.textTheme.bodyMedium?.copyWith(
          fontStyle: FontStyle.italic,
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }

  Widget _bookmarkRow(BuildContext context, Bookmark b) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final focus = b.focus;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 2, right: 8),
            child: Icon(Icons.bookmark, size: 18, color: scheme.primary),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  b.layerTitle,
                  style: theme.textTheme.bodyLarge
                      ?.copyWith(fontWeight: FontWeight.w600),
                ),
                Text(
                  'Class ${b.grade} · ${b.chapterTitle}'
                  '${focus != null && focus.isNotEmpty ? ' · $focus' : ''}',
                  style: theme.textTheme.bodySmall
                      ?.copyWith(color: scheme.onSurfaceVariant),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _noteRow(BuildContext context, Note n) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 2, right: 8),
            child:
                Icon(Icons.sticky_note_2, size: 18, color: scheme.secondary),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  n.text,
                  style: theme.textTheme.bodyLarge,
                ),
                Text(
                  'Class ${n.grade} · ${n.chapterTitle} · ${n.layerTitle}',
                  style: theme.textTheme.bodySmall
                      ?.copyWith(color: scheme.onSurfaceVariant),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
