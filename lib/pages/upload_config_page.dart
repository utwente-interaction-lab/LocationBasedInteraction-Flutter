import 'package:material_ui/material_ui.dart';

import '../models/location_point.dart';
import '../services/upload_config_service.dart';
import '../widgets/location_point_list.dart';
import '../widgets/message_view.dart';

/// Data source 2: lets the user upload a JSON config file and shows the location points from it.
class UploadConfigPage extends StatefulWidget {
  const UploadConfigPage({super.key});

  @override
  State<UploadConfigPage> createState() => _UploadConfigPageState();
}

class _UploadConfigPageState extends State<UploadConfigPage> {
  /// The points from the uploaded file (null until a file is chosen).
  List<LocationPoint>? _points;
  String? _error;

  Future<void> _uploadFile() async {
    try {
      final List<LocationPoint>? points = await pickConfigFile();
      if (points == null) return; // The user cancelled.
      setState(() {
        _points = points;
        _error = null;
      });
    } catch (e) {
      setState(() => _error = 'This file is not a valid config file:\n$e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Upload config'),
        actions: [
          // This button allows the user to replace the uploaded file with another one.
          if (_points != null)
            IconButton(
              icon: const Icon(Icons.upload_file),
              tooltip: 'Upload another file',
              onPressed: _uploadFile,
            ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_error != null) {
      return MessageView(
        icon: Icons.error_outline,
        message: _error!,
        buttonText: 'Choose another file',
        onButtonPressed: _uploadFile,
      );
    }

    if (_points == null) {
      return MessageView(
        icon: Icons.upload_file,
        message: 'Choose a JSON config file from your phone.',
        buttonText: 'Choose file',
        onButtonPressed: _uploadFile,
      );
    }

    return LocationPointList(points: _points!);
  }
}
