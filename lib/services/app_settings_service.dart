import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Accessibility & display settings that apply across every screen.
class AppSettingsService extends ChangeNotifier {
  AppSettingsService._();
  static final AppSettingsService instance = AppSettingsService._();

  static const _key = 'bhugyan.settings.v1';

  bool darkMode = false;
  bool highContrast = false;
  bool readAloud = false; // TTS read-aloud of notes & questions
  bool screenReaderLabels = true; // Semantics labels on map/markers
  double textScale = 1.0; // 0.85 – 1.6

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    darkMode = prefs.getBool('$_key.dark') ?? false;
    highContrast = prefs.getBool('$_key.contrast') ?? false;
    readAloud = prefs.getBool('$_key.tts') ?? false;
    screenReaderLabels = prefs.getBool('$_key.sr') ?? true;
    textScale = prefs.getDouble('$_key.text') ?? 1.0;
    notifyListeners();
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('$_key.dark', darkMode);
    await prefs.setBool('$_key.contrast', highContrast);
    await prefs.setBool('$_key.tts', readAloud);
    await prefs.setBool('$_key.sr', screenReaderLabels);
    await prefs.setDouble('$_key.text', textScale);
  }

  void update({
    bool? darkMode,
    bool? highContrast,
    bool? readAloud,
    bool? screenReaderLabels,
    double? textScale,
  }) {
    if (darkMode != null) this.darkMode = darkMode;
    if (highContrast != null) this.highContrast = highContrast;
    if (readAloud != null) this.readAloud = readAloud;
    if (screenReaderLabels != null) this.screenReaderLabels = screenReaderLabels;
    if (textScale != null) this.textScale = textScale;
    notifyListeners();
    _save();
  }
}
