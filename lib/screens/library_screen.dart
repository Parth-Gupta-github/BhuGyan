import 'package:flutter/material.dart';

import '../data/curriculum_repository.dart';
import '../models/library_item.dart';
import '../services/library_service.dart';
import 'map_screen.dart';

/// The "Library" tab: the user's bookmarks and notes, kept on-device.
class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('My Library'),
          bottom: const TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            indicatorColor: Colors.white,
            tabs: [
              Tab(text: 'Bookmarks', icon: Icon(Icons.bookmark_border)),
              Tab(text: 'Notes', icon: Icon(Icons.sticky_note_2_outlined)),
            ],
          ),
        ),
        body: AnimatedBuilder(
          animation: LibraryService.instance,
          builder: (context, _) {
            return TabBarView(
              children: [
                _BookmarksTab(bookmarks: LibraryService.instance.bookmarks),
                _NotesTab(notes: LibraryService.instance.notes),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _BookmarksTab extends StatelessWidget {
  final List<Bookmark> bookmarks;
  const _BookmarksTab({required this.bookmarks});

  void _open(BuildContext context, Bookmark b) {
    final level = CurriculumRepository.byGrade(b.grade);
    final idx = level.chapters.indexWhere((c) => c.number == b.chapterNumber);
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) =>
          MapScreen(level: level, initialChapter: idx < 0 ? 0 : idx),
    ));
  }

  @override
  Widget build(BuildContext context) {
    if (bookmarks.isEmpty) {
      return const _Empty(
        icon: Icons.bookmark_border,
        title: 'No bookmarks yet',
        message:
            'Tap the bookmark icon on any map layer or state to save it here.',
      );
    }
    final scheme = Theme.of(context).colorScheme;
    return ListView.separated(
      padding: const EdgeInsets.all(12),
      itemCount: bookmarks.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (context, i) {
        final b = bookmarks[i];
        return Card(
          clipBehavior: Clip.antiAlias,
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: scheme.primaryContainer,
              child: Icon(Icons.bookmark, color: scheme.primary, size: 20),
            ),
            title: Text(
                b.focus == null ? b.layerTitle : '${b.layerTitle} · ${b.focus}',
                style: const TextStyle(fontWeight: FontWeight.w600)),
            subtitle:
                Text('Class ${b.grade} · Ch ${b.chapterNumber} ${b.chapterTitle}'),
            trailing: IconButton(
              icon: const Icon(Icons.delete_outline),
              tooltip: 'Remove',
              onPressed: () => LibraryService.instance.removeBookmark(b.key),
            ),
            onTap: () => _open(context, b),
          ),
        );
      },
    );
  }
}

class _NotesTab extends StatelessWidget {
  final List<Note> notes;
  const _NotesTab({required this.notes});

  @override
  Widget build(BuildContext context) {
    if (notes.isEmpty) {
      return const _Empty(
        icon: Icons.sticky_note_2_outlined,
        title: 'No notes yet',
        message:
            'Use the note button on the map to jot down something to remember.',
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.all(12),
      itemCount: notes.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (context, i) {
        final n = notes[i];
        return Card(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 6, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Class ${n.grade} · Ch ${n.chapterNumber} · ${n.layerTitle}',
                        style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            color: Theme.of(context).colorScheme.primary),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete_outline, size: 20),
                      visualDensity: VisualDensity.compact,
                      onPressed: () => LibraryService.instance.removeNote(n.id),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(n.text, style: const TextStyle(height: 1.35)),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _Empty extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;
  const _Empty(
      {required this.icon, required this.title, required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 52, color: Colors.black26),
            const SizedBox(height: 14),
            Text(title,
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Text(message,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.black54)),
          ],
        ),
      ),
    );
  }
}
