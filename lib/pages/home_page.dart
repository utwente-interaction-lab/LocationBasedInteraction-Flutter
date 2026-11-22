import 'package:material_ui/material_ui.dart';

import 'builtin_config_page.dart';
import 'firestore_page.dart';
import 'upload_config_page.dart';

/// HomePage is the root/top page of the app. This page is shown when the app starts.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Location based interaction')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Text('Where should the location points come from?'),
          SizedBox(height: 16),
          _DataSourceButton(
            icon: Icons.inventory_2,
            title: 'Built-in config file',
            subtitle: 'The JSON file inside the app\'s code',
            page: BuiltinConfigPage(),
          ),
          _DataSourceButton(
            icon: Icons.upload_file,
            title: 'Upload config',
            subtitle: 'Choose a JSON file from your phone',
            page: UploadConfigPage(),
          ),
          _DataSourceButton(
            icon: Icons.cloud,
            title: 'Firestore database',
            subtitle: 'Live data from the Firebase database',
            page: FirestorePage(),
          ),
        ],
      ),
    );
  }
}

/// A big button that opens the page for one of the data sources
class _DataSourceButton extends StatelessWidget {
  const _DataSourceButton({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.page,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Widget page;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Icon(icon, size: 40),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => page),
        ),
      ),
    );
  }
}
