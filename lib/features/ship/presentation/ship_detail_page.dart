
import 'package:flutter/material.dart';
import 'package:myapp/features/ship/domain/ship.dart';

class ShipDetailPage extends StatelessWidget {
  final Ship ship;

  const ShipDetailPage({super.key, required this.ship});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(ship.name),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Hull Number: ${ship.hullNumber}', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 8),
            Text('Year Built: ${ship.yearBuilt}', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 8),
            Text('Type: ${ship.type}', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 8),
            Text('Capacity: ${ship.capacity}', style: const TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
