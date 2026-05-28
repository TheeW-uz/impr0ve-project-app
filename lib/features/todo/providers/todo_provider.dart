import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:impr0ve_project_app/core/services/api_client.dart';
import 'package:impr0ve_project_app/features/todo/models/daily_goal_model.dart';
import 'package:impr0ve_project_app/features/todo/services/todo_service.dart';

final todoServiceProvider = Provider<TodoService>((ref) {
  return TodoService(apiClient);
});

// Fetch goals for a specific month
final dailyGoalsProvider = FutureProvider.family<List<DailyGoalModel>, String>((ref, monthKey) async {
  final todoService = ref.watch(todoServiceProvider);
  return await todoService.getDailyGoals(monthKey: monthKey);
});

class TodoNotifier extends StateNotifier<void> {
  final TodoService _todoService;
  final Ref _ref;

  TodoNotifier(this._todoService, this._ref) : super(null);

  Future<void> toggleGoal(DailyGoalModel goal) async {
    try {
      final monthKey = goal.dateKey.substring(0, 7); // yyyy-MM
      await _todoService.updateDailyGoal(goal.id, {'completed': !goal.completed});
      _ref.invalidate(dailyGoalsProvider(monthKey));
    } catch (e) {
      print('Toggle error: $e');
    }
  }

  Future<void> addGoal(String title, String dateKey, Priority priority) async {
    try {
      final monthKey = dateKey.substring(0, 7);
      await _todoService.createDailyGoal({
        'title': title,
        'dateKey': dateKey,
        'priority': priority.toString().split('.').last,
      });
      _ref.invalidate(dailyGoalsProvider(monthKey));
    } catch (e) {
      print('Add goal error: $e');
    }
  }

  Future<void> deleteGoal(String id, String dateKey) async {
    try {
      final monthKey = dateKey.substring(0, 7);
      await _todoService.deleteDailyGoal(id);
      _ref.invalidate(dailyGoalsProvider(monthKey));
    } catch (e) {
      print('Delete error: $e');
    }
  }
}

final todoActionProvider = StateNotifierProvider<TodoNotifier, void>((ref) {
  final todoService = ref.watch(todoServiceProvider);
  return TodoNotifier(todoService, ref);
});
