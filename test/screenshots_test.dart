// Screenshot harness: renders each real app screen to docs/screens/<name>.png
// so the stakeholder report can embed actual app images. Run with:
//   flutter test test/screenshots_test.dart
//
// Not a normal test — every "test" writes a PNG. Failures are isolated so one
// bad screen doesn't stop the rest.

import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ncert_geo_explorer/data/curriculum_repository.dart';
import 'package:ncert_geo_explorer/models/library_item.dart';
import 'package:ncert_geo_explorer/models/user_profile.dart';
import 'package:ncert_geo_explorer/models/entitlements.dart';
import 'package:ncert_geo_explorer/services/entitlement_service.dart';
import 'package:ncert_geo_explorer/services/game_service.dart';
import 'package:ncert_geo_explorer/services/geojson_loader.dart';
import 'package:ncert_geo_explorer/services/library_service.dart';
import 'package:ncert_geo_explorer/services/profile_service.dart';
import 'package:ncert_geo_explorer/services/quiz_generator.dart';
import 'package:ncert_geo_explorer/theme/app_theme.dart';

import 'package:ncert_geo_explorer/screens/onboarding_screen.dart';
import 'package:ncert_geo_explorer/screens/home_screen.dart';
import 'package:ncert_geo_explorer/screens/map_screen.dart';
import 'package:ncert_geo_explorer/screens/quiz_home_screen.dart';
import 'package:ncert_geo_explorer/screens/quiz_screen.dart';
import 'package:ncert_geo_explorer/screens/library_screen.dart';
import 'package:ncert_geo_explorer/screens/profile_screen.dart';
import 'package:ncert_geo_explorer/screens/upgrade_screen.dart';
import 'package:ncert_geo_explorer/screens/accessibility_settings_screen.dart';
import 'package:ncert_geo_explorer/screens/parent_progress_screen.dart';
import 'package:ncert_geo_explorer/screens/export_preview_screen.dart';
import 'package:ncert_geo_explorer/screens/aspirant/analytics_screen.dart';
import 'package:ncert_geo_explorer/screens/aspirant/flashcards_screen.dart';
import 'package:ncert_geo_explorer/screens/aspirant/mock_exam_screen.dart';
import 'package:ncert_geo_explorer/screens/aspirant/pyq_screen.dart';
import 'package:ncert_geo_explorer/screens/teacher/teacher_tools_screen.dart';
import 'package:ncert_geo_explorer/screens/teacher/assign_quiz_screen.dart';
import 'package:ncert_geo_explorer/screens/teacher/assignment_scheduler_screen.dart';
import 'package:ncert_geo_explorer/screens/teacher/custom_layer_editor_screen.dart';
import 'package:ncert_geo_explorer/screens/teacher/custom_quiz_builder_screen.dart';
import 'package:ncert_geo_explorer/screens/teacher/presentation_mode_screen.dart';
import 'package:ncert_geo_explorer/screens/admin/admin_dashboard_screen.dart';

const _phone = Size(390, 760);
const _desktop = Size(1180, 760);

Future<void> _loadFonts() async {
  final root = Platform.environment['FLUTTER_ROOT'] ??
      'F:/flutter_windows_3.44.0-stable/flutter';
  final dir = '$root/bin/cache/artifacts/material_fonts';
  Future<void> load(String family, List<String> files) async {
    final loader = FontLoader(family);
    var any = false;
    for (final f in files) {
      final file = File('$dir/$f');
      if (file.existsSync()) {
        final bytes = file.readAsBytesSync();
        loader.addFont(
            Future.value(ByteData.view(Uint8List.fromList(bytes).buffer)));
        any = true;
      }
    }
    if (any) await loader.load();
  }

  await load('Roboto',
      ['roboto-regular.ttf', 'roboto-medium.ttf', 'roboto-bold.ttf']);
  await load('MaterialIcons', ['materialicons-regular.otf']);
}

ThemeData _themed() {
  final base = AppTheme.light();
  return base.copyWith(
    textTheme: base.textTheme.apply(fontFamily: 'Roboto'),
    primaryTextTheme: base.primaryTextTheme.apply(fontFamily: 'Roboto'),
  );
}

