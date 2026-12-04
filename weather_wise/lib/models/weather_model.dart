
class WeatherModel {
  final String cityName;
  final String country;

  final double latitude;
  final double longitude;

  final double temperature;
  final double feelsLike;

  final int humidity;

  final double windSpeed;
  final double pressure;
  final double visibility;

  final int weatherCode;
  final String weatherDescription;
  final String weatherIcon;

  final DateTime time;

  WeatherModel({
    required this.cityName,
    required this.country,
    required this.latitude,
    required this.longitude,
    required this.temperature,
    required this.feelsLike,
    required this.humidity,
    required this.windSpeed,
    required this.pressure,
    required this.visibility,
    required this.weatherCode,
    required this.weatherDescription,
    required this.weatherIcon,
    required this.time,
  });

  // Safely convert API numbers into double values.
  static double _toDouble(dynamic value) {
    if (value is num) {
      return value.toDouble();
    }

    return double.tryParse(value?.toString() ?? '') ?? 0.0;
  }

  // Safely convert API numbers into integer values.
  static int _toInt(dynamic value) {
    if (value is num) {
      return value.toInt();
    }

    return int.tryParse(value?.toString() ?? '') ?? 0;
  }

  // Convert WeatherAPI JSON response into WeatherModel.
  factory WeatherModel.fromWeatherApiJson(
      Map<String, dynamic> json, {
        required String cityName,
        required double latitude,
        required double longitude,
      }) {
    final current =
        json['current'] as Map<String, dynamic>? ?? {};

    final location =
        json['location'] as Map<String, dynamic>? ?? {};

    final condition =
        current['condition'] as Map<String, dynamic>? ?? {};

    final iconPath = condition['icon']?.toString() ?? '';

    return WeatherModel(
      cityName: location['name']?.toString() ?? cityName,

      country: location['country']?.toString() ?? 'Pakistan',

      latitude: _toDouble(location['lat'] ?? latitude),

      longitude: _toDouble(location['lon'] ?? longitude),

      temperature: _toDouble(current['temp_c']),

      feelsLike: _toDouble(current['feelslike_c']),

      humidity: _toInt(current['humidity']),

      windSpeed: _toDouble(current['wind_kph']),

      pressure: _toDouble(current['pressure_mb']),

      visibility: _toDouble(current['vis_km']),

      weatherCode: _toInt(condition['code']),

      weatherDescription:
      condition['text']?.toString() ?? 'Unknown',

      weatherIcon: iconPath.startsWith('//')
          ? 'https:$iconPath'
          : iconPath,

      time: DateTime.tryParse(
        current['last_updated']?.toString() ?? '',
      ) ??
          DateTime.now(),
    );
  }

  // Convert weather information into a map for SQLite.
  Map<String, dynamic> toJson() {
    return {
      'cityName': cityName,
      'country': country,
      'latitude': latitude,
      'longitude': longitude,
      'temperature': temperature,
      'feelsLike': feelsLike,
      'humidity': humidity,
      'windSpeed': windSpeed,
      'pressure': pressure,
      'visibility': visibility,
      'weatherCode': weatherCode,
      'description': weatherDescription,
      'weatherIcon': weatherIcon,
      'time': time.toIso8601String(),
    };
  }
}
