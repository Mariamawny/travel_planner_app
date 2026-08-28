import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/trip.dart';

class TravelApiService {
  static const _userAgent = 'Rehlaty/1.0 (travel app)';

  Future<List<Place>> fetchPlaces(String destination, String interests) async {
    final topics = interests
        .split(',')
        .map((item) => item.trim())
        .where((item) => item.isNotEmpty)
        .toList();
    final categories = topics.isEmpty
        ? ['Culture', 'Food', 'Nature', 'Adventure', 'Relax']
        : topics;
    final places = <Place>[];
    Object? lastError;

    for (final category in categories) {
      try {
        final uri = Uri.parse(
          'https://en.wikipedia.org/api/rest_v1/page/summary/${Uri.encodeComponent('$category in $destination')}',
        );
        final response = await http
            .get(uri, headers: {'User-Agent': _userAgent})
            .timeout(const Duration(seconds: 5));
        if (response.statusCode == 200) {
          final wikipediaPlace =
              jsonDecode(response.body) as Map<String, dynamic>;
          final coordinates = await geocodePlace(
            '${wikipediaPlace['title'] ?? category}, $destination',
          );
          places.add(
            Place.fromApi(
              wikipediaPlace,
              destination,
              category,
              latitude: coordinates?.latitude,
              longitude: coordinates?.longitude,
            ),
          );
        } else {
          final place = await searchPlace('$category, $destination');
          if (place != null) places.add(place);
        }
      } catch (error) {
        lastError = error;
      }
    }

    if (places.isEmpty) {
      throw Exception(
        lastError == null
            ? 'No places found for $destination.'
            : 'Unable to load places right now.',
      );
    }
    return places;
  }

  Future<Place?> searchPlace(String query) async {
    try {
      final uri = Uri.https('nominatim.openstreetmap.org', '/search', {
        'q': query,
        'format': 'jsonv2',
        'limit': '1',
      });
      final response = await http
          .get(uri, headers: {'User-Agent': _userAgent})
          .timeout(const Duration(seconds: 5));
      if (response.statusCode != 200) return null;
      final results = jsonDecode(response.body) as List<dynamic>;
      if (results.isEmpty) return null;
      final result = results.first as Map<String, dynamic>;
      return Place(
        name: result['display_name'] as String? ?? query,
        country: query,
        summary: 'A place to explore in your destination.',
        category: query.split(',').first,
        location: result['display_name'] as String? ?? query,
        latitude: double.tryParse(result['lat'] as String? ?? ''),
        longitude: double.tryParse(result['lon'] as String? ?? ''),
      );
    } catch (_) {
      return null;
    }
  }

  Future<({double latitude, double longitude})?> geocodePlace(
    String query,
  ) async {
    try {
      final uri = Uri.https('nominatim.openstreetmap.org', '/search', {
        'q': query,
        'format': 'jsonv2',
        'limit': '1',
      });
      final response = await http
          .get(uri, headers: {'User-Agent': _userAgent})
          .timeout(const Duration(seconds: 5));
      if (response.statusCode != 200) return null;

      final results = jsonDecode(response.body) as List<dynamic>;
      if (results.isEmpty) return null;
      final result = results.first as Map<String, dynamic>;
      return (
        latitude: double.parse(result['lat'] as String),
        longitude: double.parse(result['lon'] as String),
      );
    } catch (_) {
      return null;
    }
  }
}
