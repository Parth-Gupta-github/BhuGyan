/// A saved reference to something the user wants to revisit — a particular
/// map layer, optionally focused on a state or marker.
class Bookmark {
  final int grade;
  final int chapterNumber;
  final String chapterTitle;
  final String layerId;
  final String layerTitle;

  /// Optional focus within the layer (a state name or a marker label).
  final String? focus;
  final int createdAt; // epoch millis

  const Bookmark({
    required this.grade,
    required this.chapterNumber,
    required this.chapterTitle,
    required this.layerId,
    required this.layerTitle,
    this.focus,
    required this.createdAt,
  });

  /// Stable identity used to toggle/dedupe bookmarks.
  String get key => '$grade|$chapterNumber|$layerId|${focus ?? ''}';

  Map<String, dynamic> toJson() => {
        'grade': grade,
        'chapterNumber': chapterNumber,
        'chapterTitle': chapterTitle,
        'layerId': layerId,
        'layerTitle': layerTitle,
        'focus': focus,
        'createdAt': createdAt,
      };

  factory Bookmark.fromJson(Map<String, dynamic> j) => Bookmark(
        grade: (j['grade'] as num).toInt(),
        chapterNumber: (j['chapterNumber'] as num).toInt(),
        chapterTitle: j['chapterTitle'] as String,
        layerId: j['layerId'] as String,
        layerTitle: j['layerTitle'] as String,
        focus: j['focus'] as String?,
        createdAt: (j['createdAt'] as num).toInt(),
      );
}

/// A free-text note the user attached while exploring a layer.
class Note {
  final String id;
  final int grade;
  final int chapterNumber;
  final String chapterTitle;
  final String layerTitle;
  final String text;
  final int createdAt; // epoch millis

  const Note({
    required this.id,
    required this.grade,
    required this.chapterNumber,
    required this.chapterTitle,
    required this.layerTitle,
    required this.text,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'grade': grade,
        'chapterNumber': chapterNumber,
        'chapterTitle': chapterTitle,
        'layerTitle': layerTitle,
        'text': text,
        'createdAt': createdAt,
      };

  factory Note.fromJson(Map<String, dynamic> j) => Note(
        id: j['id'] as String,
        grade: (j['grade'] as num).toInt(),
        chapterNumber: (j['chapterNumber'] as num).toInt(),
        chapterTitle: j['chapterTitle'] as String,
        layerTitle: j['layerTitle'] as String,
        text: j['text'] as String,
        createdAt: (j['createdAt'] as num).toInt(),
      );
}
