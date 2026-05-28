import 'package:dio/dio.dart';
import 'package:impr0ve_project_app/core/constants/api_constants.dart';
import 'package:impr0ve_project_app/core/services/api_client.dart';
import 'package:impr0ve_project_app/features/dashboard/models/dashboard_summary_model.dart';

class DashboardService {
  final ApiClient _apiClient;

  DashboardService(this._apiClient);

  Future<DashboardSummaryModel> getSummary() async {
    try {
      final response = await _apiClient.get(ApiConstants.dashboardSummary);
      if (response.statusCode == 200) {
        final data = response.data['data'];
        return DashboardSummaryModel.fromJson(data['summary']);
      } else {
        throw Exception('Failed to load dashboard summary');
      }
    } on DioException catch (e) {
      print('Dashboard error: ${e.response?.data}');
      rethrow;
    }
  }
}
