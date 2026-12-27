import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cambodia_travel_ai_mobile/core/network/api_client.dart';
import 'package:cambodia_travel_ai_mobile/models/user.dart';
import 'package:cambodia_travel_ai_mobile/services/auth_service.dart';
import 'package:cambodia_travel_ai_mobile/services/token_storage.dart';

enum AuthStatus {
  initial,
  authenticated,
  guest,
  unauthenticated,
}

class AuthState {
  final AuthStatus status;
  final User? user;
  final bool isLoading;
  final String? errorMessage;
  final bool onboardingCompleted;

  const AuthState({
    this.status = AuthStatus.initial,
    this.user,
    this.isLoading = false,
    this.errorMessage,
    this.onboardingCompleted = false,
  });

  bool get isAuthenticated => status == AuthStatus.authenticated;
  bool get isGuest => status == AuthStatus.guest;

  AuthState copyWith({
    AuthStatus? status,
    User? user,
    bool clearUser = false,
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
    bool? onboardingCompleted,
  }) {
    return AuthState(
      status: status ?? this.status,
      user: clearUser ? null : (user ?? this.user),
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
    );
  }
}

class AuthNotifier extends StateNotifier<AuthState> {
  final AuthService _authService;
  final TokenStorage _storage;

  AuthNotifier({
    AuthService? authService,
    TokenStorage? storage,
  })  : _authService = authService ?? AuthService.instance,
        _storage = storage ?? TokenStorage.instance,
        super(const AuthState()) {
    ApiClient.setUnauthorizedHandler(_handleUnauthorized);
  }

  Future<void> _handleUnauthorized() async {
    if (state.status == AuthStatus.authenticated) {
      await _storage.clearSession();
      state = state.copyWith(
        status: AuthStatus.unauthenticated,
        clearUser: true,
        isLoading: false,
        errorMessage: 'Your session has expired. Please sign in again.',
      );
    }
  }

  Future<void> initialize() async {
    final onboardingDone = await _storage.isOnboardingCompleted();
    final user = await _authService.getAuthenticatedUser();

    if (user != null) {
      state = state.copyWith(
        status: AuthStatus.authenticated,
        user: user,
        onboardingCompleted: onboardingDone,
        clearError: true,
      );
    } else {
      state = state.copyWith(
        status: AuthStatus.unauthenticated,
        clearUser: true,
        onboardingCompleted: onboardingDone,
        clearError: true,
      );
    }
  }

  Future<void> completeOnboarding() async {
    await _storage.setOnboardingCompleted(true);
    state = state.copyWith(onboardingCompleted: true);
  }

  Future<bool> login({
    required String email,
    required String password,
  }) async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final result = await _authService.login(
        email: email,
        password: password,
      );
      state = state.copyWith(
        status: AuthStatus.authenticated,
        user: result.user,
        isLoading: false,
        clearError: true,
      );
      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      );
      return false;
    }
  }

  Future<bool> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
  }) async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final result = await _authService.register(
        name: name,
        email: email,
        password: password,
        passwordConfirmation: passwordConfirmation,
      );
      state = state.copyWith(
        status: AuthStatus.authenticated,
        user: result.user,
        isLoading: false,
        clearError: true,
      );
      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      );
      return false;
    }
  }

  Future<String?> forgotPassword({required String email}) async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final message = await _authService.forgotPassword(email: email);
      state = state.copyWith(isLoading: false, clearError: true);
      return message;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      );
      return null;
    }
  }

  void continueAsGuest() {
    state = state.copyWith(
      status: AuthStatus.guest,
      clearUser: true,
      isLoading: false,
      clearError: true,
    );
  }

  Future<bool> updateProfile({
    required String name,
    String? email,
  }) async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final updatedUser = await _authService.updateProfile(
        name: name,
        email: email,
      );
      state = state.copyWith(
        user: updatedUser,
        isLoading: false,
        clearError: true,
      );
      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      );
      return false;
    }
  }

  Future<void> logout() async {
    state = state.copyWith(isLoading: true, clearError: true);
    await _authService.logout();
    state = state.copyWith(
      status: AuthStatus.unauthenticated,
      clearUser: true,
      isLoading: false,
      clearError: true,
    );
  }

  void clearError() {
    if (state.errorMessage != null) {
      state = state.copyWith(clearError: true);
    }
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>(
  (ref) => AuthNotifier(),
);
