
import 'package:myapp/features/ship/domain/repair.dart';
import 'package:myapp/features/ship/domain/ship.dart';

abstract class ShipRepository {
  Future<void> registerShip(Ship ship);
  Future<void> addRepair(Repair repair);
  Future<List<Repair>> getRepairs(String shipId);
  Future<List<Ship>> getShips();
}
