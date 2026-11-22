import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/location_point.dart';

/// Name of the Firestore collection that holds the location points.
/// Every document in this collection is one location point (title, text, latitude, longitude, ...).
const String locationPointsCollection = 'locationPoints';

CollectionReference<Map<String, dynamic>> get _collection =>
    FirebaseFirestore.instance.collection(locationPointsCollection);

/// A live stream of all location points in Firestore.
/// The stream emits a new list every time a document is added or changed.
Stream<List<LocationPoint>> watchFirestoreLocationPoints() {
  return _collection.snapshots().map(
    (snapshot) => snapshot.docs
        .map((document) => LocationPoint.fromJson(document.data()))
        .toList(),
  );
}

/// Saves a new location point as a new document in Firestore.
Future<void> addFirestoreLocationPoint(LocationPoint point) {
  return _collection.add(point.toJson());
}
