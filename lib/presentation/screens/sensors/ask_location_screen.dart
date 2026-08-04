import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:miscelaneos_app/presentation/providers/providers.dart';

class AskLocationScreen extends ConsumerWidget {
  const AskLocationScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
        appBar: AppBar(
          title: Text('Permiso Requerido'),
        ),
        body: Center(
          child: FilledButton(
            onPressed: () {
              ref.read(permissionsProvider.notifier).requestLocation();
            },
            child: Text('Localización necesaria'),
          ),
        ));
  }
}
