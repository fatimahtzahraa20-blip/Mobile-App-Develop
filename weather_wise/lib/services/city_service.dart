
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/city_model.dart';
import '../config/api_config.dart';

class CityService {
  static const String apiKey = ApiConfig.weatherApiKey;

  static const String baseUrl = ApiConfig.weatherBaseUrl;

  Future<List<CityModel>> searchCities(String query) async {
    if (apiKey.isEmpty) {
      throw Exception(
        'WeatherAPI key is missing. Use --dart-define=WEATHER_API_KEY=YOUR_API_KEY',
      );
    }

    if (query.trim().isEmpty) {
      return [];
    }

    try {
      final uri = Uri.parse('$baseUrl/search.json').replace(
        queryParameters: {
          'key': apiKey,
          'q': query.trim(),
        },
      );

      final response = await http
          .get(uri)
          .timeout(const Duration(seconds: 45));

      if (response.statusCode != 200) {
        final data = jsonDecode(response.body);

        final message =
            data['error']?['message'] ??
                'Unable to search cities';

        throw Exception(message);
      }

      final List<dynamic> results =
      jsonDecode(response.body);

      final List<CityModel> cities = [];

      for (final item in results) {
        final city = item as Map<String, dynamic>;

        final country =
            city['country']?.toString() ?? '';

        // Only show cities located in Pakistan.
        if (country.toLowerCase() != 'pakistan') {
          continue;
        }

        cities.add(
          CityModel(
            name: city['name']?.toString() ?? '',
            adminName: city['region']?.toString() ?? '',
            country: country,
            latitude:
            (city['lat'] as num).toDouble(),
            longitude:
            (city['lon'] as num).toDouble(),
          ),
        );
      }

      return cities;
    } catch (e) {
      throw Exception('City search failed: $e');
    }
  }
}
