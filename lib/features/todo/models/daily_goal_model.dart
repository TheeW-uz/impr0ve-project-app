enum Priority {
  LOW,
  MEDIUM,
  HIGH,
  CRITICAL
}

class DailyGoalModel {
  final String id;
  final String dateKey;
  final String title;
  final String notes;
  final Priority priority;
  final int progress;
  final bool completed;
  final bool failed;
  final DateTime? completedAt;
  final DateTime? failedAt;
  final int timeEstimateMinutes;

  DailyGoalModel({
    required this.id,
    required this.dateKey,
    required this.title,
    required this.notes,
    required this.priority,
    required this.progress,
    required this.completed,
    required this.failed,
    this.completedAt,
    this.failedAt,
    required this.timeEstimateMinutes,
  });

  factory DailyGoalModel.fromJson(Map<String, dynamic> json) {
    return DailyGoalModel(
      id: json['id'],
      dateKey: json['dateKey'],
      title: json['title'],
      notes: json['notes'] ?? '',
      priority: Priority.values.firstWhere(
        (e) => e.toString().split('.').last == json['priority'],
        orElse: () => Priority.MEDIUM,
      ),
      progress: json['progress'] ?? 0,
      completed: json['completed'] ?? false,
      failed: json['failed'] ?? false,
      completedAt: json['completedAt'] != null ? DateTime.parse(json['completedAt']) : null,
      failedAt: json['failedAt'] != null ? DateTime.parse(json['failedAt']) : null,
      timeEstimateMinutes: json['timeEstimateMinutes'] ?? 30,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'dateKey': dateKey,
      'title': title,
      'notes': notes,
      'priority': priority.toString().split('.').last,
      'progress': progress,
      'completed': completed,
      'failed': failed,
      'completedAt': completedAt?.toIso8601String(),
      'failedAt': failedAt?.toIso8601String(),
      'timeEstimateMinutes': timeEstimateMinutes,
    };
  }
}
