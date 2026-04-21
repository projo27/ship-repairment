
import 'package:myapp/features/ship/domain/repair.dart';
import 'package:myapp/features/ship/domain/ship_repository.dart';

class GetRepairs {
  final ShipRepository repository;

  GetRepairs(this.repository);

  Future<List<Repair>> call(String shipId) {
    return repository.getRepairs(shipId);
  }
}
