import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:impr0ve_project_app/core/services/api_client.dart';
import 'package:impr0ve_project_app/features/banned_activities/models/banned_activity_model.dart';
import 'package:impr0ve_project_app/features/banned_activities/services/banned_activity_service.dart';

final bannedActivityServiceProvider = Provider<BannedActivityService>((ref) {
  return BannedActivityService(apiClient);
});

final bannedActivitiesProvider = FutureProvider<List<BannedActivityModel>>((ref) async {
  final service = ref.watch(bannedActivityServiceProvider);
  return await service.getActivities();
});

class BannedActivityNotifier extends StateNotifier<void> {
  final BannedActivityService _service;
  final Ref _ref;

  BannedActivityNotifier(this._service, this._ref) : super(null);

  Future<void> markBroken(String id) async {
    try {
      await _service.breakActivity(id);
      _ref.invalidate(bannedActivitiesProvider);
    } catch (e) {
      print('Break error: $e');
    }
  }
}

final bannedActivityActionProvider = StateNotifierProvider<BannedActivityNotifier, void>((ref) {
  final service = ref.watch(bannedActivityServiceProvider);
  return BannedActivityNotifier(service, ref);
});
