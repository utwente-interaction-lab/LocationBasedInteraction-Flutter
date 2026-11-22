import 'dart:convert';

import '../models/location_point.dart';

/// Turns the text of a JSON config file into a list of LocationPoint objects.

List<LocationPoint> parseConfigFile(String jsonText) {
  final Map<String, dynamic> json = jsonDecode(jsonText);
  final List<dynamic> points = json['locationPoints'];

  return points
      .map((point) => LocationPoint.fromJson(point as Map<String, dynamic>))
      .toList();
}
