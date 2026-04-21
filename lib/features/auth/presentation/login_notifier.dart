
import 'package:flutter/material.dart';
import 'package:myapp/features/auth/domain/auth_repository.dart';
import 'package:myapp/features/auth/domain/user.dart';

class LoginNotifier with ChangeNotifier {
  final AuthRepository authRepository;

  LoginNotifier(this.authRepository);

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<User?> login(String username, String password) async {
    _isLoading = true;
    notifyListeners();

    try {
      final user = await authRepository.login(username, password);
      _isLoading = false;
      notifyListeners();
      return user;
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      return null;
    }
  }
}
