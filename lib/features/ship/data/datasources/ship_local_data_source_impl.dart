
import 'package:myapp/features/ship/data/datasources/ship_local_data_source.dart';
import 'package:myapp/features/ship/domain/repair.dart';
import 'package:myapp/features/ship/domain/ship.dart';

class ShipLocalDataSourceImpl implements ShipLocalDataSource {
  final List<Ship> _shipCache = [];
  final List<Repair> _repairCache = [];

  @override
  Future<void> cacheShip(Ship ship) async {
    _shipCache.add(ship);
  }

  @override
  Future<void> cacheRepair(Repair repair) async {
    _repairCache.add(repair);
  }

  @override
  Future<List<Ship>> getAllShips() async {
    return _shipCache;
  }

  @override
  Future<List<Repair>> getRepairsForShip(String shipId) async {
    return _repairCache.where((repair) => repair.shipId == shipId).toList();
  }
}
