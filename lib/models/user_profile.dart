/// Who is using the app. Drives every personalization decision.
enum Persona { student, aspirant, teacher }

/// The depth at which content is presented. Derived from the persona (and the
/// chosen class, for students). One profile resolves to exactly one level, and
/// that level decides how much detail the app shows, how it is worded, and how
/// hard the quizzes are.
enum ContentLevel {
  /// Classes 4–6 — short, simple, picture-book wording.
  foundation,

  /// Classes 7–10 — the full NCERT detail, exam-style framing.
  core,

  /// UPSC / competitive aspirants — statistics, extra facts, sharper questions.
  advanced,

  /// Teachers — everything, plus teaching tips. No grade lock.
  educator,
}

extension PersonaInfo on Persona {
  String get label {
    switch (this) {
      case Persona.student:
        return 'Student';
      case Persona.aspirant:
        return 'UPSC Aspirant';
      case Persona.teacher:
        return 'Teacher';
    }
  }

  String get tagline {
    switch (this) {
      case Persona.student:
        return 'Learn your class syllabus on a living map';
      case Persona.aspirant:
        return 'Master India\'s geography for the exam';
      case Persona.teacher:
        return 'All classes, with notes you can teach from';
    }
  }
}

extension ContentLevelInfo on ContentLevel {
  /// Short badge text shown around the UI.
  String get label {
    switch (this) {
      case ContentLevel.foundation:
        return 'Foundation';
      case ContentLevel.core:
        return 'Core';
      case ContentLevel.advanced:
        return 'Advanced';
      case ContentLevel.educator:
        return 'Educator';
    }
  }

  /// How "deep" this level is, for comparing tiered content (0 = simplest).
  int get rank {
    switch (this) {
      case ContentLevel.foundation:
        return 0;
      case ContentLevel.core:
        return 1;
      case ContentLevel.advanced:
        return 2;
      case ContentLevel.educator:
        return 3;
    }
  }
}

/// A persisted user identity.
class UserProfile {
  final Persona persona;

  /// The chosen class (4–10). Only meaningful for [Persona.student]; null
  /// otherwise. Aspirants and teachers see all classes.
  final int? grade;

  /// Optional display name for the greeting.
  final String name;

  const UserProfile({
    required this.persona,
    this.grade,
    this.name = '',
  });

  /// The content depth this profile resolves to.
  ContentLevel get level {
    switch (persona) {
      case Persona.student:
        final g = grade ?? 10;
        if (g <= 6) return ContentLevel.foundation; // Classes 4–6
        if (g <= 10) return ContentLevel.core; // Classes 7–10
        return ContentLevel.advanced; // Classes 11–12 (board / competitive)
      case Persona.aspirant:
        return ContentLevel.advanced;
      case Persona.teacher:
        return ContentLevel.educator;
    }
  }

  /// Students are locked to their own class; everyone else sees all grades.
  bool get seesAllGrades => persona != Persona.student;

  /// A short, friendly line for the top of the home screen.
  String get greeting {
    final who = name.trim().isEmpty ? persona.label : name.trim();
    return 'Hi $who';
  }

  UserProfile copyWith({Persona? persona, int? grade, String? name}) {
    return UserProfile(
      persona: persona ?? this.persona,
      grade: grade ?? this.grade,
      name: name ?? this.name,
    );
  }

  Map<String, dynamic> toJson() => {
        'persona': persona.name,
        'grade': grade,
        'name': name,
      };

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      persona: Persona.values.firstWhere(
        (p) => p.name == json['persona'],
        orElse: () => Persona.student,
      ),
      grade: (json['grade'] as num?)?.toInt(),
      name: (json['name'] ?? '') as String,
    );
  }
}
