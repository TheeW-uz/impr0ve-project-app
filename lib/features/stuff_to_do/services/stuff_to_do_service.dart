
import 'package:impr0ve_project_app/core/constants/api_constants.dart';
import 'package:impr0ve_project_app/core/services/api_client.dart';
import 'package:impr0ve_project_app/features/stuff_to_do/models/stuff_to_do_model.dart';

class StuffToDoService {
  final ApiClient _apiClient;

  StuffToDoService(this._apiClient);

  Future<List<StuffToDoModel>> getItems() async {
    try {
      final response = await _apiClient.get(ApiConstants.stuffToDo);
      if (response.statusCode == 200) {
        final List data = response.data['data'];
        return data.map((json) => StuffToDoModel.fromJson(json)).toList();
      }
      throw Exception('Failed to load items');
    } catch (e) {
      rethrow;
    }
  }

  Future<StuffToDoModel> createItem(Map<String, dynamic> data) async {
    try {
      final response = await _apiClient.post(ApiConstants.stuffToDo, data: data);
      if (response.statusCode == 201 || response.statusCode == 200) {
        return StuffToDoModel.fromJson(response.data['data']);
      }
      throw Exception('Failed to create item');
    } catch (e) {
      rethrow;
    }
  }

  Future<StuffToDoModel> updateItem(String id, Map<String, dynamic> data) async {
    try {
      final response = await _apiClient.patch('${ApiConstants.stuffToDo}/$id', data: data);
      if (response.statusCode == 200) {
        return StuffToDoModel.fromJson(response.data['data']);
      }
      throw Exception('Failed to update item');
    } catch (e) {
      rethrow;
    }
  }

  Future<void> deleteItem(String id) async {
    try {
      await _apiClient.delete('${ApiConstants.stuffToDo}/$id');
    } catch (e) {
      rethrow;
    }
  }
}
