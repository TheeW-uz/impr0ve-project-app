
import 'package:impr0ve_project_app/core/constants/api_constants.dart';
import 'package:impr0ve_project_app/core/services/api_client.dart';
import 'package:impr0ve_project_app/features/coding/models/coding_models.dart';

class CodingService {
  final ApiClient _apiClient;

  CodingService(this._apiClient);

  Future<List<CodingSessionModel>> getSessions() async {
    try {
      final response = await _apiClient.get(ApiConstants.codingSessions);
      if (response.statusCode == 200) {
        final List data = response.data['data'];
        return data.map((json) => CodingSessionModel.fromJson(json)).toList();
      }
      throw Exception('Failed to load coding sessions');
    } catch (e) {
      rethrow;
    }
  }

  Future<CodingStatsModel> getStats() async {
    try {
      final response = await _apiClient.get(ApiConstants.codingStats);
      if (response.statusCode == 200) {
        return CodingStatsModel.fromJson(response.data['data']);
      }
      throw Exception('Failed to load coding stats');
    } catch (e) {
      rethrow;
    }
  }

  Future<CodingSessionModel> createSession(Map<String, dynamic> data) async {
    try {
      final response = await _apiClient.post(ApiConstants.codingSessions, data: data);
      if (response.statusCode == 201 || response.statusCode == 200) {
        return CodingSessionModel.fromJson(response.data['data']);
      }
      throw Exception('Failed to create coding session');
    } catch (e) {
      rethrow;
    }
  }
}
