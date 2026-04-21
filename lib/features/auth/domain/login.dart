
import 'package:myapp/features/auth/domain/auth_repository.dart';
import 'package:myapp/features/auth/domain/user.dart';

class Login {
  final AuthRepository repository;

  Login(this.repository);

  Future<User> call(String username, String password) {
    return repository.login(username, password);
  }
}
