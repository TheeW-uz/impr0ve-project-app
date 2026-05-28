import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:impr0ve_project_app/core/config/env_config.dart';
import 'package:impr0ve_project_app/core/storage/secure_storage.dart';
import 'package:impr0ve_project_app/core/constants/api_constants.dart';

class ApiClient {
  late Dio dio;

  ApiClient() {
    final baseUrl = EnvConfig.baseUrl;
    
    dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await SecureStorage.getAccessToken();
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          return handler.next(options);
        },
        onError: (DioException e, handler) async {
          if (e.response?.statusCode == 401 && !e.requestOptions.path.contains('auth')) {
            // Attempt to refresh token
            final refreshed = await _refreshToken();
            if (refreshed) {
              // Retry the original request
              final token = await SecureStorage.getAccessToken();
              final opts = e.requestOptions;
              opts.headers['Authorization'] = 'Bearer $token';
              
              final response = await dio.fetch(opts);
              return handler.resolve(response);
            }
          }
          return handler.next(e);
        },
      ),
    );
  }

  Future<bool> _refreshToken() async {
    try {
      final refreshToken = await SecureStorage.getRefreshToken();
      if (refreshToken == null) return false;

      // Use a separate Dio instance to avoid interceptor loop
      final refreshDio = Dio(BaseOptions(baseUrl: EnvConfig.baseUrl));
      final response = await refreshDio.post(ApiConstants.refresh, data: {
        'refreshToken': refreshToken,
      });

      if (response.statusCode == 200) {
        final data = response.data['data'];
        await SecureStorage.saveAccessToken(data['accessToken']);
        await SecureStorage.saveRefreshToken(data['refreshToken']);
        return true;
      }
    } catch (e) {
      print('Refresh token failed: $e');
      await SecureStorage.clearAll();
    }
    return false;
  }

  // Common methods
  Future<Response> get(String path, {Map<String, dynamic>? queryParameters}) async => await dio.get(path, queryParameters: queryParameters);
  Future<Response> post(String path, {dynamic data}) async => await dio.post(path, data: data);
  Future<Response> patch(String path, {dynamic data}) async => await dio.patch(path, data: data);
  Future<Response> delete(String path, {dynamic data}) async => await dio.delete(path, data: data);
}

final apiClient = ApiClient();
