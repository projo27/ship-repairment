
import 'package:myapp/features/ship/domain/ship.dart';
import 'package:myapp/features/ship/domain/ship_repository.dart';

class RegisterShip {
  final ShipRepository repository;

  RegisterShip(this.repository);

  Future<void> call(Ship ship) {
    return repository.registerShip(ship);
  }
}
