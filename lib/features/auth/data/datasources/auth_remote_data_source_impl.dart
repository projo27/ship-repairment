
import 'package:myapp/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:myapp/features/auth/domain/user.dart';

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  @override
  Future<User> login(String username, String password) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    if (username == 'test' && password == 'test') {
      return const User(id: '1', username: 'test');
    } else {
      throw Exception('Invalid credentials');
    }
  }
}
