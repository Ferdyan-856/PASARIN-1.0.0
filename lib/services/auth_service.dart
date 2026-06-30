class AuthService {
  static final AuthService instance = AuthService._internal();

  AuthService._internal();

  bool isLoggedIn = false;

  void login() {
    isLoggedIn = true;
  }

  void logout() {
    isLoggedIn = false;
  }
}