import 'package:flutter/services.dart';

import '../models/location_point.dart';
import 'config_file_parser.dart';

/// Path of the config file that is built into the app.
const String builtinConfigPath = 'assets/config/location_points.json';

/// Loads the location points from the config file in the assets folder.
Future<List<LocationPoint>> loadBuiltinLocationPoints() async {
  final String jsonText = await rootBundle.loadString(builtinConfigPath);
  return parseConfigFile(jsonText);
}
