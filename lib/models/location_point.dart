/// A LocationPoitn object is a single location with its content that can be unlocked when the user is nearby.
///
/// Every data source (built-in JSON, uploaded JSON and Firestore) is turned into a list of LocationPoint objects,
/// So the rest of the app does not need to know where the data came from.
class LocationPoint {
  const LocationPoint({
    required this.latitude,
    required this.longitude,
    this.title,
    this.text,
    this.image,
    this.audio,
  });

  final double latitude;
  final double longitude;

  final String? title;

  final String? text;

  /// An image path from the assets folder (e.g. `assets/images/photo.png`) or a full url (e.g. `https://example.com/photo.jpg`).
  final String? image;

  /// An audio path from the assets folder (e.g. `assets/audio/sound.m4a`) or a full url.
  final String? audio;

  String get displayTitle {
    if (title == null || title!.isEmpty) return 'Untitled location';
    return title!;
  }

  /// This function creates a [LocationPoint] from a JSON map.
  factory LocationPoint.fromJson(Map<String, dynamic> json) {
    return LocationPoint(
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      title: json['title'] as String?,
      text: json['text'] as String?,
      image: json['image'] as String?,
      audio: json['audio'] as String?,
    );
  }

  /// Turns this point back into a JSON map (used to save it to Firestore).
  Map<String, dynamic> toJson() {
    return {
      'latitude': latitude,
      'longitude': longitude,
      if (title != null && title!.isNotEmpty) 'title': title,
      if (text != null && text!.isNotEmpty) 'text': text,
      if (image != null && image!.isNotEmpty) 'image': image,
      if (audio != null && audio!.isNotEmpty) 'audio': audio,
    };
  }
}
