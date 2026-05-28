
import 'package:impr0ve_project_app/core/constants/api_constants.dart';
import 'package:impr0ve_project_app/core/services/api_client.dart';
import 'package:impr0ve_project_app/features/banned_activities/models/banned_activity_model.dart';

class BannedActivityService {
  final ApiClient _apiClient;

  BannedActivityService(this._apiClient);

  Future<List<BannedActivityModel>> getActivities() async {
    try {
      final response = await _apiClient.get(ApiConstants.bannedActivities);
      if (response.statusCode == 200) {
        final List data = response.data['data'];
        return data.map((json) => BannedActivityModel.fromJson(json)).toList();
      }
      throw Exception('Failed to load banned activities');
    } catch (e) {
      rethrow;
    }
  }

  Future<void> breakActivity(String id) async {
    try {
      await _apiClient.post('${ApiConstants.bannedActivities}/$id/break');
    } catch (e) {
      rethrow;
    }
  }
}
