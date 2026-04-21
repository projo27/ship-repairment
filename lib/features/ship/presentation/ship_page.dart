import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'ship_notifier.dart';

class ShipPage extends StatefulWidget {
  const ShipPage({super.key});

  @override
  State<ShipPage> createState() => _ShipPageState();
}

class _ShipPageState extends State<ShipPage> {
  @override
  void initState() {
    super.initState();
    // Panggil getShips() saat halaman dimuat
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ShipNotifier>().getShips();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Kapal')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Pencarian
            TextField(
              decoration: InputDecoration(
                hintText: 'Cari kapal...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
              onChanged: (value) {
                // Implementasi pencarian
              },
            ),
            const SizedBox(height: 16.0),
            // Tombol Tambah Kapal
            ElevatedButton.icon(
              onPressed: () {
                context.go('/ship_registration');
              },
              icon: const Icon(Icons.add),
              label: const Text('Tambah Kapal'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
            ),
            const SizedBox(height: 16.0),
            // Daftar Kapal
            Expanded(
              child: Consumer<ShipNotifier>(
                builder: (context, notifier, child) {
                  if (notifier.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (notifier.ships.isEmpty) {
                    return const Center(
                      child: Text('Tidak ada kapal terdaftar.'),
                    );
                  }

                  return ListView.builder(
                    itemCount: notifier.ships.length,
                    itemBuilder: (context, index) {
                      final ship = notifier.ships[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 8.0),
                        child: ListTile(
                          title: Text(ship.name),
                          subtitle: Text('Kode: ${ship.hullNumber}'),
                          trailing: const Icon(Icons.arrow_forward_ios),
                          onTap: () {
                            context.go('/ship_detail', extra: ship);
                          },
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
