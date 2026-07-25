import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/providers.dart';

class PermissionsScreen extends StatelessWidget {
  const PermissionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Permisos'),
      ),
      body: _PermissionsView(),
    );
  }
}

class _PermissionsView extends ConsumerWidget {
  const _PermissionsView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final permissions = ref.watch(permissionsProvider);
    return ListView(
      children: [
        CheckboxListTile(
          value: permissions.cameraGranted,
          onChanged: (_) =>
              ref.read(permissionsProvider.notifier).requestCameraAccess(),
          secondary: Icon(Icons.camera),
          title: Text('Cámara'),
          subtitle: Text('${permissions.camera}'),
        ),
        // Galería de fotos
        SwitchListTile(
          value: permissions.photoLibraryGranted,
          secondary: Icon(Icons.photo_album_rounded),
          title: Text('Galería de fotos'),
          subtitle: Text('Galery: ${permissions.photoLibrary}'),
          onChanged: (_) =>
              ref.read(permissionsProvider.notifier).requestGalery(),
        ),
        // Localización
        SwitchListTile(
          value: permissions.locationGranted,
          secondary: Icon(Icons.approval_rounded),
          title: Text('Localización'),
          subtitle: Text('Location: ${permissions.location}'),
          onChanged: (_) =>
              ref.read(permissionsProvider.notifier).requestLocation(),
        ),
        // Sensores
        SwitchListTile(
          value: permissions.sensorsGranted,
          secondary: Icon(Icons.sensors),
          title: Text('Sensores'),
          subtitle: Text('Sensors: ${permissions.sensors}'),
          onChanged: (_) =>
              ref.read(permissionsProvider.notifier).requestSensors(),
        ),
      ],
    );
  }
}
