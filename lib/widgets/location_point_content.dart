import 'package:material_ui/material_ui.dart';

import '../models/location_point.dart';
import 'source_audio_player.dart';
import 'source_image.dart';

/// The content of a location point that is shown once the user reached it:
/// the title, text, image and audio
class LocationPointContent extends StatelessWidget {
  const LocationPointContent({super.key, required this.point});

  final LocationPoint point;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          point.displayTitle,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        if (point.text != null) ...[
          const SizedBox(height: 16),
          Text(point.text!, style: Theme.of(context).textTheme.bodyLarge),
        ],
        if (point.image != null) ...[
          const SizedBox(height: 16),
          SourceImage(source: point.image!),
        ],
        if (point.audio != null) ...[
          const SizedBox(height: 16),
          SourceAudioPlayer(source: point.audio!, autoPlay: true),
        ],
      ],
    );
  }
}
