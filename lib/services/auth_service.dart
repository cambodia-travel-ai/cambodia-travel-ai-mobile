import 'package:cambodia_travel_ai_mobile/core/constants/api_constants.dart';
import 'package:cambodia_travel_ai_mobile/core/network/api_client.dart';
import 'package:cambodia_travel_ai_mobile/models/user.dart';
import 'package:cambodia_travel_ai_mobile/services/token_storage.dart';

class AuthResult {
  final User user;
  final String token;

  const AuthResult({required this.user, required this.token});
}

class AuthService {
  AuthService._();

  static final AuthService instance = AuthService._();
  final TokenStorage _storage = TokenStorage.instance;

  Future<AuthResult> login({
    required String email,
    required String password,
  }) async {
    if (ApiConstants.useMockAuth) {
      await Future.delayed(const Duration(milliseconds: 700));
      final normalizedEmail = email.trim().toLowerCase();
      final namePart = normalizedEmail.split('@').first;
      final displayName = namePart.isNotEmpty
          ? namePart[0].toUpperCase() + namePart.substring(1)
          : 'Traveler';

      final user = User(
        id: '1',
        name: displayName,
        email: normalizedEmail,
      );
      const token = 'mock_laravel_sanctum_token';
      await _storage.saveToken(token);
      await _storage.saveUser(user);
      return AuthResult(user: user, token: token);
    }

    final response = await ApiClient.post(
      ApiConstants.loginEndpoint,
      data: {
        'email': email.trim(),
        'password': password,
      },
    );

    _throwIfErrorPayload(response.data);

    final token = _extractToken(response.data);
    if (token.isEmpty) {
      throw ApiException(
        message: _extractMessage(response.data) ??
            'Invalid email or password.',
      );
    }
    await _storage.saveToken(token);

    var user = _extractUser(response.data);
    user ??= await getAuthenticatedUser();
    if (user == null) {
      await _storage.clearSession();
      throw const ApiException(
        message: 'Unable to load your account profile. Please try again.',
      );
    }

    await _storage.saveUser(user);
    return AuthResult(user: user, token: token);
  }

