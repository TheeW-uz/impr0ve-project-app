class CodingSessionModel {
  final String id;
  final String title;
  final String projectName;
  final String language;
  final int durationMinutes;
  final int problemsSolved;
  final String difficulty;
  final String notes;
  final bool completed;
  final DateTime sessionDate;

  CodingSessionModel({
    required this.id,
    required this.title,
    required this.projectName,
    required this.language,
    required this.durationMinutes,
    required this.problemsSolved,
    required this.difficulty,
    required this.notes,
    required this.completed,
    required this.sessionDate,
  });

  factory CodingSessionModel.fromJson(Map<String, dynamic> json) {
    return CodingSessionModel(
      id: json['id'],
      title: json['title'],
      projectName: json['projectName'] ?? 'General',
      language: json['language'] ?? 'Other',
      durationMinutes: json['durationMinutes'] ?? 0,
      problemsSolved: json['problemsSolved'] ?? 0,
      difficulty: json['difficulty'] ?? 'Medium',
      notes: json['notes'] ?? '',
      completed: json['completed'] ?? true,
      sessionDate: DateTime.parse(json['sessionDate']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'projectName': projectName,
      'language': language,
      'durationMinutes': durationMinutes,
      'problemsSolved': problemsSolved,
      'difficulty': difficulty,
      'notes': notes,
      'completed': completed,
      'sessionDate': sessionDate.toIso8601String(),
    };
  }
}

class CodingStatsModel {
  final int totalSessions;
  final int totalMinutes;
  final int totalProblems;
  final int currentStreak;
  final int longestStreak;
  final DateTime? lastSessionDate;

  CodingStatsModel({
    required this.totalSessions,
    required this.totalMinutes,
    required this.totalProblems,
    required this.currentStreak,
    required this.longestStreak,
    this.lastSessionDate,
  });

  factory CodingStatsModel.fromJson(Map<String, dynamic> json) {
    return CodingStatsModel(
      totalSessions: json['totalSessions'] ?? 0,
      totalMinutes: json['totalMinutes'] ?? 0,
      totalProblems: json['totalProblems'] ?? 0,
      currentStreak: json['currentStreak'] ?? 0,
      longestStreak: json['longestStreak'] ?? 0,
      lastSessionDate: json['lastSessionDate'] != null ? DateTime.parse(json['lastSessionDate']) : null,
    );
  }
}
