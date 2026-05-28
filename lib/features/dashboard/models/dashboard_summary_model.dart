class DashboardSummaryModel {
  final TodoSummary todo;
  final GoalsSummary goals;
  final QuestsSummary quests;
  final CodingSummary coding;
  final BannedSummary banned;
  final PunishmentsSummary punishments;
  final StuffToDoSummary stuffToDo;
  final int productivityScore;

  DashboardSummaryModel({
    required this.todo,
    required this.goals,
    required this.quests,
    required this.coding,
    required this.banned,
    required this.punishments,
    required this.stuffToDo,
    required this.productivityScore,
  });

  factory DashboardSummaryModel.fromJson(Map<String, dynamic> json) {
    return DashboardSummaryModel(
      todo: TodoSummary.fromJson(json['todo']),
      goals: GoalsSummary.fromJson(json['goals']),
      quests: QuestsSummary.fromJson(json['quests']),
      coding: CodingSummary.fromJson(json['coding']),
      banned: BannedSummary.fromJson(json['banned']),
      punishments: PunishmentsSummary.fromJson(json['punishments']),
      stuffToDo: StuffToDoSummary.fromJson(json['stuffToDo']),
      productivityScore: json['productivityScore'] ?? 0,
    );
  }
}

class TodoSummary {
  final int total;
  final int completed;
  final int failed;
  final int streak;
  final TodayStats today;

  TodoSummary({
    required this.total,
    required this.completed,
    required this.failed,
    required this.streak,
    required this.today,
  });

  factory TodoSummary.fromJson(Map<String, dynamic> json) {
    return TodoSummary(
      total: json['total'] ?? 0,
      completed: json['completed'] ?? 0,
      failed: json['failed'] ?? 0,
      streak: json['streak'] ?? 0,
      today: TodayStats.fromJson(json['today']),
    );
  }
}

class TodayStats {
  final int total;
  final int completed;

  TodayStats({required this.total, required this.completed});

  factory TodayStats.fromJson(Map<String, dynamic> json) {
    return TodayStats(
      total: json['total'] ?? 0,
      completed: json['completed'] ?? 0,
    );
  }
}

class GoalsSummary {
  final GoalPeriodSummary monthly;
  final GoalPeriodSummary yearly;
  final LifetimeSummary lifetime;

  GoalsSummary({
    required this.monthly,
    required this.yearly,
    required this.lifetime,
  });

  factory GoalsSummary.fromJson(Map<String, dynamic> json) {
    return GoalsSummary(
      monthly: GoalPeriodSummary.fromJson(json['monthly']),
      yearly: GoalPeriodSummary.fromJson(json['yearly']),
      lifetime: LifetimeSummary.fromJson(json['lifetime']),
    );
  }
}

class GoalPeriodSummary {
  final int total;
  final int completed;
  final int progress;

  GoalPeriodSummary({required this.total, required this.completed, required this.progress});

  factory GoalPeriodSummary.fromJson(Map<String, dynamic> json) {
    return GoalPeriodSummary(
      total: json['total'] ?? 0,
      completed: json['completed'] ?? 0,
      progress: json['progress'] ?? 0,
    );
  }
}

class LifetimeSummary {
  final int total;
  final int completed;
  final int avgProgress;

  LifetimeSummary({required this.total, required this.completed, required this.avgProgress});

  factory LifetimeSummary.fromJson(Map<String, dynamic> json) {
    return LifetimeSummary(
      total: json['total'] ?? 0,
      completed: json['completed'] ?? 0,
      avgProgress: json['avgProgress'] ?? 0,
    );
  }
}

class QuestsSummary {
  final int total;
  final int completed;
  final int active;

  QuestsSummary({required this.total, required this.completed, required this.active});

  factory QuestsSummary.fromJson(Map<String, dynamic> json) {
    return QuestsSummary(
      total: json['total'] ?? 0,
      completed: json['completed'] ?? 0,
      active: json['active'] ?? 0,
    );
  }
}

class CodingSummary {
  final int currentStreak;
  final int longestStreak;
  final int totalHours;
  final int todayMinutes;

  CodingSummary({
    required this.currentStreak,
    required this.longestStreak,
    required this.totalHours,
    required this.todayMinutes,
  });

  factory CodingSummary.fromJson(Map<String, dynamic> json) {
    return CodingSummary(
      currentStreak: json['currentStreak'] ?? 0,
      longestStreak: json['longestStreak'] ?? 0,
      totalHours: json['totalHours'] ?? 0,
      todayMinutes: json['todayMinutes'] ?? 0,
    );
  }
}

class BannedSummary {
  final int total;
  final int brokenCount;

  BannedSummary({required this.total, required this.brokenCount});

  factory BannedSummary.fromJson(Map<String, dynamic> json) {
    return BannedSummary(
      total: json['total'] ?? 0,
      brokenCount: json['brokenCount'] ?? 0,
    );
  }
}

class PunishmentsSummary {
  final int pending;

  PunishmentsSummary({required this.pending});

  factory PunishmentsSummary.fromJson(Map<String, dynamic> json) {
    return PunishmentsSummary(
      pending: json['pending'] ?? 0,
    );
  }
}

class StuffToDoSummary {
  final int total;
  final int completed;

  StuffToDoSummary({required this.total, required this.completed});

  factory StuffToDoSummary.fromJson(Map<String, dynamic> json) {
    return StuffToDoSummary(
      total: json['total'] ?? 0,
      completed: json['completed'] ?? 0,
    );
  }
}
