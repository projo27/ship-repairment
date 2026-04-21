
import 'package:myapp/features/ship/domain/ship.dart';
import 'package:myapp/features/ship/domain/repair.dart';

abstract class ShipLocalDataSource {
  Future<void> cacheShip(Ship ship);
  Future<void> cacheRepair(Repair repair);
  Future<List<Ship>> getAllShips();
  Future<List<Repair>> getRepairsForShip(String shipId);
}
