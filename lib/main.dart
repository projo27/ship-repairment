import 'package:flutter/material.dart';
import 'package:myapp/app_router.dart';
import 'package:myapp/features/auth/presentation/auth_notifier.dart';
import 'package:myapp/features/ship/presentation/ship_notifier.dart';
import 'package:provider/provider.dart';

import 'package:myapp/service_locator.dart' as di;

void main() {
  di.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => di.sl<AuthNotifier>(),
        ),
        ChangeNotifierProvider(
          create: (_) => di.sl<ShipNotifier>(),
        ),
      ],
      child: MaterialApp.router(
        title: 'Aplikasi Reparasi Kapal',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.blue,
          visualDensity: VisualDensity.adaptivePlatformDensity,
        ),
        routerConfig: router,
      ),
    );
  }
}
