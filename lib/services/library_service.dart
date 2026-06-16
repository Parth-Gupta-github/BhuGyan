import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/library_item.dart';

/// Stores the user's bookmarks and notes locally and notifies the UI on change.
class LibraryService extends ChangeNotifier {
  LibraryService._();
  static final LibraryService instance = LibraryService._();

  static const _bookmarksKey = 'bhugyan.bookmarks.v1';
  static const _notesKey = 'bhugyan.notes.v1';

  final List<Bookmark> _bookmarks = [];
  final List<Note> _notes = [];

  List<Bookmark> get bookmarks => List.unmodifiable(_bookmarks);
  List<Note> get notes => List.unmodifiable(_notes);

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    _bookmarks
      ..clear()
      ..addAll(_decode(prefs.getString(_bookmarksKey), Bookmark.fromJson));
    _notes
      ..clear()
      ..addAll(_decode(prefs.getString(_notesKey), Note.fromJson));
    notifyListeners();
  }

  bool isBookmarked(String key) => _bookmarks.any((b) => b.key == key);

  /// Adds the bookmark if absent, removes it if present. Returns the new state
  /// (true = now bookmarked).
  Future<bool> toggleBookmark(Bookmark bookmark) async {
    final existing = _bookmarks.indexWhere((b) => b.key == bookmark.key);
    final nowOn = existing < 0;
    if (nowOn) {
      _bookmarks.insert(0, bookmark);
    } else {
      _bookmarks.removeAt(existing);
    }
    notifyListeners();
    await _persistBookmarks();
    return nowOn;
  }

  Future<void> removeBookmark(String key) async {
    _bookmarks.removeWhere((b) => b.key == key);
    notifyListeners();
    await _persistBookmarks();
  }

  Future<void> addNote(Note note) async {
    _notes.insert(0, note);
    notifyListeners();
    await _persistNotes();
  }

  Future<void> removeNote(String id) async {
    _notes.removeWhere((n) => n.id == id);
    notifyListeners();
    await _persistNotes();
  }

  Future<void> _persistBookmarks() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
        _bookmarksKey, jsonEncode([for (final b in _bookmarks) b.toJson()]));
  }

  Future<void> _persistNotes() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
        _notesKey, jsonEncode([for (final n in _notes) n.toJson()]));
  }

  List<T> _decode<T>(String? raw, T Function(Map<String, dynamic>) from) {
    if (raw == null) return [];
    try {
      final list = jsonDecode(raw) as List;
      return [for (final e in list) from(e as Map<String, dynamic>)];
    } catch (_) {
      return [];
    }
  }
}
