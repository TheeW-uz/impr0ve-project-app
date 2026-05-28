class StuffToDoModel {
  final String id;
  final String title;
  final String category;
  final String note;
  final DateTime? plannedDate;
  final bool completed;
  final DateTime? completedAt;

  StuffToDoModel({
    required this.id,
    required this.title,
    required this.category,
    required this.note,
    this.plannedDate,
    required this.completed,
    this.completedAt,
  });

  factory StuffToDoModel.fromJson(Map<String, dynamic> json) {
    return StuffToDoModel(
      id: json['id'],
      title: json['title'],
      category: json['category'],
      note: json['note'] ?? '',
      plannedDate: json['plannedDate'] != null ? DateTime.parse(json['plannedDate']) : null,
      completed: json['completed'] ?? false,
      completedAt: json['completedAt'] != null ? DateTime.parse(json['completedAt']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'category': category,
      'note': note,
      'plannedDate': plannedDate?.toIso8601String(),
      'completed': completed,
      'completedAt': completedAt?.toIso8601String(),
    };
  }
}
