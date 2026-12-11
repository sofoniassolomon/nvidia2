import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../data/repositories/auth_repository.dart';
import '../../domain/models/user.dart';

part 'auth_provider.freezed.dart';

@freezed
class AuthState with _$AuthState {
  const factory AuthState.authenticated({
    required User user,
    required String accessToken,
    required String refreshToken,
  }) = _Authenticated;

  const factory AuthState.unauthenticated() = _Unauthenticated;

  const factory AuthState.loading() = _Loading;

  const factory AuthState.error(String message) = _Error;
}

extension AuthStateX on AuthState {
  bool get isAuthenticated => when(
    authenticated: (_, __, ___) => true,
    unauthenticated: () => false,
    loading: () => false,
    error: (_) => false,
  );

  bool get isOnboardingComplete => when(
    authenticated: (user, _, __) => user.onboardingComplete,
    unauthenticated: () => false,
    loading: () => false,
    error: (_) => false,
  );

  User? get user => when(
    authenticated: (user, _, __) => user,
    unauthenticated: () => null,
    loading: () => null,
    error: (_) => null,
  );

  String? get accessToken => when(
    authenticated: (_, accessToken, _) => accessToken,
    unauthenticated: () => null,
    loading: () => null,
    error: (_) => null,
  );
}

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(
    dio: ref.read(dioProvider),
    secureStorage: ref.read(secureStorageProvider),
  );
});

final authStateProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(
    repository: ref.read(authRepositoryProvider),
    secureStorage: ref.read(secureStorageProvider),
  );
});

class AuthNotifier extends StateNotifier<AuthState> {
  final AuthRepository _repository;
  final FlutterSecureStorage _secureStorage;

  AuthNotifier({
    required AuthRepository repository,
    required FlutterSecureStorage secureStorage,
  })  : _repository = repository,
        _secureStorage = secureStorage,
        super(const AuthState.loading()) {
    _initAuth();
  }

  Future<void> _initAuth() async {
    try {
      final accessToken = await _secureStorage.read(key: 'access_token');
      final refreshToken = await _secureStorage.read(key: 'refresh_token');
      final userJson = await _secureStorage.read(key: 'user_data');

      if (accessToken != null && refreshToken != null && userJson != null) {
        final user = User.fromJson(userJson);
        state = AuthState.authenticated(
          user: user,
          accessToken: accessToken,
          refreshToken: refreshToken,
        );
      } else {
        state = const AuthState.unauthenticated();
      }
    } catch (e) {
      state = const AuthState.unauthenticated();
    }
  }

  Future<void> login({
    required String username,
    required String password,
  }) async {
    state = const AuthState.loading();
    try {
      final response = await _repository.login(username: username, password: password);
      await _saveAuthData(response.user, response.accessToken, response.refreshToken);
      state = AuthState.authenticated(
        user: response.user,
        accessToken: response.accessToken,
        refreshToken: response.refreshToken,
      );
    } catch (e) {
      state = AuthState.error(e.toString());
      rethrow;
    }
  }

  Future<void> register({
    required String username,
    required String email,
    required String password,
    required String passwordConfirm,
    required String firstName,
    required String lastName,
    String role = 'patient',
    String? phone,
  }) async {
    state = const AuthState.loading();
    try {
      final response = await _repository.register(
        username: username,
        email: email,
        password: password,
        passwordConfirm: passwordConfirm,
        firstName: firstName,
        lastName: lastName,
        role: role,
        phone: phone,
      );
      await _saveAuthData(response.user, response.accessToken, response.refreshToken);
      state = AuthState.authenticated(
        user: response.user,
        accessToken: response.accessToken,
        refreshToken: response.refreshToken,
      );
    } catch (e) {
      state = AuthState.error(e.toString());
      rethrow;
    }
  }

  Future<void> logout() async {
    await _secureStorage.deleteAll();
    state = const AuthState.unauthenticated();
  }

  Future<void> refreshToken() async {
    final currentState = state;
    final refreshToken = currentState.when(
      authenticated: (_, __, refresh) => refresh,
      unauthenticated: () => null,
      loading: () => null,
      error: (_) => null,
    );

    if (refreshToken == null) {
      await logout();
      return;
    }

    try {
      final response = await _repository.refreshToken(refreshToken);
      await _saveAuthData(response.user, response.accessToken, response.refreshToken);
      state = AuthState.authenticated(
        user: response.user,
        accessToken: response.accessToken,
        refreshToken: response.refreshToken,
      );
    } catch (e) {
      await logout();
    }
  }

  Future<void> _saveAuthData(User user, String accessToken, String refreshToken) async {
    await Future.wait([
      _secureStorage.write(key: 'access_token', value: accessToken),
      _secureStorage.write(key: 'refresh_token', value: refreshToken),
      _secureStorage.write(key: 'user_data', value: user.toJson()),
    ]);
  }

  Future<void> updateProfile(User updatedUser) async {
    final currentState = state;
    currentState.when(
      authenticated: (_, accessToken, refreshToken) async {
        await _secureStorage.write(key: 'user_data', value: updatedUser.toJson());
        state = AuthState.authenticated(
          user: updatedUser,
          accessToken: accessToken,
          refreshToken: refreshToken,
        );
      },
      unauthenticated: () {},
      loading: () {},
      error: (_) {},
    );
  }
}