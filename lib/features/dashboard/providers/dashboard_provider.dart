import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:impr0ve_project_app/core/services/api_client.dart';
import 'package:impr0ve_project_app/features/dashboard/models/dashboard_summary_model.dart';
import 'package:impr0ve_project_app/features/dashboard/services/dashboard_service.dart';

final dashboardServiceProvider = Provider<DashboardService>((ref) {
  return DashboardService(apiClient);
});

final dashboardSummaryProvider = FutureProvider<DashboardSummaryModel>((ref) async {
  final dashboardService = ref.watch(dashboardServiceProvider);
  return await dashboardService.getSummary();
});
