import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import '../../core/constants/app_constants.dart';
import '../../core/providers/app_providers.dart';

final dioProvider = Provider<Dio>((ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: AppConstants.apiBaseUrl,
      connectTimeout: AppConstants.apiTimeout,
      receiveTimeout: AppConstants.apiTimeout,
      sendTimeout: AppConstants.apiTimeout,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ),
  );

  dio.interceptors.add(
    PrettyDioLogger(
      requestHeader: true,
      requestBody: true,
      responseHeader: true,
      responseBody: true,
      error: true,
      compact: true,
    ),
  );

  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) async {
        final prefs = ref.read(sharedPreferencesProvider);
        final accessToken = prefs.getString('access_token');
        if (accessToken != null) {
          options.headers['Authorization'] = 'Bearer $accessToken';
        }
        return handler.next(options);
      },
      onError: (error, handler) async {
        if (error.response?.statusCode == 401) {
          final prefs = ref.read(sharedPreferencesProvider);
          final refreshToken = prefs.getString('refresh_token');
          if (refreshToken != null) {
            try {
              final dio = Dio(
                BaseOptions(
                  baseUrl: AppConstants.apiBaseUrl,
                  connectTimeout: AppConstants.apiTimeout,
                ),
              );
              final response = await dio.post(
                '/auth/refresh/',
                data: {'refresh': refreshToken},
              );
              final newAccessToken = response.data['access'];
              final newRefreshToken = response.data['refresh'];
              await prefs.setString('access_token', newAccessToken);
              await prefs.setString('refresh_token', newRefreshToken);
              error.requestOptions.headers['Authorization'] = 'Bearer $newAccessToken';
              final retryResponse = await dio.fetch(error.requestOptions);
              return handler.resolve(retryResponse);
            } catch (e) {
              await prefs.clear();
              return handler.next(error);
            }
          }
        }
        return handler.next(error);
      },
    ),
  );

  return dio;
});