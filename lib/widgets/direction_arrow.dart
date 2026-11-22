import 'dart:math';

import 'package:material_ui/material_ui.dart';

/// A big arrow that points in a direction.
class DirectionArrow extends StatelessWidget {
  const DirectionArrow({super.key, required this.angleInDegrees});

  final double angleInDegrees;

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      // Transform.rotate expects radians, so convert the degrees.
      angle: angleInDegrees * pi / 180,
      child: Icon(
        Icons.arrow_upward,
        size: 220,
        color: Theme.of(context).colorScheme.primary,
      ),
    );
  }
}
