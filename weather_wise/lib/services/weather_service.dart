
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/weather_model.dart';
import '../models/forecast_model.dart';
import '../config/api_config.dart';

class WeatherService {
  static const String apiKey = ApiConfig.weatherApiKey;

  static const String baseUrl = ApiConfig.weatherBaseUrl;

  // Check API key before making requests.
  void _checkApiKey() {
    if (apiKey.isEmpty) {
      throw Exception(
        'WeatherAPI key is missing. Run the app with '
            '--dart-define=WEATHER_API_KEY=YOUR_API_KEY',
      );
    }
  }

  // Make an API request with retry support.
  Future<Map<String, dynamic>> _getData(
      String endpoint,
      Map<String, String> parameters,
      ) async {
    _checkApiKey();

    final queryParameters = {
      'key': apiKey,
      ...parameters,
    };

    final uri = Uri.parse('$baseUrl/$endpoint').replace(
      queryParameters: queryParameters,
    );

    Object? lastError;

    for (int attempt = 1; attempt <= 3; attempt++) {
      try {
        final response = await http
            .get(uri)
            .timeout(const Duration(seconds: 45));

        final Map<String, dynamic> data =
        jsonDecode(response.body);

        if (response.statusCode == 200) {
          return data;
        }

        final errorMessage =
            data['error']?['message'] ??
                'HTTP ${response.statusCode}';

        // Don't retry invalid API keys or invalid requests.
        if (response.statusCode >= 400 &&
            response.statusCode < 500 &&
            response.statusCode != 429) {
          throw Exception(errorMessage);
        }

        lastError = Exception(errorMessage);
      } catch (e) {
        if (e.toString().contains('Invalid API key') ||
            e.toString().contains('API key is missing')) {
          rethrow;
        }

        lastError = e;
      }

      bool isTest = false;
      assert(() {
        isTest = true;
        return true;
      }());

      if (attempt < 3 && !isTest) {
        await Future.delayed(
          Duration(seconds: attempt * 3),
        );
      }
    }

    throw Exception(
      'Unable to connect to WeatherAPI after 3 attempts: $lastError',
    );
  }

  // Fetch current weather for a selected city.
  Future<WeatherModel> getWeather({
    required String cityName,
    required double latitude,
    required double longitude,
  }) async {
    try {
      final data = await _getData(
        'current.json',
        {
          'q': '$latitude,$longitude',
          'aqi': 'no',
        },
      );

      return WeatherModel.fromWeatherApiJson(
        data,
        cityName: cityName,
        latitude: latitude,
        longitude: longitude,
      );
    } catch (e) {
      throw Exception('Unable to fetch current weather: $e');
    }
  }

  // Fetch hourly and daily forecast.
  // Free WeatherAPI plan supports 3 forecast days.
  Future<ForecastData> getForecast({
    required double latitude,
    required double longitude,
  }) async {
    try {
      final data = await _getData(
        'forecast.json',
        {
          'q': '$latitude,$longitude',
          'days': '3',
          'aqi': 'no',
          'alerts': 'no',
        },
      );

      return ForecastData.fromWeatherApiJson(data);
    } catch (e) {
      throw Exception('Unable to fetch forecast: $e');
    }
  }
}
