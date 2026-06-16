import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../data/curriculum_repository.dart';
import '../../models/chapter.dart';
import '../../theme/app_theme.dart';

enum _QuizType { chapter, mixed }

/// Lets a teacher pick a class + chapter, choose a quiz type, generate a short
/// shareable code for students, and preview a sample class results table.
class AssignQuizScreen extends StatefulWidget {
  const AssignQuizScreen({super.key});

  @override
  State<AssignQuizScreen> createState() => _AssignQuizScreenState();
}

class _AssignQuizScreenState extends State<AssignQuizScreen> {
  late List<ClassLevel> _levels;
  late int _grade;
  int _chapterIndex = 0;
  _QuizType _type = _QuizType.chapter;
  String? _code;

  // Sample roster results for the screenshot.
  static const List<_Result> _results = [
    _Result('Aarav Sharma', 92, true),
    _Result('Diya Patel', 78, true),
    _Result('Kabir Singh', 64, true),
    _Result('Meera Nair', 88, true),
    _Result('Rohan Gupta', 0, false),
    _Result('Saanvi Reddy', 71, true),
  ];

  @override
  void initState() {
    super.initState();
    _levels = CurriculumRepository.levels.where((l) => l.available).toList();
    _grade = _levels.isNotEmpty ? _levels.first.grade : 6;
  }

  List<Chapter> get _chapters => CurriculumRepository.byGrade(_grade).chapters;

  void _generateCode() {
    // Deterministic 4-digit code from selection (class, chapter, type).
    final ch = _chapters.isEmpty
        ? 0
        : _chapters[_chapterIndex.clamp(0, _chapters.length - 1)].number;
    final seed = (_grade * 100 + ch * 3 + _type.index * 7) % 10000;
    final digits = seed.toString().padLeft(4, '0');
    setState(() => _code = 'BHU-$digits');
  }

  void _copyCode() {
    if (_code == null) return;
    Clipboard.setData(ClipboardData(text: _code!));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Copied $_code')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Assign Quiz'),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: Center(child: _SyncChip()),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Class', style: _label(context)),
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
                    _chapterIndex = 0;
                    _code = null;
                  }),
                ),
            ],
          ),
          const SizedBox(height: 20),
          Text('Chapter', style: _label(context)),
          const SizedBox(height: 8),
          DropdownButtonFormField<int>(
            value: _chapters.isEmpty
                ? null
                : _chapterIndex.clamp(0, _chapters.length - 1),
            decoration: const InputDecoration(border: OutlineInputBorder()),
            items: [
              for (var i = 0; i < _chapters.length; i++)
                DropdownMenuItem(
                  value: i,
                  child: Text('Ch ${_chapters[i].number}. ${_chapters[i].title}',
                      overflow: TextOverflow.ellipsis),
                ),
            ],
            onChanged: (i) => setState(() {
              if (i != null) _chapterIndex = i;
              _code = null;
            }),
          ),
          const SizedBox(height: 20),
          Text('Quiz type', style: _label(context)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: [
              ChoiceChip(
                label: const Text('Chapter'),
                selected: _type == _QuizType.chapter,
                onSelected: (_) =>
                    setState(() => _type = _QuizType.chapter),
              ),
              ChoiceChip(
                label: const Text('Mixed'),
                selected: _type == _QuizType.mixed,
                onSelected: (_) => setState(() => _type = _QuizType.mixed),
              ),
            ],
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              icon: const Icon(Icons.qr_code_2),
              onPressed: _generateCode,
              label: const Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Text('Generate share code'),
              ),
            ),
          ),
          if (_code != null) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
              decoration: BoxDecoration(
                color: scheme.primaryContainer,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppTheme.seed),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      _code!,
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2,
                        color: scheme.onPrimaryContainer,
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Copy code',
                    icon: const Icon(Icons.copy),
                    onPressed: _copyCode,
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 28),
          Text('Class results', style: _label(context)),
          const SizedBox(height: 8),
          Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                Container(
                  color: scheme.surfaceContainerHighest,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  child: Row(
                    children: const [
                      Expanded(flex: 5, child: _Head('Student')),
                      Expanded(flex: 2, child: _Head('Score')),
                      Expanded(flex: 2, child: _Head('Status')),
                    ],
                  ),
                ),
                for (final r in _results) _resultRow(context, r),
              ],
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _resultRow(BuildContext context, _Result r) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          Expanded(flex: 5, child: Text(r.name)),
          Expanded(
            flex: 2,
            child: Text(
              r.submitted ? '${r.score}%' : '—',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: !r.submitted
                    ? scheme.onSurfaceVariant
                    : (r.score >= 60 ? const Color(0xFF2E7D32) : const Color(0xFFC62828)),
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: r.submitted
                ? const Icon(Icons.check_circle,
                    color: Color(0xFF2E7D32), size: 20)
                : Icon(Icons.remove_circle_outline,
                    color: scheme.onSurfaceVariant, size: 20),
          ),
        ],
      ),
    );
  }

  TextStyle? _label(BuildContext context) => Theme.of(context)
      .textTheme
      .titleMedium
      ?.copyWith(fontWeight: FontWeight.bold);
}

class _Head extends StatelessWidget {
  final String text;
  const _Head(this.text);

  @override
  Widget build(BuildContext context) => Text(
        text,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
      );
}

class _SyncChip extends StatelessWidget {
  const _SyncChip();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: const [
          Icon(Icons.cloud_off, size: 14, color: Colors.white),
          SizedBox(width: 5),
          Text('needs internet to sync',
              style: TextStyle(fontSize: 11, color: Colors.white)),
        ],
      ),
    );
  }
}

class _Result {
  final String name;
  final int score;
  final bool submitted;
  const _Result(this.name, this.score, this.submitted);
}
