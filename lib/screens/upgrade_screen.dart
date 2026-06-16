import 'package:flutter/material.dart';

import '../models/entitlements.dart';
import '../services/entitlement_service.dart';

/// Where any tapped-but-locked feature routes (never a dead end). Also doubles
/// as a plan switcher so each plan's experience can be demoed for the report.
class UpgradeScreen extends StatelessWidget {
  /// If opened because a specific feature was locked, we highlight the plan
  /// that unlocks it and show a banner.
  final Feature? requiredFeature;

  const UpgradeScreen({super.key, this.requiredFeature});

  /// Convenience: push the upgrade screen for a locked [feature].
  static Future<void> open(BuildContext context, [Feature? feature]) {
    return Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => UpgradeScreen(requiredFeature: feature),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final needed =
        requiredFeature == null ? null : Entitlements.minPlanFor(requiredFeature!);
    return Scaffold(
      appBar: AppBar(title: const Text('Plans & Features')),
      body: AnimatedBuilder(
        animation: EntitlementService.instance,
        builder: (context, _) {
          final active = EntitlementService.instance.plan;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              if (needed != null)
                Container(
                  margin: const EdgeInsets.only(bottom: 14),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF4D6),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFE6A700)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.lock_outline, color: Color(0xFFB8860B)),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'This feature is part of the ${needed.label} plan.',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),
                ),
              const Text(
                'Every class 6–12 uses the same map, notes and quiz format. '
                'Plans differ by class access and role tools — not content '
                'difficulty.',
                style: TextStyle(color: Colors.black54, height: 1.35),
              ),
              const SizedBox(height: 14),
              for (final p in Plan.values)
                _PlanCard(
                  plan: p,
                  active: p == active,
                  recommended: p == needed,
                  onSelect: () => EntitlementService.instance.setPlan(p),
                ),
              const SizedBox(height: 8),
              const Text(
                'Demo build: you can switch plans freely to preview each '
                'experience. In production the plan is set by purchase or '
                'institutional licence.',
                style: TextStyle(color: Colors.black45, fontSize: 12),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _PlanCard extends StatelessWidget {
  final Plan plan;
  final bool active;
  final bool recommended;
  final VoidCallback onSelect;

  const _PlanCard({
    required this.plan,
    required this.active,
    required this.recommended,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(
          color: active
              ? scheme.primary
              : recommended
                  ? const Color(0xFFE6A700)
                  : Colors.transparent,
          width: active || recommended ? 2 : 0,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(plan.label,
                    style: const TextStyle(
                        fontSize: 17, fontWeight: FontWeight.bold)),
                const SizedBox(width: 8),
                if (active)
                  _pill('Current', scheme.primary)
                else if (recommended)
                  _pill('Unlocks this', const Color(0xFFE6A700)),
              ],
            ),
            const SizedBox(height: 6),
            Text(plan.blurb,
                style: const TextStyle(color: Colors.black54, height: 1.3)),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: active
                  ? OutlinedButton(
                      onPressed: null,
                      child: const Padding(
                        padding: EdgeInsets.symmetric(vertical: 8),
                        child: Text('Active plan'),
                      ),
                    )
                  : FilledButton(
                      onPressed: onSelect,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Text('Switch to ${plan.label}'),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _pill(String text, Color color) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(
          color: color.withOpacity(0.15),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(text,
            style: TextStyle(
                color: color, fontSize: 11, fontWeight: FontWeight.bold)),
      );
}