  Future<AuthResult> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
  }) async {
    if (ApiConstants.useMockAuth) {
      await Future.delayed(const Duration(milliseconds: 800));
      final user = User(
        id: '1',
        name: name.trim(),
        email: email.trim().toLowerCase(),
      );
      const token = 'mock_laravel_sanctum_token';
      await _storage.saveToken(token);
      await _storage.saveUser(user);
      return AuthResult(user: user, token: token);
    }

    final response = await ApiClient.post(
      ApiConstants.registerEndpoint,
      data: {
        'name': name.trim(),
        'email': email.trim(),
        'password': password,
        'password_confirmation': passwordConfirmation,
      },
    );

    _throwIfErrorPayload(response.data);

    final token = _extractToken(response.data);
    if (token.isEmpty) {
      throw ApiException(
        message: _extractMessage(response.data) ??
            'Unable to create account. Please check your details.',
      );
    }
    await _storage.saveToken(token);

    var user = _extractUser(response.data);
    user ??= await getAuthenticatedUser();
    if (user == null) {
      await _storage.clearSession();
      throw const ApiException(
        message: 'Account created, but unable to load profile. Please sign in.',
      );
    }

    await _storage.saveUser(user);
    return AuthResult(user: user, token: token);
  }

  Future<String> forgotPassword({required String email}) async {
    if (ApiConstants.useMockAuth) {
      await Future.delayed(const Duration(milliseconds: 700));
      return 'Password reset instructions sent to ${email.trim()}.';
    }

    final response = await ApiClient.post(
      ApiConstants.forgotPasswordEndpoint,
      data: {'email': email.trim()},
    );

    _throwIfErrorPayload(response.data);

    final message = _extractMessage(response.data) ?? '';
    if (message.toLowerCase().contains('could not be found')) {
      throw const ApiException(
        message: 'Password reset is not available yet on the server.',
      );
    }

    return message.isNotEmpty
        ? message
        : 'Password reset instructions have been sent.';
  }

  Future<User?> getAuthenticatedUser() async {
    final token = await _storage.getToken();
    if (token == null || token.isEmpty) {
      return null;
    }

    if (ApiConstants.useMockAuth) {
      await Future.delayed(const Duration(milliseconds: 250));
      return await _storage.getUser();
    }

    try {
      final response = await ApiClient.get(ApiConstants.currentUserEndpoint);
      if (_isUnauthenticatedPayload(response.data)) {
        await _storage.clearSession();
        return null;
      }

      final user = _extractUser(response.data);
      if (user != null) {
        await _storage.saveUser(user);
        return user;
      }
      return await _storage.getUser();
    } on ApiException catch (e) {
      if (e.statusCode == 401) {
        await _storage.clearSession();
        return null;
      }
      return await _storage.getUser();
    } catch (_) {
      return await _storage.getUser();
    }
  }

  Future<User> updateProfile({
    required String name,
    String? email,
  }) async {
    if (ApiConstants.useMockAuth) {
      await Future.delayed(const Duration(milliseconds: 600));
      final existing = await _storage.getUser();
      final updated = User(
        id: existing?.id ?? '1',
        name: name.trim(),
        email: (email != null && email.trim().isNotEmpty)
            ? email.trim().toLowerCase()
            : (existing?.email ?? 'traveler@cambodiatravel.ai'),
        avatarUrl: existing?.avatarUrl,
      );
      await _storage.saveUser(updated);
      return updated;
    }

    final response = await ApiClient.put(
      ApiConstants.updateProfileEndpoint,
      data: {
        'name': name.trim(),
        if (email != null && email.trim().isNotEmpty) 'email': email.trim(),
      },
    );

    _throwIfErrorPayload(response.data);

    final user = _extractUser(response.data);
    if (user == null) {
      throw const ApiException(
        message: 'Profile updated, but unable to read the updated user data.',
      );
    }
    await _storage.saveUser(user);
    return user;
  }

  Future<void> logout() async {
    try {
      if (!ApiConstants.useMockAuth) {
        final token = await _storage.getToken();
        if (token != null && token.isNotEmpty) {
          await ApiClient.post(ApiConstants.logoutEndpoint);
        }
      } else {
        await Future.delayed(const Duration(milliseconds: 300));
      }
    } catch (_) {
      // Always clear local secure session even if server logout fails.
    } finally {
      await _storage.clearSession();
    }
  }

  void _throwIfErrorPayload(dynamic raw) {
    if (raw is! Map<String, dynamic>) return;
    final errors = raw['errors'];
    if (errors is Map<String, dynamic> && errors.isNotEmpty) {
      final first = errors.values.first;
      if (first is List && first.isNotEmpty) {
        throw ApiException(message: first.first.toString(), errors: errors);
      }
    }
    final errorText = raw['error']?.toString();
    if (errorText != null && errorText.isNotEmpty) {
      throw ApiException(message: errorText);
    }
  }

  bool _isUnauthenticatedPayload(dynamic raw) {
    if (raw is! Map<String, dynamic>) return false;
    final error = raw['error']?.toString().toLowerCase() ?? '';
    final message = raw['message']?.toString().toLowerCase() ?? '';
    return error.contains('unauthenticated') ||
        message.contains('unauthenticated');
  }

  String? _extractMessage(dynamic raw) {
    if (raw is Map<String, dynamic>) {
      return raw['message']?.toString() ?? raw['error']?.toString();
    }
    return null;
  }

  Map<String, dynamic> _extractDataMap(dynamic raw) {
    if (raw is Map<String, dynamic>) {
      if (raw['data'] is Map<String, dynamic>) {
        return raw['data'] as Map<String, dynamic>;
      }
      return raw;
    }
    return <String, dynamic>{};
  }

  String _extractToken(dynamic raw) {
    if (raw is! Map<String, dynamic>) return '';
    final data = _extractDataMap(raw);
    final candidate = data['token'] ??
        data['access_token'] ??
        raw['token'] ??
        raw['access_token'];
    return candidate?.toString() ?? '';
  }

  User? _extractUser(dynamic raw) {
    if (raw is! Map<String, dynamic>) return null;
    final data = _extractDataMap(raw);

    if (data['user'] is Map<String, dynamic>) {
      return User.fromJson(data['user'] as Map<String, dynamic>);
    }
    if (raw['user'] is Map<String, dynamic>) {
      return User.fromJson(raw['user'] as Map<String, dynamic>);
    }
    if (data.containsKey('email') && data.containsKey('name')) {
      return User.fromJson(data);
    }
    return null;
  }
}
