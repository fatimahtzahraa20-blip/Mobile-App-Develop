
class ForecastData {
  final List<HourlyWeather> hourly;
  final List<DailyWeather> daily;

  ForecastData({
    required this.hourly,
    required this.daily,
  });

  // Convert WeatherAPI forecast response into ForecastData.
  factory ForecastData.fromWeatherApiJson(
      Map<String, dynamic> json,
      ) {
    final forecast =
        json['forecast'] as Map<String, dynamic>? ?? {};

    final forecastDays =
        forecast['forecastday'] as List<dynamic>? ?? [];

    final List<HourlyWeather> hourlyList = [];
    final List<DailyWeather> dailyList = [];

    for (final dayData in forecastDays) {
      final dayMap = dayData as Map<String, dynamic>;

      // Read hourly forecast.
      final hours = dayMap['hour'] as List<dynamic>? ?? [];

      for (final hourData in hours) {
        final hour = hourData as Map<String, dynamic>;

        final condition =
            hour['condition'] as Map<String, dynamic>? ?? {};

        final time = DateTime.tryParse(
          hour['time']?.toString() ?? '',
        );

        if (time == null) continue;

        hourlyList.add(
          HourlyWeather(
            time: time,
            temperature: _toDouble(hour['temp_c']),
            weatherCode: _toInt(condition['code']),
            humidity: _toInt(hour['humidity']),
            windSpeed: _toDouble(hour['wind_kph']),
            precipitationProbability:
            _toInt(hour['chance_of_rain']),
          ),
        );
      }

      // Read daily forecast.
      final day = dayMap['day'] as Map<String, dynamic>? ?? {};

      final condition =
          day['condition'] as Map<String, dynamic>? ?? {};

      final date = DateTime.tryParse(
        dayMap['date']?.toString() ?? '',
      );

      if (date == null) continue;

      final astro =
          dayMap['astro'] as Map<String, dynamic>? ?? {};

      dailyList.add(
        DailyWeather(
          date: date,
          maxTemperature: _toDouble(day['maxtemp_c']),
          minTemperature: _toDouble(day['mintemp_c']),
          weatherCode: _toInt(condition['code']),
          precipitationProbability:
          _toInt(day['daily_chance_of_rain']),
          sunrise: astro['sunrise']?.toString() ?? '',
          sunset: astro['sunset']?.toString() ?? '',
        ),
      );
    }

    return ForecastData(
      hourly: hourlyList,
      daily: dailyList,
    );
  }

  static double _toDouble(dynamic value) {
    if (value is num) return value.toDouble();

    return double.tryParse(value?.toString() ?? '') ?? 0.0;
  }

  static int _toInt(dynamic value) {
    if (value is num) return value.toInt();

    return int.tryParse(value?.toString() ?? '') ?? 0;
  }
}

// Hourly forecast model.
class HourlyWeather {
  final DateTime time;
  final double temperature;
  final int weatherCode;
  final int humidity;
  final double windSpeed;
  final int precipitationProbability;

  HourlyWeather({
    required this.time,
    required this.temperature,
    required this.weatherCode,
    required this.humidity,
    required this.windSpeed,
    required this.precipitationProbability,
  });
}

// Daily forecast model.
class DailyWeather {
  final DateTime date;
  final double maxTemperature;
  final double minTemperature;
  final int weatherCode;
  final int precipitationProbability;
  final String sunrise;
  final String sunset;

  DailyWeather({
    required this.date,
    required this.maxTemperature,
    required this.minTemperature,
    required this.weatherCode,
    required this.precipitationProbability,
    required this.sunrise,
    required this.sunset,
  });
}
