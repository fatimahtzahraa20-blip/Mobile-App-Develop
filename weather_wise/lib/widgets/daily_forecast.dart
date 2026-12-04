
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/forecast_model.dart';
import '../utils/weather_icons.dart';

class DailyForecast extends StatelessWidget {
  final List<DailyWeather> daily;

  const DailyForecast({
    super.key,
    required this.daily,
  });

  String formatAstroTime(String value) {
    if (value.isEmpty) return '--:--';

    try {
      final parsed = DateFormat('hh:mm a').parse(value);
      return DateFormat('hh:mm a').format(parsed);
    } catch (_) {
      return value;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (daily.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Text('No daily forecast available'),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
          child: Text(
            '3-Day Forecast',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),

        ...daily.map((day) {
          return Container(
            margin: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 6,
            ),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF102B4C),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: Colors.white.withOpacity(0.08),
              ),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    SizedBox(
                      width: 75,
                      child: Text(
                        DateFormat('EEE, d MMM').format(day.date),
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    Icon(
                      WeatherIcons.getIcon(day.weatherCode),
                      color: const Color(0xFF43B7FF),
                      size: 30,
                    ),

                    const SizedBox(width: 12),

                    Expanded(
                      child: Text(
                        WeatherIcons.getDescription(day.weatherCode),
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                        ),
                      ),
                    ),

                    Text(
                      '${day.maxTemperature.round()}°',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(width: 10),

                    Text(
                      '${day.minTemperature.round()}°',
                      style: const TextStyle(
                        color: Colors.white54,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                Row(
                  children: [
                    const Icon(
                      Icons.water_drop_outlined,
                      color: Color(0xFF43B7FF),
                      size: 17,
                    ),

                    const SizedBox(width: 5),

                    Text(
                      'Rain: ${day.precipitationProbability}%',
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),

                    const Spacer(),

                    const Icon(
                      Icons.wb_sunny_outlined,
                      color: Colors.orangeAccent,
                      size: 17,
                    ),

                    const SizedBox(width: 5),

                    Text(
                      formatAstroTime(day.sunrise),
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),

                    const SizedBox(width: 12),

                    const Icon(
                      Icons.nights_stay_outlined,
                      color: Colors.purpleAccent,
                      size: 17,
                    ),

                    const SizedBox(width: 5),

                    Text(
                      formatAstroTime(day.sunset),
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}
