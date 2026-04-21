
import 'package:myapp/core/network/network_info.dart';
import 'package:myapp/features/ship/data/datasources/ship_local_data_source.dart';
import 'package:myapp/features/ship/data/datasources/ship_remote_data_source.dart';
import 'package:myapp/features/ship/domain/repair.dart';
import 'package:myapp/features/ship/domain/ship.dart';
import 'package:myapp/features/ship/domain/ship_repository.dart';

class ShipRepositoryImpl implements ShipRepository {
  final ShipRemoteDataSource remoteDataSource;
  final ShipLocalDataSource localDataSource;
  final NetworkInfo networkInfo;

  ShipRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
  });

  @override
  Future<void> registerShip(Ship ship) async {
    if (await networkInfo.isConnected) {
      await remoteDataSource.registerShip(ship);
    }
    await localDataSource.cacheShip(ship);
  }

  @override
  Future<void> addRepair(Repair repair) async {
    if (await networkInfo.isConnected) {
      await remoteDataSource.addRepair(repair);
    }
    await localDataSource.cacheRepair(repair);
  }

  @override
  Future<List<Repair>> getRepairs(String shipId) async {
    if (await networkInfo.isConnected) {
      final remoteRepairs = await remoteDataSource.getRepairs(shipId);
      // In a real app, you'd update the local cache with the remote data here.
      return remoteRepairs;
    } else {
      return await localDataSource.getRepairsForShip(shipId);
    }
  }

  @override
  Future<List<Ship>> getShips() async {
    if (await networkInfo.isConnected) {
      final remoteShips = await remoteDataSource.getShips();
      // In a real app, you'd update the local cache with the remote data here.
      return remoteShips;
    } else {
      return await localDataSource.getAllShips();
    }
  }
}
