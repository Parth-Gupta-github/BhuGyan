import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/entitlements.dart';
import '../models/user_profile.dart';
import 'profile_service.dart';

/// Single source of truth for what the current user can do. Holds the active
/// [Plan] (persisted) and derives [Entitlements] from plan + persona.
///
/// For this wireframe/demo build the plan is freely switchable from the Upgrade
/// screen so every plan's experience can be shown; in production it would be set
/// by purchase / licence.
class EntitlementService extends ChangeNotifier {
  EntitlementService._();
  static final EntitlementService instance = EntitlementService._();

  static const _key = 'bhugyan.plan.v1';

  Plan? _plan;

  /// The active plan; defaults from the persona until explicitly chosen.
  Plan get plan => _plan ?? _defaultForPersona();

  Plan _defaultForPersona() {
    final persona = ProfileService.instance.profile?.persona;
    switch (persona) {
      case Persona.aspirant:
        return Plan.aspirantPro;
      case Persona.teacher:
        return Plan.educator;
      case Persona.student:
      case null:
        return Plan.student;
    }
  }

  Entitlements get current => Entitlements.forPlan(
        plan,
        ProfileService.instance.profile?.persona ?? Persona.student,
      );

  bool can(Feature f) => current.can(f);
  bool get canOpenAllClasses => current.canOpenAllClasses;

  /// Which grades the user may open, given everything the curriculum offers.
  /// Free = a single class; Student = their own class; the rest = all.
  List<int> accessibleGrades(UserProfile profile, List<int> available) {
    if (canOpenAllClasses) return available;
    final own = profile.grade ?? 10;
    final pick = available.contains(own)
        ? own
        : (available.isNotEmpty ? available.first : own);
    return [pick];
  }

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw != null) {
      _plan = Plan.values.cast<Plan?>().firstWhere(
            (p) => p!.name == raw,
            orElse: () => null,
          );
    }
    notifyListeners();
  }

  Future<void> setPlan(Plan plan) async {
    _plan = plan;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, plan.name);
  }
}
