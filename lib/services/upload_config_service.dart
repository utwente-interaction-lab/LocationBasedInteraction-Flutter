import 'dart:convert';

import 'package:file_picker/file_picker.dart';

import '../models/location_point.dart';
import 'config_file_parser.dart';

/// Lets the user pick a JSON config file from their phone and reads the location points from it.
Future<List<LocationPoint>?> pickConfigFile() async {
  final PlatformFile? file = await FilePicker.pickFile(
    type: FileType.custom,
    allowedExtensions: ['json'],
  );
  if (file == null) return null;

  final bytes = await file.readAsBytes();
  return parseConfigFile(utf8.decode(bytes));
}
