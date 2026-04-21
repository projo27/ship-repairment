
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get_it/get_it.dart';
import 'package:myapp/core/network/network_info.dart';
import 'package:myapp/core/sync/sync_service.dart';
import 'package:myapp/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:myapp/features/auth/data/datasources/auth_local_data_source_impl.dart';
import 'package:myapp/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:myapp/features/auth/data/datasources/auth_remote_data_source_impl.dart';
import 'package:myapp/features/auth/domain/auth_repository.dart';
import 'package:myapp/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:myapp/features/auth/presentation/auth_notifier.dart';
import 'package:myapp/features/ship/data/datasources/ship_local_data_source.dart';
import 'package:myapp/features/ship/data/datasources/ship_local_data_source_impl.dart';
import 'package:myapp/features/ship/data/datasources/ship_remote_data_source.dart';
import 'package:myapp/features/ship/data/datasources/ship_remote_data_source_impl.dart';
import 'package:myapp/features/ship/domain/ship_repository.dart';
import 'package:myapp/features/ship/data/repositories/ship_repository_impl.dart';
import 'package:myapp/features/ship/presentation/ship_notifier.dart';

final sl = GetIt.instance;

void init() {
  // Core
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(Connectivity()));

  // Features
  // Auth
  sl.registerFactory(() => AuthNotifier(sl<AuthRepository>()));
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remoteDataSource: sl<AuthRemoteDataSource>(),
      localDataSource: sl<AuthLocalDataSource>(),
      networkInfo: sl<NetworkInfo>(),
    ),
  );
  sl.registerLazySingleton<AuthRemoteDataSource>(
      () => AuthRemoteDataSourceImpl());
  sl.registerLazySingleton<AuthLocalDataSource>(
      () => AuthLocalDataSourceImpl());

  // Ship
  sl.registerFactory(() => ShipNotifier(sl<ShipRepository>()));
  sl.registerLazySingleton<ShipRepository>(
    () => ShipRepositoryImpl(
      remoteDataSource: sl<ShipRemoteDataSource>(),
      localDataSource: sl<ShipLocalDataSource>(),
      networkInfo: sl<NetworkInfo>(),
    ),
  );
  sl.registerLazySingleton<ShipRemoteDataSource>(
      () => ShipRemoteDataSourceImpl());
  sl.registerLazySingleton<ShipLocalDataSource>(
      () => ShipLocalDataSourceImpl());

  // Sync
  sl.registerLazySingleton<SyncService>(
    () => SyncService(
      shipLocalDataSource: sl<ShipLocalDataSource>(),
      shipRemoteDataSource: sl<ShipRemoteDataSource>(),
      networkInfo: sl<NetworkInfo>(),
    ),
  );
}
