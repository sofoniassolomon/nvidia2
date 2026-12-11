import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../domain/models/user.dart';
import '../../domain/models/auth_response.dart';

class AuthRepository {
  final Dio _dio;
  final FlutterSecureStorage _secureStorage;

  AuthRepository({
    required Dio dio,
    required FlutterSecureStorage secureStorage,
  })  : _dio = dio,
        _secureStorage = secureStorage;

  Future<AuthResponse> login({
    required String username,
    required String password,
  }) async {
    final response = await _dio.post(
      '/auth/login/',
      data: {'username': username, 'password': password},
    );
    return AuthResponse.fromJson(response.data);
  }

  Future<AuthResponse> register({
    required String username,
    required String email,
    required String password,
    required String passwordConfirm,
    required String firstName,
    required String lastName,
    required String role,
    String? phone,
  }) async {
    final response = await _dio.post(
      '/auth/register/',
      data: {
        'username': username,
        'email': email,
        'password': password,
        'password_confirm': passwordConfirm,
        'first_name': firstName,
        'last_name': lastName,
        'role': role,
        'phone': phone,
      },
    );
    return AuthResponse.fromJson(response.data);
  }

  Future<AuthResponse> refreshToken(String refreshToken) async {
    final response = await _dio.post(
      '/auth/refresh/',
      data: {'refresh': refreshToken},
    );
    return AuthResponse.fromJson(response.data);
  }

  Future<void> logout() async {
    try {
      await _dio.post('/auth/logout/', data: {'refresh': await _secureStorage.read(key: 'refresh_token')});
    } catch (e) {
      // Ignore logout errors
    }
  }

  Future<User> getProfile() async {
    final response = await _dio.get('/auth/me/');
    return User.fromJson(response.data);
  }

  Future<User> updateProfile(Map<String, dynamic> data) async {
    final response = await _dio.patch('/auth/me/', data: data);
    return User.fromJson(response.data);
  }
}