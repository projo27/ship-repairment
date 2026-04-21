
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'package:myapp/features/ship/domain/ship.dart';
import 'package:myapp/features/ship/presentation/ship_notifier.dart';
import 'package:myapp/service_locator.dart';

class ShipRegistrationPage extends StatelessWidget {
  const ShipRegistrationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => sl<ShipNotifier>(),
      child: const ShipRegistrationView(),
    );
  }
}

class ShipRegistrationView extends StatefulWidget {
  const ShipRegistrationView({super.key});

  @override
  State<ShipRegistrationView> createState() => _ShipRegistrationViewState();
}

class _ShipRegistrationViewState extends State<ShipRegistrationView> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _hullNumberController = TextEditingController();
  final _yearBuiltController = TextEditingController();
  final _typeController = TextEditingController();
  final _capacityController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final shipNotifier = Provider.of<ShipNotifier>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pendaftaran Kapal'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Nama Kapal',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Nama kapal tidak boleh kosong';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16.0),
              TextFormField(
                controller: _hullNumberController,
                decoration: const InputDecoration(
                  labelText: 'Nomor Lambung',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Nomor lambung tidak boleh kosong';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16.0),
              TextFormField(
                controller: _yearBuiltController,
                decoration: const InputDecoration(
                  labelText: 'Tahun Pembuatan',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Tahun pembuatan tidak boleh kosong';
                  }
                  if (int.tryParse(value) == null) {
                    return 'Tahun pembuatan harus berupa angka';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16.0),
              TextFormField(
                controller: _typeController,
                decoration: const InputDecoration(
                  labelText: 'Tipe Kapal',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Tipe kapal tidak boleh kosong';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16.0),
              TextFormField(
                controller: _capacityController,
                decoration: const InputDecoration(
                  labelText: 'Kapasitas',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Kapasitas tidak boleh kosong';
                  }
                  if (int.tryParse(value) == null) {
                    return 'Kapasitas harus berupa angka';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24.0),
              shipNotifier.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : ElevatedButton(
                      onPressed: () async {
                        if (_formKey.currentState!.validate()) {
                          final ship = Ship(
                            name: _nameController.text,
                            hullNumber: _hullNumberController.text,
                            yearBuilt: int.parse(_yearBuiltController.text),
                            type: _typeController.text,
                            capacity: int.parse(_capacityController.text),
                          );
                          await shipNotifier.registerShip(ship);

                          if (!mounted) return;

                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Kapal berhasil didaftarkan!'),
                              backgroundColor: Colors.green,
                            ),
                          );
                          context.go('/ship_repair');
                        }
                      },
                      child: const Text('Daftarkan Kapal'),
                    ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _hullNumberController.dispose();
    _yearBuiltController.dispose();
    _typeController.dispose();
    _capacityController.dispose();
    super.dispose();
  }
}
