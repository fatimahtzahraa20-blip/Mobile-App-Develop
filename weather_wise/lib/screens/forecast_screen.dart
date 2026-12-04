
import 'package:flutter/material.dart';

import '../models/city_model.dart';
import '../models/forecast_model.dart';
import '../services/weather_service.dart';

import '../widgets/hourly_forecast.dart';
import '../widgets/daily_forecast.dart';

class ForecastScreen extends StatefulWidget {
  final CityModel city;

  const ForecastScreen({
    super.key,
    required this.city,
  });

  @override
  State<ForecastScreen> createState() => _ForecastScreenState();
}

class _ForecastScreenState extends State<ForecastScreen> {
  final WeatherService _weatherService = WeatherService();

  late Future<ForecastData> _forecastFuture;

  @override
  void initState() {
    super.initState();
    _forecastFuture = loadForecast();
  }

  @override
  void didUpdateWidget(covariant ForecastScreen oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.city.latitude != widget.city.latitude ||
        oldWidget.city.longitude != widget.city.longitude) {
      _forecastFuture = loadForecast();
    }
  }

  Future<ForecastData> loadForecast() {
    return _weatherService.getForecast(
      latitude: widget.city.latitude,
      longitude: widget.city.longitude,
    );
  }

  Future<void> refreshForecast() async {
    final future = loadForecast();

    setState(() {
      _forecastFuture = future;
    });

    await future;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF081B33),

      appBar: AppBar(
        backgroundColor: const Color(0xFF081B33),
        foregroundColor: Colors.white,
        elevation: 0,

        title: const Text(
          'Weather Forecast',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: FutureBuilder<ForecastData>(
        future: _forecastFuture,

        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(
                color: Color(0xFF43B7FF),
              ),
            );
          }

          if (snapshot.hasError || !snapshot.hasData) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(25),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.cloud_off,
                      color: Colors.white54,
                      size: 60,
                    ),

                    const SizedBox(height: 15),

                    const Text(
                      'Unable to load forecast.',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                      ),
                    ),

                    const SizedBox(height: 15),

                    ElevatedButton.icon(
                      onPressed: refreshForecast,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Try Again'),
                    ),
                  ],
                ),
              ),
            );
          }

          final forecast = snapshot.data!;

          return RefreshIndicator(
            onRefresh: refreshForecast,
            color: const Color(0xFF43B7FF),

            child: ListView(
              padding: const EdgeInsets.all(20),

              children: [
                Text(
                  widget.city.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  '${widget.city.adminName}, Pakistan',
                  style: const TextStyle(
                    color: Colors.white60,
                    fontSize: 13,
                  ),
                ),

                const SizedBox(height: 28),

                HourlyForecast(
                  forecasts: forecast.hourly,
                ),

                const SizedBox(height: 30),

                DailyForecast(
                  daily: forecast.daily,
                ),
                const SizedBox(height: 20),

                const Center(
                  child: Text(
                    'Forecast data provided by Open-Meteo',
                    style: TextStyle(
                      color: Colors.white38,
                      fontSize: 11,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
