
import 'package:myapp/features/ship/domain/repair.dart';
import 'package:myapp/features/ship/domain/ship_repository.dart';

class AddRepair {
  final ShipRepository repository;

  AddRepair(this.repository);

  Future<void> call(Repair repair) {
    return repository.addRepair(repair);
  }
}
