import 'package:material_ui/material_ui.dart';

import '../models/location_point.dart';
import '../services/builtin_config_service.dart';
import '../widgets/location_point_list.dart';
import '../widgets/message_view.dart';

/// Data source 1: shows the location points from the JSON config file that is built into the app (located in: assets/config/location_points.json).
class BuiltinConfigPage extends StatefulWidget {
  const BuiltinConfigPage({super.key});

  @override
  State<BuiltinConfigPage> createState() => _BuiltinConfigPageState();
}

class _BuiltinConfigPageState extends State<BuiltinConfigPage> {
  List<LocationPoint>? _points;
  String? _error;

  @override
  void initState() {
    super.initState();
    // Load the file once as soon as the page opens
    _loadFile();
  }

  Future<void> _loadFile() async {
    try {
      final List<LocationPoint> points = await loadBuiltinLocationPoints();
      setState(() => _points = points);
    } catch (e) {
      setState(() => _error = 'Could not read the config file:\n$e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Built-in config file')),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    // Show an error message if the file could not be read.
    if (_error != null) {
      return MessageView(icon: Icons.error_outline, message: _error!);
    }
    // Show a loading indicator while the file is still loading (there are not points yet).
    if (_points == null) {
      return const Center(child: CircularProgressIndicator());
    }

    return LocationPointList(points: _points!);
  }
}
