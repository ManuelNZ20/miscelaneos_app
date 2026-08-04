import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:miscelaneos_app/presentation/providers/providers.dart';

class AccelerometerScreen extends ConsumerWidget {
  const AccelerometerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final accelerometerGravity$ = ref.watch(accelerometerGravityProvider);
    final accelerometerUser$ = ref.watch(accelerometerUserProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text('Acelerómetro'),
      ),
      body: Center(
        child: SizedBox(
          width: MediaQuery.of(context).size.width - 10,
          height: MediaQuery.of(context).size.height - 10,
          child: GridView(
            gridDelegate:
                SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
            shrinkWrap: true,
            children: [
              accelerometerGravity$.when(
                data: (data) {
                  return _CardAccelerometer(
                    titleAccelerometer: 'Acelerometro de gravedad',
                    x: data.x,
                    y: data.y,
                    z: data.z,
                  );
                },
                error: (error, stackTrace) => Text('Error: $error'),
                loading: () => CircularProgressIndicator(),
              ),
              accelerometerUser$.when(
                data: (data) {
                  return _CardAccelerometer(
                    titleAccelerometer: 'Acelerometro de user',
                    x: data.x,
                    y: data.y,
                    z: data.z,
                  );
                },
                error: (error, stackTrace) => Text('Error: $error'),
                loading: () => CircularProgressIndicator(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CardAccelerometer extends StatelessWidget {
  final double x;
  final double y;
  final double z;
  final String titleAccelerometer;
  const _CardAccelerometer({
    super.key,
    required this.x,
    required this.y,
    required this.z,
    required this.titleAccelerometer,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.teal,
            Colors.tealAccent,
          ],
        ),
      ),
      padding: EdgeInsets.all(3),
      child: Column(
        spacing: 10,
        children: [
          Text(titleAccelerometer),
          Text('x: $x'),
          Text('y: $y'),
          Text('z: $z'),
        ],
      ),
    );
  }
}
