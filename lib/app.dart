import 'package:flutter/material.dart';

import 'screens/onboarding_screen.dart';
import 'screens/shell_screen.dart';
import 'services/profile_service.dart';
import 'theme/app_theme.dart';

class BhuGyanApp extends StatelessWidget {
  const BhuGyanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BhuGyan',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      // Rebuild the root whenever the profile changes (onboarding finishes,
      // profile reset, etc.) so we swap between onboarding and the app shell.
      home: AnimatedBuilder(
        animation: ProfileService.instance,
        builder: (context, _) {
          return ProfileService.instance.hasProfile
              ? const ShellScreen()
              : const OnboardingScreen();
        },
      ),
    );
  }
}
