
import 'package:impr0ve_project_app/core/constants/api_constants.dart';
import 'package:impr0ve_project_app/core/services/api_client.dart';
import 'package:impr0ve_project_app/features/todo/models/daily_goal_model.dart';

class TodoService {
  final ApiClient _apiClient;

  TodoService(this._apiClient);

  Future<List<DailyGoalModel>> getDailyGoals({String? dateKey, String? monthKey}) async {
    try {
      final queryParams = <String, dynamic>{};
      if (dateKey != null) queryParams['dateKey'] = dateKey;
      if (monthKey != null) queryParams['monthKey'] = monthKey;

      final response = await _apiClient.get(ApiConstants.dailyGoals, queryParameters: queryParams);
      if (response.statusCode == 200) {
        final List data = response.data['data'];
        return data.map((json) => DailyGoalModel.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load daily goals');
      }
    } catch (e) {
      print('Todo error: $e');
      rethrow;
    }
  }

  Future<DailyGoalModel> createDailyGoal(Map<String, dynamic> data) async {
    try {
      final response = await _apiClient.post(ApiConstants.dailyGoals, data: data);
      if (response.statusCode == 201 || response.statusCode == 200) {
        return DailyGoalModel.fromJson(response.data['data']);
      } else {
        throw Exception('Failed to create daily goal');
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<DailyGoalModel> updateDailyGoal(String id, Map<String, dynamic> data) async {
    try {
      final response = await _apiClient.patch('${ApiConstants.dailyGoals}/$id', data: data);
      if (response.statusCode == 200) {
        return DailyGoalModel.fromJson(response.data['data']);
      } else {
        throw Exception('Failed to update daily goal');
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<void> deleteDailyGoal(String id) async {
    try {
      await _apiClient.delete('${ApiConstants.dailyGoals}/$id');
    } catch (e) {
      rethrow;
    }
  }
}
