import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:impr0ve_project_app/core/services/api_client.dart';
import 'package:impr0ve_project_app/features/coding/models/coding_models.dart';
import 'package:impr0ve_project_app/features/coding/services/coding_service.dart';

final codingServiceProvider = Provider<CodingService>((ref) {
  return CodingService(apiClient);
});

final codingSessionsProvider = FutureProvider<List<CodingSessionModel>>((ref) async {
  final codingService = ref.watch(codingServiceProvider);
  return await codingService.getSessions();
});

final codingStatsProvider = FutureProvider<CodingStatsModel>((ref) async {
  final codingService = ref.watch(codingServiceProvider);
  return await codingService.getStats();
});

class CodingNotifier extends StateNotifier<void> {
  final CodingService _codingService;
  final Ref _ref;

  CodingNotifier(this._codingService, this._ref) : super(null);

  Future<void> addSession(Map<String, dynamic> data) async {
    try {
      await _codingService.createSession(data);
      _ref.invalidate(codingSessionsProvider);
      _ref.invalidate(codingStatsProvider);
    } catch (e) {
      print('Add session error: $e');
    }
  }
}

final codingActionProvider = StateNotifierProvider<CodingNotifier, void>((ref) {
  final codingService = ref.watch(codingServiceProvider);
  return CodingNotifier(codingService, ref);
});
