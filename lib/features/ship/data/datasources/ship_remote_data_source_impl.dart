
import 'package:myapp/features/ship/data/datasources/ship_remote_data_source.dart';
import 'package:myapp/features/ship/domain/repair.dart';
import 'package:myapp/features/ship/domain/ship.dart';

class ShipRemoteDataSourceImpl implements ShipRemoteDataSource {
  @override
  Future<void> registerShip(Ship ship) async {
    // Simulate network call
    await Future.delayed(const Duration(seconds: 1));
    print('Ship registered on remote server: ${ship.name}');
  }

  @override
  Future<void> addRepair(Repair repair) async {
    await Future.delayed(const Duration(seconds: 1));
    print('Repair added on remote server for ship ${repair.shipId}');
  }

  @override
  Future<List<Repair>> getRepairs(String shipId) async {
    // Simulate network call
    await Future.delayed(const Duration(seconds: 1));
    // In a real app, you would fetch data from your API
    return [];
  }

  @override
  Future<List<Ship>> getShips() async {
    // Simulate network call
    await Future.delayed(const Duration(seconds: 1));
    // In a real app, you would fetch data from your API
    return [];
  }
}
