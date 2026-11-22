import 'package:firebase_core/firebase_core.dart';
import 'package:material_ui/material_ui.dart';

// import 'firebase_options.dart';
import 'pages/home_page.dart';

Future<void> main() async {
  // Needed before calling plugin code (like Firebase) in main().
  WidgetsFlutterBinding.ensureInitialized();

  await _setUpFirebase();

  runApp(const LocationApp());
}

/// Connects the app to Firebase
Future<void> _setUpFirebase() async {
  try {
    await Firebase.initializeApp(
      // options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    debugPrint('Firebase is not set up: $e');
  }
}

class LocationApp extends StatelessWidget {
  const LocationApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Location based interaction',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.orangeAccent)),
      home: const HomePage(),
    );
  }
}
