
import 'package:flutter/material.dart';
import 'package:myapp/features/ship/domain/repair.dart';
import 'package:myapp/features/ship/domain/ship_repository.dart';

class ShipRepairNotifier with ChangeNotifier {
  final ShipRepository shipRepository;

  ShipRepairNotifier(this.shipRepository);

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  List<Repair> _repairs = [];
  List<Repair> get repairs => _repairs;

  Future<void> addRepair(Repair repair) async {
    _isLoading = true;
    notifyListeners();

    try {
      await shipRepository.addRepair(repair);
      await getRepairs(repair.shipId);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> getRepairs(String shipId) async {
    _isLoading = true;
    notifyListeners();

    try {
      _repairs = await shipRepository.getRepairs(shipId);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
