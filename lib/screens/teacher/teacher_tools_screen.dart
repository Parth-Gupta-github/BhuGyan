import 'package:flutter/material.dart';

import 'assign_quiz_screen.dart';
import 'assignment_scheduler_screen.dart';
import 'custom_layer_editor_screen.dart';
import 'custom_quiz_builder_screen.dart';
import 'presentation_mode_screen.dart';

/// Hub for the educator role tools (shown to Educator / Institutional plans).
class TeacherToolsScreen extends StatelessWidget {
  const TeacherToolsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final tools = <_Tool>[
      _Tool(Icons.slideshow_outlined, 'Presentation mode',
          'Full-screen map for the classroom + annotate',
          (_) => const PresentationModeScreen()),
      _Tool(Icons.assignment_outlined, 'Assign a quiz',
          'Share-code + class results', (_) => const AssignQuizScreen()),
      _Tool(Icons.event_note_outlined, 'Assignment scheduler',
          'Sections & due dates', (_) => const AssignmentSchedulerScreen()),
      _Tool(Icons.layers_outlined, 'Custom layer editor',
          'Add your own states & facts',
          (_) => const CustomLayerEditorScreen()),
      _Tool(Icons.tune, 'Custom quiz builder', 'Pick chapters → build a quiz',
          (_) => const CustomQuizBuilderScreen()),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Teacher Tools')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (final t in tools)
            Card(
              clipBehavior: Clip.antiAlias,
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: scheme.primaryContainer,
                  child: Icon(t.icon, color: scheme.primary),
                ),
                title: Text(t.title,
                    style: const TextStyle(fontWeight: FontWeight.w600)),
                subtitle: Text(t.subtitle),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.of(context)
                    .push(MaterialPageRoute(builder: t.builder)),
              ),
            ),
        ],
      ),
    );
  }
}

class _Tool {
  final IconData icon;
  final String title;
  final String subtitle;
  final WidgetBuilder builder;
  _Tool(this.icon, this.title, this.subtitle, this.builder);
}
