
import 'package:myapp/features/ship/domain/ship.dart';
import 'package:myapp/features/ship/domain/repair.dart';

abstract class ShipRemoteDataSource {
  Future<void> registerShip(Ship ship);
  Future<void> addRepair(Repair repair);
  Future<List<Repair>> getRepairs(String shipId);
  Future<List<Ship>> getShips();
}
