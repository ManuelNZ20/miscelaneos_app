import 'package:go_router/go_router.dart';

import '../../presentation/presentation.dart';

final router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) {
        return HomeScreen();
      },
    ),
    GoRoute(
      path: '/permissions',
      builder: (context, state) {
        return PermissionsScreen();
      },
    ),
    GoRoute(
      path: '/gyroscope',
      builder: (context, state) {
        return GyroscopeScreen();
      },
    ),
    GoRoute(
      path: '/accelerometer',
      builder: (context, state) {
        return AccelerometerScreen();
      },
    ),
    GoRoute(
      path: '/magnetometer',
      builder: (context, state) {
        return MagnetometerScreen();
      },
    ),
    GoRoute(
      path: '/gyroscope-ball',
      builder: (context, state) {
        return GyroscopeBallScreen();
      },
    ),
    GoRoute(
      path: '/compass',
      builder: (context, state) {
        return CompassScreen();
      },
    ),
  ],
);
