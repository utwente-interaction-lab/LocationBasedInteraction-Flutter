import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';

/// Makes sure location services are turned on and the user gave the app
/// permission to use their location.
///
/// Throws a [LocationException] with a readable message when that is not
/// the case, so pages can show the message to the user.
Future<void> ensureLocationPermission() async {
  final bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
  if (!serviceEnabled) {
    throw LocationException(
      'Location services are turned off. Please turn them on in the settings of your phone.',
    );
  }

  LocationPermission permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    // This shows the system pop-up that asks the user for permission.
    permission = await Geolocator.requestPermission();
  }

  if (permission == LocationPermission.denied) {
    throw LocationException('Location permission was denied.');
  }
  if (permission == LocationPermission.deniedForever) {
    throw LocationException(
      'Location permission is permanently denied. Please allow location access for this app in the settings of your phone.',
    );
  }
}

/// How accurate and how often we want location updates.
///
/// We ask for the best accuracy and an update every second, so content
/// unlocks as soon as the user reaches a location point.
LocationSettings _locationSettings() {
  const accuracy = LocationAccuracy.best;

  if (defaultTargetPlatform == TargetPlatform.android) {
    return AndroidSettings(
      accuracy: accuracy,
      intervalDuration: const Duration(seconds: 1),
    );
  }
  if (defaultTargetPlatform == TargetPlatform.iOS) {
    return AppleSettings(
      accuracy: accuracy,
      activityType: ActivityType.fitness, // A.k.a. walking
    );
  }
  return const LocationSettings(accuracy: accuracy);
}

/// A stream that emits the user's position every time it changes.
Stream<Position> watchPosition() {
  return Geolocator.getPositionStream(locationSettings: _locationSettings());
}

/// Gets the user's current position once.
Future<Position> getCurrentPosition() {
  return Geolocator.getCurrentPosition(locationSettings: _locationSettings());
}

/// An error about location access, with a message that can be shown to users.
class LocationException implements Exception {
  LocationException(this.message);

  final String message;

  @override
  String toString() => message;
}
