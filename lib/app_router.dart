import 'package:go_router/go_router.dart';
import 'package:myapp/features/auth/presentation/login_page.dart';
import 'package:myapp/features/ship/domain/ship.dart';
import 'package:myapp/features/ship/presentation/ship_detail_page.dart';
import 'package:myapp/features/ship/presentation/ship_page.dart';
import 'package:myapp/features/ship/presentation/ship_registration_page.dart';

final GoRouter router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const LoginPage(),
    ),
    GoRoute(
      path: '/ships',
      builder: (context, state) => const ShipPage(),
    ),
    GoRoute(
      path: '/ship_registration',
      builder: (context, state) => const ShipRegistrationPage(),
    ),
    GoRoute(
      path: '/ship_detail',
      builder: (context, state) {
        final ship = state.extra as Ship;
        return ShipDetailPage(ship: ship);
      },
    ),
  ],
);
