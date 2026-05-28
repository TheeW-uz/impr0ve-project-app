import 'package:impr0ve_project_app/features/todo/models/daily_goal_model.dart';

class MonthlyGoalModel {
  final String id;
  final String monthKey;
  final String title;
  final String notes;
  final Priority priority;
  final int progress;
  final bool completed;
  final bool failed;

  MonthlyGoalModel({
    required this.id,
    required this.monthKey,
    required this.title,
    required this.notes,
    required this.priority,
    required this.progress,
    required this.completed,
    required this.failed,
  });

  factory MonthlyGoalModel.fromJson(Map<String, dynamic> json) {
    return MonthlyGoalModel(
      id: json['id'],
      monthKey: json['monthKey'],
      title: json['title'],
      notes: json['notes'] ?? '',
      priority: Priority.values.firstWhere(
        (e) => e.toString().split('.').last == json['priority'],
        orElse: () => Priority.MEDIUM,
      ),
      progress: json['progress'] ?? 0,
      completed: json['completed'] ?? false,
      failed: json['failed'] ?? false,
    );
  }
}

class YearlyGoalModel {
  final String id;
  final String yearKey;
  final String title;
  final String notes;
  final Priority priority;
  final int progress;
  final bool completed;
  final bool failed;

  YearlyGoalModel({
    required this.id,
    required this.yearKey,
    required this.title,
    required this.notes,
    required this.priority,
    required this.progress,
    required this.completed,
    required this.failed,
  });

  factory YearlyGoalModel.fromJson(Map<String, dynamic> json) {
    return YearlyGoalModel(
      id: json['id'],
      yearKey: json['yearKey'],
      title: json['title'],
      notes: json['notes'] ?? '',
      priority: Priority.values.firstWhere(
        (e) => e.toString().split('.').last == json['priority'],
        orElse: () => Priority.MEDIUM,
      ),
      progress: json['progress'] ?? 0,
      completed: json['completed'] ?? false,
      failed: json['failed'] ?? false,
    );
  }
}

class LifetimeGoalModel {
  final String id;
  final String title;
  final String notes;
  final int progress;
  final bool completed;
  final String category;
  final double? estimatedYears;

  LifetimeGoalModel({
    required this.id,
    required this.title,
    required this.notes,
    required this.progress,
    required this.completed,
    required this.category,
    this.estimatedYears,
  });

  factory LifetimeGoalModel.fromJson(Map<String, dynamic> json) {
    return LifetimeGoalModel(
      id: json['id'],
      title: json['title'],
      notes: json['notes'] ?? '',
      progress: json['progress'] ?? 0,
      completed: json['completed'] ?? false,
      category: json['category'] ?? 'Personal',
      estimatedYears: json['estimatedYears']?.toDouble(),
    );
  }
}
