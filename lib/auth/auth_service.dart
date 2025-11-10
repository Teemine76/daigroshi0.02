import 'dart:async';

class AuthService {
  AuthService._();
  static final AuthService instance = AuthService._();

  final _controller = StreamController<bool>.broadcast();
  bool _isLoggedIn = false;

  Stream<bool> get authState {
    // ✅ При подключении слушателя мы сразу отправляем текущее состояние
    Future.microtask(() => _controller.add(_isLoggedIn));
    return _controller.stream;
  }

  Future<bool> login(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 500));

    if (email.isNotEmpty && password.isNotEmpty) {
      _isLoggedIn = true;
      _controller.add(true);   // ✅ уведомляем AuthGate
      return true;
    }
    return false;
  }

  Future<bool> register(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return true;
  }

  void logout() {
    _isLoggedIn = false;
    _controller.add(false);   // ✅ уведомляем AuthGate
  }
}
