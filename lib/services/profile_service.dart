import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/user_profile.dart';

/// Persists the active [UserProfile] and notifies listeners when it changes.
///
/// A single shared instance ([ProfileService.instance]) is used app-wide so any
/// screen can read the current profile and rebuild when it is updated.
class ProfileService extends ChangeNotifier {
  ProfileService._();
  static final ProfileService instance = ProfileService._();

  static const _key = 'bhugyan.profile.v1';

  UserProfile? _profile;
  UserProfile? get profile => _profile;

  /// True once a profile has been chosen during onboarding.
  bool get hasProfile => _profile != null;

  /// Loads any saved profile. Call once at startup before deciding whether to
  /// show onboarding.
  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw != null) {
      try {
        _profile = UserProfile.fromJson(
            jsonDecode(raw) as Map<String, dynamic>);
      } catch (_) {
        _profile = null;
      }
    }
    notifyListeners();
  }

  Future<void> save(UserProfile profile) async {
    _profile = profile;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, jsonEncode(profile.toJson()));
  }

  Future<void> clear() async {
    _profile = null;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }
}
