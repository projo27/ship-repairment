
import 'package:myapp/features/auth/domain/user.dart';

abstract class AuthLocalDataSource {
  Future<void> cacheUser(User user);
  Future<User> getLastUser();
}
