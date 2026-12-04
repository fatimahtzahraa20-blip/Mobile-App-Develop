
import 'package:flutter/material.dart';

import '../models/weather_model.dart';
import '../utils/weather_icons.dart';

class CurrentWeather extends StatelessWidget {
  final WeatherModel weather;
  final bool isFavorite;
  final VoidCallback? onFavoritePressed;

  const CurrentWeather({
    super.key,
    required this.weather,
    this.isFavorite = false,
    this.onFavoritePressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),

      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFF1769AA),
            Color(0xFF12365D),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(25),
      ),

      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              IconButton(
                onPressed: onFavoritePressed,
                icon: Icon(
                  isFavorite
                      ? Icons.favorite
                      : Icons.favorite_border,
                  color: isFavorite
                      ? Colors.redAccent
                      : Colors.white,
                ),
              ),
            ],
          ),

          Text(
            weather.cityName,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 16,
            ),
          ),

          const SizedBox(height: 15),

          Icon(
            WeatherIcons.getIcon(weather.weatherCode),
            color: const Color(0xFFFFD166),
            size: 85,
          ),

          const SizedBox(height: 12),

          Text(
            '${weather.temperature.toStringAsFixed(0)}°',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 65,
              fontWeight: FontWeight.w300,
            ),
          ),

          Text(
            WeatherIcons.getDescription(weather.weatherCode),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 19,
            ),
          ),

          const SizedBox(height: 12),

          Text(
            'Feels like ${weather.feelsLike.toStringAsFixed(1)}°C',
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}
