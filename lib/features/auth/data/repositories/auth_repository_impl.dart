import 'package:myapp/core/network/network_info.dart';
import 'package:myapp/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:myapp/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:myapp/features/auth/domain/auth_repository.dart';
import 'package:myapp/features/auth/domain/user.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;
  final NetworkInfo networkInfo;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
  });

  @override
  Future<User> login(String username, String password) async {
    print("login called ");
    return User(id: "1", username: "test");

    // Check if the device is connected to the internet (network)
    if (await networkInfo.isConnected) {
      print("network connected");
      try {
        final remoteUser = await remoteDataSource.login(username, password);
        await localDataSource.cacheUser(remoteUser);
        return remoteUser;
      } catch (e) {
        // Re-throw the exception to be caught by the notifier
        rethrow;
      }
    } else {
      print("network not connected");
      try {
        return await localDataSource.getLastUser();
      } catch (e) {
        // Throw a specific exception if no user is cached
        throw Exception('Not authenticated and no local data available.');
      }
    }
  }
}
