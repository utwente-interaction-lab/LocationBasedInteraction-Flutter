import 'dart:async';

import 'package:geolocator/geolocator.dart';
import 'package:material_ui/material_ui.dart';

import '../app_settings.dart';
import '../models/location_point.dart';
import '../services/compass_service.dart';
import '../services/location_service.dart';
import '../utils/format_distance.dart';
import '../widgets/direction_arrow.dart';
import '../widgets/location_point_content.dart';
import '../widgets/message_view.dart';

/// This page shows an arrow that points to the location point
/// When the user gets close enough, it unlocks the content.
class NavigationPage extends StatefulWidget {
  const NavigationPage({super.key, required this.point});

  final LocationPoint point;

  @override
  State<NavigationPage> createState() => _NavigationPageState();
}

class _NavigationPageState extends State<NavigationPage> {
  StreamSubscription<Position>? _positionSubscription;
  StreamSubscription<double>? _headingSubscription;

  /// The latest position of the user (null until the first update arrives).
  Position? _position;

  /// The direction the phone is pointing at, in degrees (0 = north).
  double? _heading;

  /// Becomes true once the user is within (unlockRadiusInMeters).
  bool _isUnlocked = false;

  /// A message to show when something went wrong.
  String? _error;

  @override
  void initState() {
    super.initState();
    _startListening();
  }

  @override
  void dispose() {
    // Always stop listening to streams when a page is closed.
    _stopListening();
    super.dispose();
  }

  Future<void> _startListening() async {
    setState(() => _error = null);

    try {
      await ensureLocationPermission();
    } on LocationException catch (e) {
      setState(() => _error = e.message);
      return;
    }

    // Listen to the user's position.
    _positionSubscription = watchPosition().listen(
      _onPositionChanged,
      onError: (e) =>
          setState(() => _error = 'Could not get your location: $e'),
    );

    // Listen to the compass, so the arrow rotates with the phone.
    _headingSubscription = watchHeading()?.listen((heading) {
      setState(() => _heading = heading);
    });
  }

  void _stopListening() {
    _positionSubscription?.cancel();
    _headingSubscription?.cancel();
  }

  void _onPositionChanged(Position position) {
    setState(() {
      _position = position;
      if (_distanceInMeters(position) <= unlockRadiusInMeters) {
        _isUnlocked = true;
      }
    });

    // Once unlocked, the content stays visible, so no location updates needed anymore.
    if (_isUnlocked) _stopListening();
  }

  double _distanceInMeters(Position position) {
    return Geolocator.distanceBetween(
      position.latitude,
      position.longitude,
      widget.point.latitude,
      widget.point.longitude,
    );
  }

  /// This function calculates the angle the arrow should point at
  double _arrowAngle(Position position) {
    // Direction from the user to the point (in degrees from north).
    final double bearing = Geolocator.bearingBetween(
      position.latitude,
      position.longitude,
      widget.point.latitude,
      widget.point.longitude,
    );
    // Subtract the direction the phone is pointing at,
    // So the arrow keeps pointing at the location point while the user rotates their phone.
    return bearing - (_heading ?? 0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.point.displayTitle)),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_error != null) {
      return MessageView(
        icon: Icons.error_outline,
        message: _error!,
        buttonText: 'Try again',
        onButtonPressed: _startListening,
      );
    }

    if (_isUnlocked) {
      return LocationPointContent(point: widget.point);
    }

    final Position? position = _position;
    if (position == null) {
      return const MessageView(
        icon: Icons.my_location,
        message: 'Finding your location...',
      );
    }

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DirectionArrow(angleInDegrees: _arrowAngle(position)),
            const SizedBox(height: 24),
            Text(
              formatDistance(_distanceInMeters(position)),
              style: Theme.of(context).textTheme.displayMedium,
            ),
            const SizedBox(height: 8),
            Text('Follow the arrow to unlock.', textAlign: TextAlign.center),
            if (_heading == null) ...[
              const SizedBox(height: 16),
              const Text(
                'No compass found: the arrow assumes the top of your phone points north.',
                textAlign: TextAlign.center,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
