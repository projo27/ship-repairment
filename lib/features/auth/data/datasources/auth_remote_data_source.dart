
import 'package:myapp/features/auth/domain/user.dart';

abstract class AuthRemoteDataSource {
  Future<User> login(String username, String password);
}
