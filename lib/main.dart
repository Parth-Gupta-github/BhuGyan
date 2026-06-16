import 'package:flutter/material.dart';

import 'app.dart';
import 'services/game_service.dart';
import 'services/library_service.dart';
import 'services/profile_service.dart';
import 'services/quiz_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Load persisted state before the first frame so we can route straight to
  // onboarding or the home shell without a flash.
  await Future.wait([
    ProfileService.instance.load(),
    LibraryService.instance.load(),
    QuizService.instance.load(),
    GameService.instance.load(),
  ]);
  runApp(const BhuGyanApp());
}
