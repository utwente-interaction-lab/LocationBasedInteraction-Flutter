/// Turns a distance in meters into readable text.
/// Using 'meters' for distances below 1000 meters, and 'km' for longer distances.
String formatDistance(double meters) {
  if (meters < 1000) {
    final int roundedMeters = meters.round();
    return roundedMeters == 1 ? '1 meter' : '$roundedMeters meters';
  }
  final double kilometers = meters / 1000;
  return '${kilometers.toStringAsFixed(1)} km';
}
