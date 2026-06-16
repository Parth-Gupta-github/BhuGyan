import 'package:flutter/material.dart';

import 'home_screen.dart';
import 'library_screen.dart';
import 'profile_screen.dart';
import 'quiz_home_screen.dart';

/// The signed-in app shell: four tabs with persistent state.
class ShellScreen extends StatefulWidget {
  const ShellScreen({super.key});

  @override
  State<ShellScreen> createState() => _ShellScreenState();
}

class _ShellScreenState extends State<ShellScreen> {
  int _index = 0;

  /// Visited-tab history so the system/browser Back button returns to the
  /// previous tab instead of leaving the app.
  final List<int> _history = [0];

  static const _tabs = [
    HomeScreen(),
    QuizHomeScreen(),
    LibraryScreen(),
    ProfileScreen(),
  ];

  void _select(int i) {
    if (i == _index) return;
    setState(() {
      _history.add(i);
      _index = i;
    });
  }

  void _goBack() {
    if (_history.length > 1) {
      _history.removeLast();
      setState(() => _index = _history.last);
    } else if (_index != 0) {
      setState(() => _index = 0);
    }
  }

  @override
  Widget build(BuildContext context) {
    // Allow the app to actually exit only when we're on the first tab with no
    // tab history left; otherwise Back walks back through visited tabs.
    final canPop = _index == 0 && _history.length <= 1;
    return PopScope(
      canPop: canPop,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _goBack();
      },
      child: Scaffold(
        body: IndexedStack(index: _index, children: _tabs),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _index,
          onDestinationSelected: _select,
        destinations: const [
          NavigationDestination(
              icon: Icon(Icons.explore_outlined),
              selectedIcon: Icon(Icons.explore),
              label: 'Explore'),
          NavigationDestination(
              icon: Icon(Icons.quiz_outlined),
              selectedIcon: Icon(Icons.quiz),
              label: 'Quiz'),
          NavigationDestination(
              icon: Icon(Icons.bookmark_border),
              selectedIcon: Icon(Icons.bookmark),
              label: 'Library'),
          NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person),
              label: 'Profile'),
        ],
        ),
      ),
    );
  }
}
