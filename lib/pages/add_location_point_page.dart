import 'package:geolocator/geolocator.dart';
import 'package:material_ui/material_ui.dart';

import '../models/location_point.dart';
import '../services/firestore_service.dart';
import '../services/location_service.dart';

/// This page allows the user to add a new location point at their current location.
class AddLocationPointPage extends StatefulWidget {
  const AddLocationPointPage({super.key});

  @override
  State<AddLocationPointPage> createState() => _AddLocationPointPageState();
}

class _AddLocationPointPageState extends State<AddLocationPointPage> {
  final _titleController = TextEditingController();
  final _textController = TextEditingController();
  final _imageUrlController = TextEditingController();

  bool _isSaving = false;

  @override
  void dispose() {
    // Controllers must be disposed when the page closes.
    _titleController.dispose();
    _textController.dispose();
    _imageUrlController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _isSaving = true);

    try {
      await ensureLocationPermission();
      final Position position = await getCurrentPosition();

      final point = LocationPoint(
        latitude: position.latitude,
        longitude: position.longitude,
        title: _titleController.text.trim(),
        text: _textController.text.trim(),
        image: _imageUrlController.text.trim(),
      );
      await addFirestoreLocationPoint(point);

      if (!mounted) return;
      _showMessage('Location point saved!');
      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      _showMessage('Could not save the location point: $e');
      setState(() => _isSaving = false);
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add location point')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'The point is saved at your current location. All fields are optional.',
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _titleController,
            decoration: const InputDecoration(labelText: 'Title'),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _textController,
            decoration: const InputDecoration(labelText: 'Text'),
            maxLines: 4,
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _imageUrlController,
            decoration: const InputDecoration(
              labelText: 'Image url',
              hintText: 'https://example.com/photo.jpg',
            ),
            keyboardType: TextInputType.url,
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            // Disable the button while saving, so it can't be pressed twice.
            onPressed: _isSaving ? null : _save,
            icon: const Icon(Icons.save),
            label: Text(_isSaving ? 'Saving...' : 'Save at my location'),
          ),
        ],
      ),
    );
  }
}
