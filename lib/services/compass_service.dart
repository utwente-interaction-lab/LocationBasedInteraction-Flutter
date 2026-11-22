import 'package:flutter_compass/flutter_compass.dart';

/// A stream with the direction the top of the phone is pointing at,
/// in degrees: 0 = north, 90 = east, 180 = south, 270 = west.

Stream<double>? watchHeading() {
  return FlutterCompass.events
      ?.where((event) => event.heading != null)
      .map((event) => event.heading!);
}
