import 'dart:math';
import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';

class FireWorkAnimationView extends StatefulWidget {
  const FireWorkAnimationView({super.key});

  @override
  State<FireWorkAnimationView> createState() => _FireWorkAnimationViewState();
}

class _FireWorkAnimationViewState extends State<FireWorkAnimationView> {
  late ConfettiController _controllerTopCenter;

  @override
  void initState() {
    _controllerTopCenter =
        ConfettiController(duration: const Duration(seconds: 3));
    _controllerTopCenter.play();
    super.initState();
  }

  @override
  void dispose() {
    _controllerTopCenter.dispose();
    super.dispose();
  }

  /// A custom Path to paint stars.
  Path drawStar(Size size) {
    // Method to convert degrees to radians
    double degToRad(double deg) => deg * (pi / 180.0);

    const numberOfPoints = 5;
    final halfWidth = size.width / 2;
    final externalRadius = halfWidth;
    final internalRadius = halfWidth / 2.5;
    final degreesPerStep = degToRad(360 / numberOfPoints);
    final halfDegreesPerStep = degreesPerStep / 2;
    final path = Path();
    final fullAngle = degToRad(360);
    path.moveTo(size.width, halfWidth);

    for (double step = 0; step < fullAngle; step += degreesPerStep) {
      path.lineTo(halfWidth + externalRadius * cos(step),
          halfWidth + externalRadius * sin(step));
      path.lineTo(halfWidth + internalRadius * cos(step + halfDegreesPerStep),
          halfWidth + internalRadius * sin(step + halfDegreesPerStep));
    }
    path.close();
    return path;
  }

  @override
  Widget build(BuildContext context) {
    return Align(
        alignment: Alignment.topCenter,
        child: ConfettiWidget(
          confettiController: _controllerTopCenter,
          blastDirectionality: BlastDirectionality.directional,
          blastDirection: pi / 3,
          maxBlastForce: 1,
          // set a lower max blast force
          minBlastForce: 0.2,
          // set a lower min blast force
          emissionFrequency: 0.1,
          numberOfParticles: 20,
          // a lot of particles at once
          gravity: 0.4,
        ));
  }
}
