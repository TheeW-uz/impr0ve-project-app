import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:impr0ve_project_app/core/services/api_client.dart';
import 'package:impr0ve_project_app/features/goals/models/goal_models.dart';
import 'package:impr0ve_project_app/features/goals/services/goals_service.dart';

final goalsServiceProvider = Provider<GoalsService>((ref) {
  return GoalsService(apiClient);
});

final monthlyGoalsProvider = FutureProvider.family<List<MonthlyGoalModel>, String>((ref, monthKey) async {
  final service = ref.watch(goalsServiceProvider);
  return await service.getMonthlyGoals(monthKey);
});

final yearlyGoalsProvider = FutureProvider.family<List<YearlyGoalModel>, String>((ref, yearKey) async {
  final service = ref.watch(goalsServiceProvider);
  return await service.getYearlyGoals(yearKey);
});

final lifetimeGoalsProvider = FutureProvider<List<LifetimeGoalModel>>((ref) async {
  final service = ref.watch(goalsServiceProvider);
  return await service.getLifetimeGoals();
});

class GoalsNotifier extends StateNotifier<void> {
  final GoalsService _service;
  final Ref _ref;

  GoalsNotifier(this._service, this._ref) : super(null);

  Future<void> toggleMonthly(MonthlyGoalModel goal) async {
    try {
      await _service.updateMonthlyGoal(goal.id, {'completed': !goal.completed});
      _ref.invalidate(monthlyGoalsProvider(goal.monthKey));
    } catch (e) {
      print('Toggle monthly error: $e');
    }
  }

  Future<void> addMonthly(Map<String, dynamic> data) async {
    try {
      await _service.createMonthlyGoal(data);
      _ref.invalidate(monthlyGoalsProvider(data['monthKey']));
    } catch (e) {
      print('Add monthly error: $e');
    }
  }
}

final goalsActionProvider = StateNotifierProvider<GoalsNotifier, void>((ref) {
  final service = ref.watch(goalsServiceProvider);
  return GoalsNotifier(service, ref);
});
