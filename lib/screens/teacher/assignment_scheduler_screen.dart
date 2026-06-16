import 'package:flutter/material.dart';

import '../../data/curriculum_repository.dart';
import '../../models/chapter.dart';

/// Lists sample assignments grouped by class section, each with a due date and
/// open/closed status, plus a dialog to add a new assignment to the in-memory
/// list.
class AssignmentSchedulerScreen extends StatefulWidget {
  const AssignmentSchedulerScreen({super.key});

  @override
  State<AssignmentSchedulerScreen> createState() =>
      _AssignmentSchedulerScreenState();
}

class _Assignment {
  final String section;
  final String title;
  final String due;
  final bool open;
  const _Assignment(this.section, this.title, this.due, this.open);
}

class _AssignmentSchedulerScreenState extends State<AssignmentSchedulerScreen> {
  final List<_Assignment> _assignments = [
    const _Assignment('Class 9 - A', 'Ch 1. India: Size and Location', 'Due 20 Jun', true),
    const _Assignment('Class 9 - A', 'Ch 2. Physical Features of India', 'Due 24 Jun', true),
    const _Assignment('Class 9 - B', 'Ch 3. Drainage', 'Due 14 Jun', false),
    const _Assignment('Class 10 - A', 'Ch 1. Resources and Development', 'Due 22 Jun', true),
    const _Assignment('Class 10 - B', 'Ch 5. Minerals and Energy Resources', 'Due 18 Jun', true),
    const _Assignment('Class 10 - B', 'Ch 4. Agriculture', 'Due 10 Jun', false),
  ];

  Map<String, List<_Assignment>> get _bySection {
    final map = <String, List<_Assignment>>{};
    for (final a in _assignments) {
      map.putIfAbsent(a.section, () => []).add(a);
    }
    return map;
  }

  Future<void> _newAssignment() async {
    final created = await showDialog<_Assignment>(
      context: context,
      builder: (_) => const _NewAssignmentDialog(),
    );
    if (created != null) {
      setState(() => _assignments.add(created));
    }
  }

  @override
  Widget build(BuildContext context) {
    final grouped = _bySection;
    final sections = grouped.keys.toList()..sort();
    return Scaffold(
      appBar: AppBar(title: const Text('Assignments')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _newAssignment,
        icon: const Icon(Icons.add),
        label: const Text('New assignment'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
        children: [
          for (final s in sections) ...[
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(
                s,
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
            ),
            for (final a in grouped[s]!) _tile(context, a),
          ],
        ],
      ),
    );
  }

  Widget _tile(BuildContext context, _Assignment a) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.assignment_outlined),
        title: Text(a.title),
        subtitle: Text(a.due),
        trailing: _StatusPill(open: a.open),
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  final bool open;
  const _StatusPill({required this.open});

  @override
  Widget build(BuildContext context) {
    final color = open ? const Color(0xFF2E7D32) : const Color(0xFFC62828);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withOpacity(0.14),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color),
      ),
      child: Text(
        open ? 'Open' : 'Closed',
        style: TextStyle(
            color: color, fontWeight: FontWeight.bold, fontSize: 12),
      ),
    );
  }
}

class _NewAssignmentDialog extends StatefulWidget {
  const _NewAssignmentDialog();

  @override
  State<_NewAssignmentDialog> createState() => _NewAssignmentDialogState();
}

class _NewAssignmentDialogState extends State<_NewAssignmentDialog> {
  late List<ClassLevel> _levels;
  late int _grade;
  int _chapterIndex = 0;
  final TextEditingController _due = TextEditingController(text: 'Due ');

  @override
  void initState() {
    super.initState();
    _levels = CurriculumRepository.levels.where((l) => l.available).toList();
    _grade = _levels.isNotEmpty ? _levels.first.grade : 6;
  }

  @override
  void dispose() {
    _due.dispose();
    super.dispose();
  }

  List<Chapter> get _chapters => CurriculumRepository.byGrade(_grade).chapters;

  void _save() {
    final chList = _chapters;
    final title = chList.isEmpty
        ? 'Assignment'
        : 'Ch ${chList[_chapterIndex.clamp(0, chList.length - 1)].number}. '
            '${chList[_chapterIndex.clamp(0, chList.length - 1)].title}';
    Navigator.of(context).pop(_Assignment(
      'Class $_grade - A',
      title,
      _due.text.trim().isEmpty ? 'Due —' : _due.text.trim(),
      true,
    ));
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('New assignment'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DropdownButtonFormField<int>(
              value: _grade,
              decoration: const InputDecoration(labelText: 'Class'),
              items: [
                for (final l in _levels)
                  DropdownMenuItem(
                      value: l.grade, child: Text('Class ${l.grade}')),
              ],
              onChanged: (g) => setState(() {
                if (g != null) _grade = g;
                _chapterIndex = 0;
              }),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<int>(
              value: _chapters.isEmpty
                  ? null
                  : _chapterIndex.clamp(0, _chapters.length - 1),
              isExpanded: true,
              decoration: const InputDecoration(labelText: 'Chapter'),
              items: [
                for (var i = 0; i < _chapters.length; i++)
                  DropdownMenuItem(
                    value: i,
                    child: Text(
                        'Ch ${_chapters[i].number}. ${_chapters[i].title}',
                        overflow: TextOverflow.ellipsis),
                  ),
              ],
              onChanged: (i) => setState(() {
                if (i != null) _chapterIndex = i;
              }),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _due,
              decoration: const InputDecoration(
                labelText: 'Due date',
                hintText: 'Due 20 Jun',
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(onPressed: _save, child: const Text('Add')),
      ],
    );
  }
}
