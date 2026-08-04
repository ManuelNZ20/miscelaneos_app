import 'dart:math' show pi;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:miscelaneos_app/presentation/screens/screens.dart';
import 'package:miscelaneos_app/presentation/providers/providers.dart';

class CompassScreen extends ConsumerWidget {
  const CompassScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locationGranted = ref.watch(permissionsProvider).locationGranted;
    final compassHeading$ = ref.watch(compassProvider);

    if (!locationGranted) {
      return AskLocationScreen();
    }

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        title: Text(
          'Brújula',
          style: TextStyle(
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.black,
      ),
      body: Center(
        child: compassHeading$.when(
          data: (heading) => Compass(heading: heading ?? 0),
          error: (error, stackTrace) => Text(
            'Error $error',
            style: TextStyle(
              color: Colors.white,
            ),
          ),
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

class Compass extends StatefulWidget {
  const Compass({
    super.key,
    required this.heading,
  });
  final double heading;

  @override
  State<Compass> createState() => _CompassState();
}

class _CompassState extends State<Compass> {
  double prevValue = 0.0;
  double turns = 0;

  double getTurns() {
    double? direction = widget.heading;
    direction = (direction < 0) ? (360 + direction) : direction;

    double diff = direction - prevValue;
    if (diff.abs() > 180) {
      if (prevValue > direction) {
        diff = 360 - (direction - prevValue).abs();
      } else {
        diff = 360 - (prevValue - direction).abs();
        diff = diff * -1;
      }
    }

    turns += (diff / 360);
    prevValue = direction;

    return turns * -1;
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Text(
        //   '${widget.heading.ceil()}',
        //   style: TextStyle(color: Colors.white),
        // ),
        SizedBox(height: 20),
        Stack(
          alignment: Alignment.center,
          children: [
            // Image.asset(
            //   'assets/images/compass/quadrant-1.png',
            //   // width: 330,
            //   // height: 330,
            // ),
            // Transform.rotate(
            //   angle: (heading * (pi / 180) * -1),
            //   child: Image.asset(
            //     'assets/images/compass/needle-1.png',
            //     width: 200,
            //     height: 200,
            //   ),
            // ),

            // AnimatedRotation(
            //   curve: Curves.easeOut,
            //   turns: getTurns(),
            //   duration: Duration(seconds: 1),
            //   child: Image.asset(
            //     'assets/images/compass/needle-1.png',
            //     // width: 200,
            //     // height: 200,
            //   ),
            // ),

            AnimatedRotation(
              curve: Curves.easeOut,
              turns: getTurns(),
              duration: Duration(seconds: 1),
              child: Image.asset(
                'assets/images/compass/quadrant-1.png',
                // width: 200,
                // height: 200,
              ),
            ),

            Image.asset(
              'assets/images/compass/needle-1.png',
            ),
          ],
        ),
      ],
    );
  }
}