Future<void> _shot(
  WidgetTester tester,
  String name,
  Widget screen, {
  Size size = _phone,
  bool settle = true,
  String? tapText,
}) async {
  final key = GlobalKey();
  // Make MediaQuery report the capture size so width-responsive screens (e.g.
  // the admin dashboard) lay out as intended.
  tester.view.devicePixelRatio = 1.0;
  tester.view.physicalSize = size;
  addTearDown(() {
    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });
  await tester.pumpWidget(MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: _themed(),
    home: Material(
      color: const Color(0xFFF6F8FB),
      child: Center(
        child: SizedBox.fromSize(
          size: size,
          child: RepaintBoundary(key: key, child: screen),
        ),
      ),
    ),
  ));

  // Optionally tap a control first (e.g. select a persona on onboarding).
  if (tapText != null) {
    await tester.pump();
    await tester.tap(find.text(tapText).first);
    await tester.pump();
  }

  // Give async work (GeoJSON asset loads, image decode, animations) plenty of
  // time, interleaving real-time delays with frames so spinners resolve.
  for (var i = 0; i < 12; i++) {
    await tester.runAsync(() => Future.delayed(const Duration(milliseconds: 80)));
    await tester.pump(const Duration(milliseconds: 80));
  }

  final boundary =
      key.currentContext!.findRenderObject() as RenderRepaintBoundary;
  await tester.runAsync(() async {
    final image = await boundary.toImage(pixelRatio: 2.0);
    final bd = await image.toByteData(format: ui.ImageByteFormat.png);
    final out = Directory('docs/screens');
    if (!out.existsSync()) out.createSync(recursive: true);
    File('docs/screens/$name.png')
        .writeAsBytesSync(bd!.buffer.asUint8List());
  });
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await _loadFonts();
    await GeoJsonLoader().load(); // warm the shared map cache for all screens
    SharedPreferences.setMockInitialValues({});
    await ProfileService.instance.load();
    await LibraryService.instance.load();
    await GameService.instance.load();
    // Seed a representative profile + some progress so screens look populated.
    await ProfileService.instance.save(
        const UserProfile(persona: Persona.student, grade: 6, name: 'Parth'));
    const now = 1700000000000;
    await LibraryService.instance.toggleBookmark(const Bookmark(
        grade: 6,
        chapterNumber: 1,
        chapterTitle: 'The Earth',
        layerId: 'soil',
        layerTitle: 'Soils layer',
        createdAt: 1700000000000));
    await LibraryService.instance.addNote(Note(
        id: 'n1',
        grade: 6,
        chapterNumber: 3,
        chapterTitle: 'Water',
        layerTitle: 'Rivers',
        text: 'Monsoon types: south-west and north-east.',
        createdAt: now));
    GameService.instance.recordQuiz(
        grade: 6, chapterNumber: 1, correct: 7, total: 8, maxCombo: 5);
  });

  Widget grade(int g) => MapScreen(level: CurriculumRepository.byGrade(g));

  testWidgets('onboarding', (t) async =>
      _shot(t, '01_onboarding', const OnboardingScreen()));
  testWidgets('onboarding_aspirant', (t) async => _shot(
      t, '01b_onboarding_aspirant', const OnboardingScreen(),
      tapText: 'UPSC Aspirant'));
  testWidgets('onboarding_teacher', (t) async => _shot(
      t, '01c_onboarding_teacher', const OnboardingScreen(),
      tapText: 'Teacher'));
  testWidgets('explore', (t) async => _shot(t, '02_explore', const HomeScreen()));
  // All-classes Explore grid (Aspirant/Teacher/Institutional) — pick a class.
  testWidgets('explore_all', (t) async {
    await ProfileService.instance
        .save(const UserProfile(persona: Persona.aspirant, name: 'Parth'));
    await EntitlementService.instance.setPlan(Plan.aspirantPro);
    await _shot(t, '02b_explore_all', const HomeScreen());
    await ProfileService.instance.save(
        const UserProfile(persona: Persona.student, grade: 6, name: 'Parth'));
    await EntitlementService.instance.setPlan(Plan.student);
  });
  // Profile with role tools visible (Teacher/Institutional plan).
  testWidgets('profile_teacher', (t) async {
    await ProfileService.instance
        .save(const UserProfile(persona: Persona.teacher, name: 'Parth'));
    await EntitlementService.instance.setPlan(Plan.institutional);
    await _shot(t, '07b_profile_tools', const ProfileScreen());
    await ProfileService.instance.save(
        const UserProfile(persona: Persona.student, grade: 6, name: 'Parth'));
    await EntitlementService.instance.setPlan(Plan.student);
  });
  testWidgets('map', (t) async => _shot(t, '03_map', grade(10)));
  testWidgets('quiz_arena', (t) async =>
      _shot(t, '04_quiz_arena', const QuizHomeScreen()));
  testWidgets('quiz_question', (t) async {
    final qs = QuizGenerator(3)
        .generate(chapters: CurriculumRepository.byGrade(10).chapters);
    await _shot(
        t,
        '05_quiz_question',
        QuizScreen(
          questions: qs,
          grade: 10,
          chapterNumber: 1,
          title: 'Ch 1',
          levelLabel: 'Standard',
        ));
  });
  testWidgets('library', (t) async =>
      _shot(t, '06_library', const LibraryScreen()));
  testWidgets('profile', (t) async =>
      _shot(t, '07_profile', const ProfileScreen()));
  testWidgets('upgrade', (t) async =>
      _shot(t, '08_upgrade', const UpgradeScreen()));
  testWidgets('accessibility', (t) async =>
      _shot(t, '09_accessibility', const AccessibilitySettingsScreen()));
  testWidgets('parent', (t) async =>
      _shot(t, '10_parent', const ParentProgressScreen()));
  testWidgets('export', (t) async =>
      _shot(t, '11_export', const ExportPreviewScreen()));
  testWidgets('analytics', (t) async =>
      _shot(t, '12_analytics', const AnalyticsScreen()));
  testWidgets('flashcards', (t) async =>
      _shot(t, '13_flashcards', const FlashcardsScreen()));
  testWidgets('pyq', (t) async => _shot(t, '14_pyq', const PyqScreen()));
  testWidgets('mock_exam', (t) async =>
      _shot(t, '15_mock_exam', const MockExamScreen(), settle: false));
  testWidgets('teacher_tools', (t) async =>
      _shot(t, '16_teacher_tools', const TeacherToolsScreen()));
  testWidgets('assign', (t) async =>
      _shot(t, '17_assign', const AssignQuizScreen()));
  testWidgets('scheduler', (t) async =>
      _shot(t, '18_scheduler', const AssignmentSchedulerScreen()));
  testWidgets('custom_layer', (t) async =>
      _shot(t, '19_custom_layer', const CustomLayerEditorScreen()));
  testWidgets('custom_quiz', (t) async =>
      _shot(t, '20_custom_quiz', const CustomQuizBuilderScreen()));
  testWidgets('presentation', (t) async =>
      _shot(t, '21_presentation', const PresentationModeScreen(),
          settle: false));
  testWidgets('admin', (t) async =>
      _shot(t, '22_admin', const AdminDashboardScreen(), size: _desktop));
}
