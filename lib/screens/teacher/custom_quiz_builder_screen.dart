import 'package:flutter/material.dart';

import '../../data/curriculum_repository.dart';
import '../../models/chapter.dart';
import '../../services/quiz_generator.dart';
import '../quiz_screen.dart';

/// Lets a teacher pick a class, tick a set of its chapters, and build a custom
/// quiz from exactly those chapters using [QuizGenerator], then play it.
class CustomQuizBuilderScreen extends StatefulWidget {
  const CustomQuizBuilderScreen({super.key});

  @override
  State<CustomQuizBuilderScreen> createState() =>
      _CustomQuizBuilderScreenState();
}

class _CustomQuizBuilderScreenState extends State<CustomQuizBuilderScreen> {
  late List<ClassLevel> _levels;
  late int _grade;
  final Set<int> _selected = {}; // chapter numbers

  @override
  void initState() {
    super.initState();
    _levels = CurriculumRepository.levels.where((l) => l.available).toList();
    _grade = _levels.isNotEmpty ? _levels.first.grade : 6;
  }

  List<Chapter> get _chapters => CurriculumRepository.byGrade(_grade).chapters;

  List<Chapter> get _selectedChapters =>
      _chapters.where((c) => _selected.contains(c.number)).toList();

  void _build() {
    final chapters = _selectedChapters;
    if (chapters.isEmpty) return;
    final questions = QuizGenerator().generate(chapters: chapters);
    if (questions.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('No questions could be generated from this selection.')),
      );
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => QuizScreen(
          questions: questions,
          grade: _grade,
          chapterNumber: null,
          title: 'Custom Quiz',
          levelLabel: 'Standard',
        ),
      ),
    );
  }

  int get _estimatedCount {
    final chapters = _selectedChapters;
    if (chapters.isEmpty) return 0;
    return QuizGenerator().generate(chapters: chapters).length;
  }

  @override
  Widget build(BuildContext context) {
    final hasSelection = _selected.isNotEmpty;
    final count = _estimatedCount;
    return Scaffold(
      appBar: AppBar(title: const Text('Custom Quiz')),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text('Class',
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: [
                    for (final l in _levels)
                      ChoiceChip(
                        label: Text('Class ${l.grade}'),
                        selected: _grade == l.grade,
                        onSelected: (_) => setState(() {
                          _grade = l.grade;
                          _selected.clear();
                        }),
                      ),
                  ],
                ),
                const SizedBox(height: 20),
                Text('Chapters',
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                for (final c in _chapters)
                  Card(
                    child: CheckboxListTile(
                      value: _selected.contains(c.number),
                      title: Text('Ch ${c.number}. ${c.title}'),
                      subtitle: Text('${c.layers.length} layer(s)'),
                      onChanged: (v) => setState(() {
                        if (v == true) {
                          _selected.add(c.number);
                        } else {
                          _selected.remove(c.number);
                        }
                      }),
                    ),
                  ),
                if (_chapters.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 24),
                    child: Text('No chapters available for this class.'),
                  ),
              ],
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: hasSelection ? _build : null,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: Text(hasSelection
                        ? 'Build quiz ($count questions)'
                        : 'Select chapters to build'),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
