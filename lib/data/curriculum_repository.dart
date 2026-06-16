import '../models/chapter.dart';
import 'class6/class6_data.dart';
import 'class7/class7_data.dart';
import 'class8/class8_data.dart';
import 'class9/class9_data.dart';
import 'class10/class10_data.dart';
import 'class11/class11_data.dart';
import 'class12/class12_data.dart';

/// One selectable grade level.
class ClassLevel {
  final int grade;
  final String subjectTitle;
  final List<Chapter> chapters;

  /// Whether content has been authored yet (false => "coming soon" tile).
  bool get available => chapters.isNotEmpty;

  const ClassLevel({
    required this.grade,
    required this.subjectTitle,
    this.chapters = const [],
  });
}

/// Central registry of all grades. To add Class 6–9 later:
///   1. Create lib/data/classN/classN_data.dart (mirror class10_data.dart).
///   2. Import it here and replace the empty `chapters:` with `ClassNData.chapters`.
/// The UI picks everything up automatically.
class CurriculumRepository {
  static final List<ClassLevel> levels = [
    ClassLevel(grade: 4, subjectTitle: 'Looking Around (EVS)'),
    ClassLevel(grade: 5, subjectTitle: 'Looking Around (EVS)'),
    ClassLevel(
      grade: 6,
      subjectTitle: 'The Earth: Our Habitat',
      chapters: Class6Data.chapters,
    ),
    ClassLevel(
      grade: 7,
      subjectTitle: 'Our Environment',
      chapters: Class7Data.chapters,
    ),
    ClassLevel(
      grade: 8,
      subjectTitle: 'Resources and Development',
      chapters: Class8Data.chapters,
    ),
    ClassLevel(
      grade: 9,
      subjectTitle: 'Contemporary India I',
      chapters: Class9Data.chapters,
    ),
    ClassLevel(
      grade: 10,
      subjectTitle: 'Contemporary India II',
      chapters: Class10Data.chapters,
    ),
    ClassLevel(
      grade: 11,
      subjectTitle: 'Fundamentals of Physical Geography',
      chapters: Class11Data.chapters,
    ),
    ClassLevel(
      grade: 12,
      subjectTitle: 'Fundamentals of Human Geography',
      chapters: Class12Data.chapters,
    ),
  ];

  static ClassLevel byGrade(int grade) => levels.firstWhere(
        (l) => l.grade == grade,
        orElse: () => ClassLevel(grade: grade, subjectTitle: 'Geography'),
      );
}
