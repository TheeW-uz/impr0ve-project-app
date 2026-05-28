
import 'package:impr0ve_project_app/core/constants/api_constants.dart';
import 'package:impr0ve_project_app/core/services/api_client.dart';
import 'package:impr0ve_project_app/features/goals/models/goal_models.dart';

class GoalsService {
  final ApiClient _apiClient;

  GoalsService(this._apiClient);

  // Monthly Goals
  Future<List<MonthlyGoalModel>> getMonthlyGoals(String monthKey) async {
    try {
      final response = await _apiClient.get(ApiConstants.monthlyGoals, queryParameters: {'monthKey': monthKey});
      if (response.statusCode == 200) {
        final List data = response.data['data'];
        return data.map((json) => MonthlyGoalModel.fromJson(json)).toList();
      }
      throw Exception('Failed to load monthly goals');
    } catch (e) {
      rethrow;
    }
  }

  Future<MonthlyGoalModel> createMonthlyGoal(Map<String, dynamic> data) async {
    try {
      final response = await _apiClient.post(ApiConstants.monthlyGoals, data: data);
      return MonthlyGoalModel.fromJson(response.data['data']);
    } catch (e) {
      rethrow;
    }
  }

  Future<MonthlyGoalModel> updateMonthlyGoal(String id, Map<String, dynamic> data) async {
    try {
      final response = await _apiClient.patch('${ApiConstants.monthlyGoals}/$id', data: data);
      return MonthlyGoalModel.fromJson(response.data['data']);
    } catch (e) {
      rethrow;
    }
  }

  // Yearly Goals
  Future<List<YearlyGoalModel>> getYearlyGoals(String yearKey) async {
    try {
      final response = await _apiClient.get(ApiConstants.yearlyGoals, queryParameters: {'yearKey': yearKey});
      if (response.statusCode == 200) {
        final List data = response.data['data'];
        return data.map((json) => YearlyGoalModel.fromJson(json)).toList();
      }
      throw Exception('Failed to load yearly goals');
    } catch (e) {
      rethrow;
    }
  }

  Future<YearlyGoalModel> createYearlyGoal(Map<String, dynamic> data) async {
    try {
      final response = await _apiClient.post(ApiConstants.yearlyGoals, data: data);
      return YearlyGoalModel.fromJson(response.data['data']);
    } catch (e) {
      rethrow;
    }
  }

  // Lifetime Goals
  Future<List<LifetimeGoalModel>> getLifetimeGoals() async {
    try {
      final response = await _apiClient.get(ApiConstants.lifetimeGoals);
      if (response.statusCode == 200) {
        final List data = response.data['data'];
        return data.map((json) => LifetimeGoalModel.fromJson(json)).toList();
      }
      throw Exception('Failed to load lifetime goals');
    } catch (e) {
      rethrow;
    }
  }
}
