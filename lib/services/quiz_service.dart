import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/quiz.dart';

/// Persists finished quiz attempts so progress survives restarts.
class QuizService extends ChangeNotifier {
  QuizService._();
  static final QuizService instance = QuizService._();

  static const _key = 'bhugyan.quiz_attempts.v1';
  static const _maxKept = 50;

  final List<QuizAttempt> _attempts = [];
  List<QuizAttempt> get attempts => List.unmodifiable(_attempts);

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    _attempts.clear();
    if (raw != null) {
      try {
        final list = jsonDecode(raw) as List;
        _attempts.addAll(
            [for (final e in list) QuizAttempt.fromJson(e as Map<String, dynamic>)]);
      } catch (_) {/* ignore corrupt store */}
    }
    notifyListeners();
  }

  QuizAttempt? get best => _attempts.isEmpty
      ? null
      : _attempts.reduce((a, b) => b.fraction > a.fraction ? b : a);

  Future<void> record(QuizAttempt attempt) async {
    _attempts.insert(0, attempt);
    if (_attempts.length > _maxKept) {
      _attempts.removeRange(_maxKept, _attempts.length);
    }
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
        _key, jsonEncode([for (final a in _attempts) a.toJson()]));
  }
}
