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
  ],
);
