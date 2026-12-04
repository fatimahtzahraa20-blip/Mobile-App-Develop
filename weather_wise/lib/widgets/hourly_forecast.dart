
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/forecast_model.dart';
import '../utils/weather_icons.dart';

class HourlyForecast extends StatelessWidget {
  final List<HourlyWeather> forecasts;

  const HourlyForecast({
    super.key,
    required this.forecasts,
  });

  @override
  Widget build(BuildContext context) {
    if (forecasts.isEmpty) {
      return const Text(
        'Hourly forecast unavailable.',
        style: TextStyle(color: Colors.white60),
      );
    }

    final now = DateTime.now();

    final upcoming = forecasts
        .where((item) => !item.time.isBefore(now))
        .take(24)
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Hourly Forecast',
          style: TextStyle(
            color: Colors.white,
            fontSize: 19,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 15),

        SizedBox(
          height: 155,

          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: upcoming.length,

            separatorBuilder: (context, index) {
              return const SizedBox(width: 12);
            },

            itemBuilder: (context, index) {
              final item = upcoming[index];

              return Container(
                width: 90,
                padding: const EdgeInsets.all(12),

                decoration: BoxDecoration(
                  color: const Color(0xFF142D4C),
                  borderRadius: BorderRadius.circular(17),
                  border: Border.all(color: Colors.white10),
                ),

                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(
                      index == 0
                          ? 'Now'
                          : DateFormat('ha').format(item.time),
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),

                    Icon(
                      WeatherIcons.getIcon(item.weatherCode),
                      color: const Color(0xFFFFD166),
                      size: 27,
                    ),

                    Text(
                      '${item.temperature.toStringAsFixed(0)}°',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text(
                      '${item.precipitationProbability}% rain',
                      style: const TextStyle(
                        color: Colors.white54,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
