class Report {
  final String id;
  final String shelterCode;
  final String majorTask;
  final List<String> subTasks;
  final String comment;
  final List<String> photoPaths;
  final List<String> photoCaptions;
  final DateTime timestamp;

  Report({
    required this.id,
    required this.shelterCode,
    required this.majorTask,
    required this.subTasks,
    required this.comment,
    required this.photoPaths,
    required this.photoCaptions,
    required this.timestamp,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'shelterCode': shelterCode,
      'majorTask': majorTask,
      'subTasks': subTasks,
      'comment': comment,
      'photoPaths': photoPaths,
      'photoCaptions': photoCaptions,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  factory Report.fromMap(Map<String, dynamic> map) {
    return Report(
      id: map['id'],
      shelterCode: map['shelterCode'],
      majorTask: map['majorTask'],
      subTasks: List<String>.from(map['subTasks']),
      comment: map['comment'],
      photoPaths: List<String>.from(map['photoPaths']),
      photoCaptions: List<String>.from(map['photoCaptions']),
      timestamp: DateTime.parse(map['timestamp']),
    );
  }
}
