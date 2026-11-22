import 'package:firebase_core/firebase_core.dart';
import 'package:material_ui/material_ui.dart';

import '../models/location_point.dart';
import '../services/firestore_service.dart';
import '../widgets/location_point_list.dart';
import '../widgets/message_view.dart';
import 'add_location_point_page.dart';

/// Data source 3: shows the location points from the Firestore database.
class FirestorePage extends StatelessWidget {
  const FirestorePage({super.key});

  @override
  Widget build(BuildContext context) {
    final bool firebaseIsReady = Firebase.apps.isNotEmpty;

    return Scaffold(
      appBar: AppBar(title: const Text('Firestore')),
      body: firebaseIsReady
          ? const _FirestoreLocationPointList()
          : const MessageView(
              icon: Icons.cloud_off,
              message: 'Firebase Database is not set up yet.\n\nRun `flutterfire configure` in the project folder and restart the app. See the instructions for details.',
            ),
      floatingActionButton: firebaseIsReady
          ? FloatingActionButton.extended(
              icon: const Icon(Icons.add_location_alt),
              label: const Text('Add point here'),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AddLocationPointPage(),
                ),
              ),
            )
          : null,
    );
  }
}

class _FirestoreLocationPointList extends StatefulWidget {
  const _FirestoreLocationPointList();

  @override
  State<_FirestoreLocationPointList> createState() =>
      _FirestoreLocationPointListState();
}

class _FirestoreLocationPointListState
    extends State<_FirestoreLocationPointList> {
  // The stream of location points from Firestore. It is initialized once when the page is created.
  late final Stream<List<LocationPoint>> _pointsStream =
      watchFirestoreLocationPoints();

  @override
  Widget build(BuildContext context) {
    // A StreamBuilder rebuilds the screen every time the data changes.
    return StreamBuilder<List<LocationPoint>>(
      stream: _pointsStream,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return MessageView(
            icon: Icons.error_outline,
            message: 'Could not load the location points:\n${snapshot.error}',
          );
        }
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        return LocationPointList(points: snapshot.data!);
      },
    );
  }
}
