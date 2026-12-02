class AuthService {
  AuthService._();

  static final AuthService instance = AuthService._();

  Future<bool> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    return true;
  }

  Future<bool> logout() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return true;
  }

  bool get isAuthenticated => true;
}
