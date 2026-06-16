import 'package:flutter/material.dart';

import '../models/user_profile.dart';
import '../services/game_service.dart';
import '../services/library_service.dart';
import '../services/profile_service.dart';
import '../services/quiz_service.dart';
import '../widgets/level_badge.dart';

/// The "Profile" tab: who you are, your stats, and controls to change persona /
/// class or start over.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: AnimatedBuilder(
        animation: Listenable.merge([
          ProfileService.instance,
          LibraryService.instance,
          QuizService.instance,
          GameService.instance,
        ]),
        builder: (context, _) {
          final profile = ProfileService.instance.profile;
          if (profile == null) return const SizedBox.shrink();
          final scheme = Theme.of(context).colorScheme;
          final best = QuizService.instance.best;
          final game = GameService.instance;

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 28,
                        backgroundColor: scheme.primaryContainer,
                        child: Icon(_iconFor(profile.persona),
                            color: scheme.primary, size: 28),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                                profile.name.trim().isEmpty
                                    ? profile.persona.label
                                    : profile.name.trim(),
                                style: Theme.of(context)
                                    .textTheme
                                    .titleLarge
                                    ?.copyWith(fontWeight: FontWeight.bold)),
                            const SizedBox(height: 2),
                            Text(
                              profile.persona == Persona.student
                                  ? '${profile.persona.label} · Class ${profile.grade}'
                                  : profile.persona.label,
                              style: const TextStyle(color: Colors.black54),
                            ),
                            const SizedBox(height: 8),
                            LevelBadge(level: profile.level),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _StatCard(
                      icon: Icons.bookmark,
                      value: '${LibraryService.instance.bookmarks.length}',
                      label: 'Bookmarks',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _StatCard(
                      icon: Icons.sticky_note_2_outlined,
                      value: '${LibraryService.instance.notes.length}',
                      label: 'Notes',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _StatCard(
                      icon: Icons.emoji_events_outlined,
                      value: best == null ? '—' : '${best.percent}%',
                      label: 'Best quiz',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _StatCard(
                      icon: Icons.military_tech,
                      value: 'Lv ${game.level}',
                      label: '${game.xp} XP',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _StatCard(
                      icon: Icons.monetization_on,
                      value: '${game.coins}',
                      label: 'Coins',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _StatCard(
                      icon: Icons.local_fire_department,
                      value: '${game.dayStreak}',
                      label: 'Day streak',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              ListTile(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                tileColor: Colors.white,
                leading: const Icon(Icons.edit_outlined),
                title: const Text('Edit profile'),
                subtitle: const Text('Change persona, class or name'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => _editProfile(context, profile),
              ),
              const SizedBox(height: 8),
              ListTile(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                tileColor: Colors.white,
                leading: const Icon(Icons.restart_alt, color: Colors.red),
                title: const Text('Reset profile'),
                subtitle: const Text('Start over from the welcome screen'),
                onTap: () => _confirmReset(context),
              ),
              const SizedBox(height: 24),
              Center(
                child: const Text('BhuGyan · Maps that teach',
                    style: TextStyle(
                        color: Colors.black38,
                        fontSize: 12,
                        fontWeight: FontWeight.w500)),
              ),
            ],
          );
        },
      ),
    );
  }

  static IconData _iconFor(Persona p) => switch (p) {
        Persona.student => Icons.school_outlined,
        Persona.aspirant => Icons.workspace_premium_outlined,
        Persona.teacher => Icons.co_present_outlined,
      };

  Future<void> _editProfile(BuildContext context, UserProfile current) async {
    final updated = await showModalBottomSheet<UserProfile>(
      context: context,
      isScrollControlled: true,
      builder: (_) => _EditProfileSheet(initial: current),
    );
    if (updated != null) {
      await ProfileService.instance.save(updated);
    }
  }

  Future<void> _confirmReset(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Reset profile?'),
        content: const Text(
            'This clears your persona and class choice. Your bookmarks and '
            'notes are kept. You can set up again right away.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel')),
          FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Reset')),
        ],
      ),
    );
    if (ok == true) {
      await ProfileService.instance.clear();
    }
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  const _StatCard(
      {required this.icon, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        child: Column(
          children: [
            Icon(icon, color: scheme.primary),
            const SizedBox(height: 6),
            Text(value,
                style: const TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 2),
            Text(label,
                style: const TextStyle(fontSize: 11.5, color: Colors.black54)),
          ],
        ),
      ),
    );
  }
}

/// Bottom sheet to edit the profile. Mirrors onboarding.
class _EditProfileSheet extends StatefulWidget {
  final UserProfile initial;
  const _EditProfileSheet({required this.initial});

  @override
  State<_EditProfileSheet> createState() => _EditProfileSheetState();
}

class _EditProfileSheetState extends State<_EditProfileSheet> {
  late Persona _persona = widget.initial.persona;
  late int _grade = widget.initial.grade ?? 6;
  late final TextEditingController _name =
      TextEditingController(text: widget.initial.name);

  static const _grades = [4, 5, 6, 7, 8, 9, 10, 11, 12];

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
          20, 18, 20, MediaQuery.of(context).viewInsets.bottom + 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Edit profile',
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            children: [
              for (final p in Persona.values)
                ChoiceChip(
                  label: Text(p.label),
                  selected: _persona == p,
                  onSelected: (_) => setState(() => _persona = p),
                ),
            ],
          ),
          if (_persona == Persona.student) ...[
            const SizedBox(height: 16),
            const Text('Class', style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final g in _grades)
                  ChoiceChip(
                    label: Text('$g'),
                    selected: _grade == g,
                    onSelected: (_) => setState(() => _grade = g),
                  ),
              ],
            ),
          ],
          const SizedBox(height: 16),
          TextField(
            controller: _name,
            textCapitalization: TextCapitalization.words,
            decoration: const InputDecoration(
              labelText: 'Name (optional)',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () => Navigator.pop(
                context,
                UserProfile(
                  persona: _persona,
                  grade: _persona == Persona.student ? _grade : null,
                  name: _name.text.trim(),
                ),
              ),
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 10),
                child: Text('Save'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
