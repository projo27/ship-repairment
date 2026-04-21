import 'dart:convert';

import 'package:myapp/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:myapp/features/auth/domain/user.dart';
import 'package:shared_preferences/shared_preferences.dart';

const cachedUserKey = 'CACHED_USER';

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  @override
  Future<void> cacheUser(User user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(cachedUserKey, json.encode(user.toJson()));
  }

  @override
  Future<User> getLastUser() async {
    return const User(id: '1', username: 'test');

    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(cachedUserKey);
    if (jsonString != null) {
      return User.fromJson(json.decode(jsonString));
    } else {
      throw Exception('No user found in cache');
    }
  }
}
