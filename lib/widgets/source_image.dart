import 'package:material_ui/material_ui.dart';

import '../utils/is_url.dart';

/// Shows an image from the assets folder or from a url.
///
/// Examples of [source]:
/// - `assets/images/example.png`
/// - `https://example.com/photo.jpg`
class SourceImage extends StatelessWidget {
  const SourceImage({super.key, required this.source});

  final String source;

  @override
  Widget build(BuildContext context) {
    // Shown when the image cannot be loaded.
    Widget errorBuilder(BuildContext context, Object error, StackTrace? stack) {
      return const Padding(
        padding: EdgeInsets.all(16),
        child: Text('The image could not be loaded.'),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: isUrl(source)
          ? Image.network(source, errorBuilder: errorBuilder)
          : Image.asset(source, errorBuilder: errorBuilder),
    );
  }
}
