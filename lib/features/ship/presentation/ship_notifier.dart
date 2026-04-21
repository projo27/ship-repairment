
import 'package:flutter/material.dart';
import 'package:myapp/features/ship/domain/ship.dart';
import 'package:myapp/features/ship/domain/ship_repository.dart';

class ShipNotifier with ChangeNotifier {
  final ShipRepository shipRepository;
  bool _isLoading = false;
  List<Ship> _ships = [];
  Ship? _selectedShip;

  ShipNotifier(this.shipRepository);

  bool get isLoading => _isLoading;
  List<Ship> get ships => _ships;
  Ship? get selectedShip => _selectedShip;

  Future<void> registerShip(Ship ship) async {
    _isLoading = true;
    notifyListeners();
    await shipRepository.registerShip(ship);
    _isLoading = false;
    notifyListeners();
  }

  Future<void> getShips() async {
    _isLoading = true;
    notifyListeners();
    _ships = await shipRepository.getShips();
    _isLoading = false;
    notifyListeners();
  }

  void selectShip(Ship ship) {
    _selectedShip = ship;
    notifyListeners();
  }
}
