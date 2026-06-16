// Smoke tests for BhuGyan.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ncert_geo_explorer/models/chapter.dart';
import 'package:ncert_geo_explorer/models/user_profile.dart';
import 'package:ncert_geo_explorer/data/curriculum_repository.dart';
import 'package:ncert_geo_explorer/services/quiz_generator.dart';
import 'package:ncert_geo_explorer/screens/onboarding_screen.dart';

void main() {
  test('persona resolves to the right content level', () {
    expect(const UserProfile(persona: Persona.student, grade: 5).level,
        ContentLevel.foundation);
    expect(const UserProfile(persona: Persona.student, grade: 9).level,
        ContentLevel.core);
    expect(const UserProfile(persona: Persona.aspirant).level,
        ContentLevel.advanced);
    expect(const UserProfile(persona: Persona.teacher).level,
        ContentLevel.educator);
  });

  test('students are grade-locked, others are not', () {
    expect(const UserProfile(persona: Persona.student, grade: 6).seesAllGrades,
        isFalse);
    expect(const UserProfile(persona: Persona.aspirant).seesAllGrades, isTrue);
  });

  test('points to remember filter by level', () {
    const layer = ThematicLayer(
      id: 't',
      title: 'T',
      description: '',
      type: LayerType.highlight,
      keyPoints: [
        KeyPoint('basic'),
        KeyPoint('deep', minLevel: ContentLevel.advanced),
      ],
    );
    expect(layer.pointsFor(ContentLevel.foundation).length, 1);
    expect(layer.pointsFor(ContentLevel.advanced).length, 2);
  });

  test('quiz generator builds questions from Class 10 data', () {
    final level = CurriculumRepository.byGrade(10);
    final qs = QuizGenerator(1).generate(
      chapters: level.chapters,
      level: ContentLevel.core,
    );
    expect(qs, isNotEmpty);
    for (final q in qs) {
      expect(q.options.length, greaterThanOrEqualTo(2));
      expect(q.answerIndex, inInclusiveRange(0, q.options.length - 1));
    }
  });

  test('all authored levels have structurally valid data', () {
    final available =
        CurriculumRepository.levels.where((l) => l.available).toList();
    // Classes 6–12 are authored.
    expect(available.map((l) => l.grade).toList(),
        containsAll([6, 7, 8, 9, 10, 11, 12]));

    for (final level in available) {
      expect(level.chapters, isNotEmpty,
          reason: 'Class ${level.grade} has no chapters');
      for (final ch in level.chapters) {
        expect(ch.layers, isNotEmpty,
            reason: 'Class ${level.grade} Ch ${ch.number} has no layers');
        for (final l in ch.layers) {
          switch (l.type) {
            case LayerType.choropleth:
              final labels = l.legend.map((e) => e.label).toSet();
              expect(l.legend, isNotEmpty,
                  reason: '${level.grade}/${l.id} choropleth needs a legend');
              for (final cat in l.stateCategories.values) {
                expect(labels, contains(cat),
                    reason:
                        '${level.grade}/${l.id}: category "$cat" missing from legend');
              }
              break;
            case LayerType.highlight:
              expect(l.highlightStates, isNotEmpty,
                  reason: '${level.grade}/${l.id} highlight has no states');
              break;
            case LayerType.markers:
              expect(l.markers, isNotEmpty,
                  reason: '${level.grade}/${l.id} markers layer is empty');
              for (final m in l.markers) {
                expect(m.lat, inInclusiveRange(6.0, 37.5),
                    reason: '${l.id}: ${m.label} lat out of India bounds');
                expect(m.lon, inInclusiveRange(68.0, 98.0),
                    reason: '${l.id}: ${m.label} lon out of India bounds');
              }
              break;
          }
        }
      }
    }
  });

  test('quiz generates for every authored grade', () {
    for (final level in CurriculumRepository.levels.where((l) => l.available)) {
      final qs = QuizGenerator(7).generate(
        chapters: level.chapters,
        level: ContentLevel.core,
      );
      expect(qs, isNotEmpty, reason: 'no quiz for Class ${level.grade}');
    }
  });

  testWidgets('onboarding renders persona choices', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: OnboardingScreen()));
    expect(find.text('BhuGyan'), findsOneWidget);
    expect(find.text('Student'), findsOneWidget);
    expect(find.text('UPSC Aspirant'), findsOneWidget);
    expect(find.text('Teacher'), findsOneWidget);
  });
}
