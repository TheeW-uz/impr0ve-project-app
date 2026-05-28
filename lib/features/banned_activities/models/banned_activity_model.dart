enum Severity {
  LOW,
  MEDIUM,
  HIGH
}

class BannedActivityModel {
  final String id;
  final String title;
  final String? reason;
  final String? category;
  final Severity severity;
  final String notes;
  final int timesBroken;
  final DateTime? lastBrokenAt;

  BannedActivityModel({
    required this.id,
    required this.title,
    this.reason,
    this.category,
    required this.severity,
    required this.notes,
    required this.timesBroken,
    this.lastBrokenAt,
  });

  factory BannedActivityModel.fromJson(Map<String, dynamic> json) {
    return BannedActivityModel(
      id: json['id'],
      title: json['title'],
      reason: json['reason'],
      category: json['category'],
      severity: Severity.values.firstWhere(
        (e) => e.toString().split('.').last == json['severity'],
        orElse: () => Severity.LOW,
      ),
      notes: json['notes'] ?? '',
      timesBroken: json['timesBroken'] ?? 0,
      lastBrokenAt: json['lastBrokenAt'] != null ? DateTime.parse(json['lastBrokenAt']) : null,
    );
  }
}
