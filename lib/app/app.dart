import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../config/config.dart';
import '../presentation/providers/providers.dart';

class MiscelaneosApp extends ConsumerStatefulWidget {
  const MiscelaneosApp({super.key});

  @override
  MiscelaneosAppState createState() => MiscelaneosAppState();
}

class MiscelaneosAppState extends ConsumerState<MiscelaneosApp>
    with WidgetsBindingObserver {
  // Crear el observador
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    log('State: $state');
    /* 
    Estados principales
    * resumed: paso del background a foreground, de un segundo plato a primer plano.
    * inactive: ya no en foco, not focus, esta en primer plano
    * paused: se mando a segundo plano al background
    * detached: la aplicación fue destruida
     */
    ref.read(appStateProvider.notifier).state = state;
    if (state == AppLifecycleState.resumed) {
      ref.read(permissionsProvider.notifier).checkPermissions();
    }
    super.didChangeAppLifecycleState(state);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      theme: AppTheme().getTheme(),
      routerConfig: router,
      debugShowCheckedModeBanner: false,
    );
  }
}
