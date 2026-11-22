import 'package:material_ui/material_ui.dart';

import '../models/location_point.dart';
import '../pages/navigation_page.dart';
import 'message_view.dart';

/// Shows a list of location points. Tapping a point opens the NavigationPage that guides the user towards it.
class LocationPointList extends StatelessWidget {
  const LocationPointList({super.key, required this.points});

  final List<LocationPoint> points;

  @override
  Widget build(BuildContext context) {
    if (points.isEmpty) {
      return const MessageView(
        icon: Icons.location_off,
        message: 'There are no location points yet.',
      );
    }

    return ListView.separated(
      itemCount: points.length,
      separatorBuilder: (context, index) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final LocationPoint point = points[index];
        return ListTile(
          leading: const Icon(Icons.place),
          title: Text(point.displayTitle),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => NavigationPage(point: point),
            ),
          ),
        );
      },
    );
  }
}
