import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:impr0ve_project_app/core/services/api_client.dart';
import 'package:impr0ve_project_app/features/stuff_to_do/models/stuff_to_do_model.dart';
import 'package:impr0ve_project_app/features/stuff_to_do/services/stuff_to_do_service.dart';

final stuffToDoServiceProvider = Provider<StuffToDoService>((ref) {
  return StuffToDoService(apiClient);
});

final stuffToDoItemsProvider = FutureProvider<List<StuffToDoModel>>((ref) async {
  final service = ref.watch(stuffToDoServiceProvider);
  return await service.getItems();
});

class StuffToDoNotifier extends StateNotifier<void> {
  final StuffToDoService _service;
  final Ref _ref;

  StuffToDoNotifier(this._service, this._ref) : super(null);

  Future<void> toggleComplete(StuffToDoModel item) async {
    try {
      await _service.updateItem(item.id, {'completed': !item.completed});
      _ref.invalidate(stuffToDoItemsProvider);
    } catch (e) {
      print('Toggle error: $e');
    }
  }

  Future<void> addItem(String title, String category) async {
    try {
      await _service.createItem({'title': title, 'category': category});
      _ref.invalidate(stuffToDoItemsProvider);
    } catch (e) {
      print('Add error: $e');
    }
  }

  Future<void> deleteItem(String id) async {
    try {
      await _service.deleteItem(id);
      _ref.invalidate(stuffToDoItemsProvider);
    } catch (e) {
      print('Delete error: $e');
    }
  }
}

final stuffToDoActionProvider = StateNotifierProvider<StuffToDoNotifier, void>((ref) {
  final service = ref.watch(stuffToDoServiceProvider);
  return StuffToDoNotifier(service, ref);
});
