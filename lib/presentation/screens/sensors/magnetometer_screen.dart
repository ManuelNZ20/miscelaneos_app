import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:miscelaneos_app/presentation/providers/providers.dart';

class MagnetometerScreen extends ConsumerWidget {
  const MagnetometerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final magnetometer$ = ref.watch(magnetometerProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text('MagnetometerScreen'),
      ),
      body: Center(
        child: magnetometer$.when(
          data: (data) {
            return Text(data.toString());
          },
          error: (error, stackTrace) => Text('Error: $error'),
          loading: () => SizedBox(
            width: 200,
            height: 200,
            child: CircularProgressIndicator(),
          ),
        ),
      ),
    );
  }
}
