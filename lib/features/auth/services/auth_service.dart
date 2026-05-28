import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:impr0ve_project_app/core/constants/api_constants.dart';
import 'package:impr0ve_project_app/core/services/api_client.dart';
import 'package:impr0ve_project_app/core/storage/secure_storage.dart';
import 'package:impr0ve_project_app/shared/models/user_model.dart';

class AuthService {
  final ApiClient _apiClient;

  AuthService(this._apiClient);

  Future<UserModel?> login(String email, String password) async {
    try {
      print('🔐 Attempting login for: $email');
      final response = await _apiClient.post(ApiConstants.login, data: {
        'email': email,
        'password': password,
        'rememberMe': true,
      });

      if (response.statusCode == 200) {
        final data = response.data['data'];
        final accessToken = data['accessToken'];
        final refreshToken = data['refreshToken'];
        final user = UserModel.fromJson(data['user']);

        await SecureStorage.saveAccessToken(accessToken);
        await SecureStorage.saveRefreshToken(refreshToken);
        await SecureStorage.saveUserData(jsonEncode(user.toJson()));

        print('✅ Login successful for: $email');
        return user;
      } else {
        print('⚠️ Login returned status ${response.statusCode}');
      }
    } on DioException catch (e) {
      final errorMsg = e.response?.data?.toString() ?? e.message ?? 'Unknown error';
      print('❌ Login error [${ e.type}]: $errorMsg');
      rethrow;
    } catch (e) {
      print('❌ Login unexpected error: $e');
      rethrow;
    }
    return null;
  }

  Future<UserModel?> register(String username, String email, String password) async {
    try {
      print('📝 Attempting registration for: $email (username: $username)');
      final response = await _apiClient.post(ApiConstants.register, data: {
        'username': username,
        'email': email,
        'password': password,
      });

      if (response.statusCode == 200) {
        final data = response.data['data'];
        final accessToken = data['accessToken'];
        final refreshToken = data['refreshToken'];
        final user = UserModel.fromJson(data['user']);

        await SecureStorage.saveAccessToken(accessToken);
        await SecureStorage.saveRefreshToken(refreshToken);
        await SecureStorage.saveUserData(jsonEncode(user.toJson()));

        print('✅ Registration successful for: $email');
        return user;
      } else {
        print('⚠️ Registration returned status ${response.statusCode}');
      }
    } on DioException catch (e) {
      final errorMsg = e.response?.data?.toString() ?? e.message ?? 'Unknown error';
      print('❌ Register error [${e.type}]: $errorMsg');
      rethrow;
    } catch (e) {
      print('❌ Register unexpected error: $e');
      rethrow;
    }
    return null;
  }

  Future<void> logout() async {
    try {
      await _apiClient.post(ApiConstants.logout);
    } catch (e) {
      print('Logout error: $e');
    } finally {
      await SecureStorage.clearAll();
    }
  }

  Future<UserModel?> getCurrentUser() async {
    final userDataJson = await SecureStorage.getUserData();
    if (userDataJson != null) {
      return UserModel.fromJson(jsonDecode(userDataJson));
    }
    return null;
  }
}
