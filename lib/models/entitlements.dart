import 'user_profile.dart';

/// The five commercial plans. Plans differ by **class access** and **role
/// tools**, never by content difficulty — every class 6–12 uses the same
/// standard map, notes and quiz format.
enum Plan { free, student, aspirantPro, educator, institutional }

/// Every gated capability in the app. Screens/actions ask
/// [EntitlementService.can] for these instead of checking the plan directly.
enum Feature {
  // Learning & practice
  mixedMock,
  answerExplanations,
  bookmarks,
  notes,
  exportPdf,
  studyReminders,
  customQuizBuilder,
  // Aspirant exam tools
  crossClassMock,
  fullMockExam,
  pyqQuestions,
  analytics,
  flashcards,
  prelimsTags,
  // Teacher tools
  presentationMode,
  annotate,
  assignQuiz,
  scheduler,
  exportHandout,
  customLayerEditor,
  // Shared / role
  parentProgress,
  // Institutional
  adminDashboard,
  customStateContent,
  multiUserInstall,
  // Online (needs internet)
  leaderboard,
}

extension PlanInfo on Plan {
  String get label {
    switch (this) {
      case Plan.free:
        return 'Free';
      case Plan.student:
        return 'Student';
      case Plan.aspirantPro:
        return 'Aspirant Pro';
      case Plan.educator:
        return 'Educator';
      case Plan.institutional:
        return 'Institutional';
    }
  }

  String get blurb {
    switch (this) {
      case Plan.free:
        return 'Try it free — one class, the full offline map, basic quizzes.';
      case Plan.student:
        return 'For one learner — their class, all notes, quizzes, bookmarks & '
            'mock test.';
      case Plan.aspirantPro:
        return 'For UPSC & competitive aspirants — all classes + exam tools '
            '(mocks, analytics, flashcards).';
      case Plan.educator:
        return 'For a teacher — all classes + teaching, assigning & export '
            'tools.';
      case Plan.institutional:
        return 'For schools, coaching, govt, NGOs & libraries — multi-seat, '
            'admin & custom content.';
    }
  }
}

/// The resolved set of capabilities for the active (plan + persona). This is the
/// single source of truth the UI consults — see [EntitlementService].
class Entitlements {
  final Plan plan;
  final Persona persona;
  final Set<Feature> _features;

  const Entitlements(this.plan, this.persona, this._features);

  bool can(Feature f) => _features.contains(f);

  /// Class-access policy: Free = one class, Student = own class, the rest = all.
  bool get canOpenAllClasses =>
      plan == Plan.aspirantPro ||
      plan == Plan.educator ||
      plan == Plan.institutional;

  /// Builds the entitlement set for a [plan]. Persona is kept for context (e.g.
  /// which default class a student sees) but does not expand access on its own.
  factory Entitlements.forPlan(Plan plan, Persona persona) {
    final f = <Feature>{};

    // Learning & practice — everyone except Free.
    if (plan != Plan.free) {
      f.addAll([
        Feature.mixedMock,
        Feature.answerExplanations,
        Feature.bookmarks,
        Feature.notes,
        Feature.exportPdf,
      ]);
    }
    // Study reminders: Student, Aspirant, Educator (not Free, not Institutional).
    if (plan == Plan.student ||
        plan == Plan.aspirantPro ||
        plan == Plan.educator) {
      f.add(Feature.studyReminders);
    }
    // Custom quiz builder: Educator, Institutional.
    if (plan == Plan.educator || plan == Plan.institutional) {
      f.add(Feature.customQuizBuilder);
    }
    // Aspirant exam tools: Aspirant Pro, Institutional.
    if (plan == Plan.aspirantPro || plan == Plan.institutional) {
      f.addAll([
        Feature.crossClassMock,
        Feature.fullMockExam,
        Feature.pyqQuestions,
        Feature.analytics,
        Feature.flashcards,
        Feature.prelimsTags,
      ]);
    }
    // Teacher tools: Educator, Institutional.
    if (plan == Plan.educator || plan == Plan.institutional) {
      f.addAll([
        Feature.presentationMode,
        Feature.annotate,
        Feature.assignQuiz,
        Feature.scheduler,
        Feature.exportHandout,
        Feature.customLayerEditor,
      ]);
    }
    // Parent progress: Student, Educator, Institutional.
    if (plan == Plan.student ||
        plan == Plan.educator ||
        plan == Plan.institutional) {
      f.add(Feature.parentProgress);
    }
    // Institutional only.
    if (plan == Plan.institutional) {
      f.addAll([
        Feature.adminDashboard,
        Feature.customStateContent,
        Feature.multiUserInstall,
      ]);
    }
    // Leaderboard (online): all plans.
    f.add(Feature.leaderboard);

    return Entitlements(plan, persona, f);
  }

  /// The plan that first unlocks [f] — used by the Upgrade screen messaging.
  static Plan minPlanFor(Feature f) {
    for (final p in Plan.values) {
      if (Entitlements.forPlan(p, Persona.student).can(f)) return p;
    }
    return Plan.institutional;
  }
}
