import 'package:flutter_test/flutter_test.dart';
import 'package:location_app/main.dart';
import 'package:location_app/models/location_point.dart';
import 'package:location_app/services/config_file_parser.dart';
import 'package:location_app/utils/format_distance.dart';

void main() {
  testWidgets('Home page shows the three data sources', (tester) async {
    await tester.pumpWidget(const LocationApp());

    expect(find.text('Built-in config'), findsOneWidget);
    expect(find.text('Upload config'), findsOneWidget);
    expect(find.text('Firestore'), findsOneWidget);
  });

  test('formatDistance shows meters and kilometers', () {
    expect(formatDistance(8.4), '8 meters');
    expect(formatDistance(950), '950 meters');
    expect(formatDistance(1234.5), '1.2 km');
  });

  test('parseConfigFile reads location points', () {
    const json = '''
      {
        "locationPoints": [
          { "title": "A", "latitude": 52, "longitude": 6.85 },
          { "latitude": 52.1, "longitude": 6.9, "text": "No title" }
        ]
      }
    ''';
    final List<LocationPoint> points = parseConfigFile(json);

    expect(points.length, 2);
    expect(points[0].title, 'A');
    expect(points[0].latitude, 52.0);
    expect(points[1].displayTitle, 'Untitled location');
  });
}
