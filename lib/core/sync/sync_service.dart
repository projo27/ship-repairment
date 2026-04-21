
import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:myapp/core/network/network_info.dart';
import 'package:myapp/features/ship/data/datasources/ship_local_data_source.dart';
import 'package:myapp/features/ship/data/datasources/ship_remote_data_source.dart';

class SyncService {
  final ShipLocalDataSource shipLocalDataSource;
  final ShipRemoteDataSource shipRemoteDataSource;
  final NetworkInfo networkInfo;
  StreamSubscription<List<ConnectivityResult>>? _connectivitySubscription;

  SyncService({
    required this.shipLocalDataSource,
    required this.shipRemoteDataSource,
    required this.networkInfo,
  });

  void start() {
    _connectivitySubscription = 
        Connectivity().onConnectivityChanged.listen((List<ConnectivityResult> result) {
      if (!result.contains(ConnectivityResult.none)) {
        synchronize();
      }
    });
  }

  void stop() {
    _connectivitySubscription?.cancel();
  }

  Future<void> synchronize() async {
    if (await networkInfo.isConnected) {
      final unsyncedShips = await shipLocalDataSource.getAllShips();
      for (final ship in unsyncedShips) {
        // In a real app, you would have a flag to check if the ship is synced
        await shipRemoteDataSource.registerShip(ship);
      }

      // Similarly, you would sync repairs
      // final unsyncedRepairs = await shipLocalDataSource.getRepairsForShip();
      // for (final repair in unsyncedRepairs) {
      //   await shipRemoteDataSource.addRepair(repair);
      // }
    }
  }
}
