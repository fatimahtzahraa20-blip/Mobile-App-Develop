
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/city_model.dart';
import '../models/weather_model.dart';

import '../services/weather_service.dart';
import '../services/location_service.dart';
import '../services/database_service.dart';

import '../widgets/current_weather.dart';

import 'search_screen.dart';
import 'forecast_screen.dart';
import 'favorites_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final WeatherService _weatherService = WeatherService();
  final LocationService _locationService = LocationService();

  CityModel _selectedCity = CityModel(
    name: 'Lahore',
    adminName: 'Punjab',
    country: 'Pakistan',
    latitude: 31.5204,
    longitude: 74.3587,
  );

  WeatherModel? _weather;
  Map<String, dynamic>? _cachedWeather;

  bool _isLoading = true;
  bool _isDetectingLocation = false;
  bool _isFavorite = false;

  int? _selectedCityId;

  String? _errorMessage;

  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    initializeWeather();
  }

  // Initialize location and weather.
  Future<void> initializeWeather() async {
    setState(() {
      _isDetectingLocation = true;
    });

    try {
      final city = await _locationService.getPakistanCity();

      if (!mounted) return;

      setState(() {
        _selectedCity = city;
      });
    } catch (e) {
      debugPrint('Location detection unavailable: $e');
    } finally {
      if (mounted) {
        setState(() {
          _isDetectingLocation = false;
        });
      }
    }

    if (!mounted) return;

    await fetchWeather();
    await loadFavoriteStatus(saveIfMissing: true);
  }

  // Fetch live weather for the selected city.
  Future<void> fetchWeather() async {
    if (!mounted) return;

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final result = await _weatherService.getWeather(
        cityName: _selectedCity.name,
        latitude: _selectedCity.latitude,
        longitude: _selectedCity.longitude,
      );

      await DatabaseService.instance.saveWeather(result);

      if (!mounted) return;

      setState(() {
        _weather = result;
        _cachedWeather = null;
        _isLoading = false;
      });
    } catch (e) {
      debugPrint('Weather fetch error: $e');

      Map<String, dynamic>? cached;

      try {
        cached = await DatabaseService.instance
            .getLatestWeather(_selectedCity.name);
      } catch (databaseError) {
        debugPrint('Database error: $databaseError');
      }

      if (!mounted) return;

      setState(() {
        _cachedWeather = cached;
        _isLoading = false;

        if (cached == null) {
          _errorMessage =
          'Unable to load weather. Please check your internet connection.';
        }
      });
    }
  }

  // Load favorite status from SQLite.
  Future<void> loadFavoriteStatus({
    bool saveIfMissing = false,
  }) async {
    try {
      var cities =
      await DatabaseService.instance.getSavedCities();

      var matches = cities.where(
            (city) =>
        city.name.toLowerCase() ==
            _selectedCity.name.toLowerCase() &&
            city.adminName.toLowerCase() ==
                _selectedCity.adminName.toLowerCase(),
      );

      if (matches.isEmpty && saveIfMissing) {
        await DatabaseService.instance.saveCity(_selectedCity);

        cities =
        await DatabaseService.instance.getSavedCities();

        matches = cities.where(
              (city) =>
          city.name.toLowerCase() ==
              _selectedCity.name.toLowerCase() &&
              city.adminName.toLowerCase() ==
                  _selectedCity.adminName.toLowerCase(),
        );
      }

      final savedCity =
      matches.isEmpty ? null : matches.first;

      if (!mounted) return;

      setState(() {
        _selectedCityId = savedCity?.id;
        _isFavorite = savedCity?.isFavorite ?? false;
      });
    } catch (e) {
      debugPrint('Favorite status error: $e');
    }
  }

  // Add or remove the selected city from favorites.
  Future<void> toggleFavorite() async {
    try {
      if (_selectedCityId == null) {
        await loadFavoriteStatus(saveIfMissing: true);
      }

      final cityId = _selectedCityId;

      if (cityId == null) return;

      final newFavoriteStatus = !_isFavorite;

      await DatabaseService.instance.updateFavorite(
        cityId,
        newFavoriteStatus,
      );

      await loadFavoriteStatus();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            newFavoriteStatus
                ? '${_selectedCity.name} added to favorites'
                : '${_selectedCity.name} removed from favorites',
          ),
          duration: const Duration(seconds: 2),
        ),
      );
    } catch (e) {
      debugPrint('Favorite update error: $e');
    }
  }

  // Handle city selection from Search or Favorites.
  Future<void> onCitySelected(CityModel city) async {
    setState(() {
      _selectedCity = city;
      _weather = null;
      _cachedWeather = null;
      _selectedIndex = 0;
      _isFavorite = false;
      _selectedCityId = null;
    });

    await loadFavoriteStatus(saveIfMissing: true);
    await fetchWeather();
  }

  // Detect current Pakistani location manually.
  Future<void> detectCurrentLocation() async {
    if (_isDetectingLocation) return;

    setState(() {
      _isDetectingLocation = true;
    });

    try {
      final city = await _locationService.getPakistanCity();

      if (!mounted) return;

      setState(() {
        _selectedCity = city;
        _weather = null;
        _cachedWeather = null;
        _selectedIndex = 0;
        _isFavorite = false;
        _selectedCityId = null;
      });

      await fetchWeather();
      await loadFavoriteStatus(saveIfMissing: true);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            e.toString().replaceFirst('Exception: ', ''),
          ),
          backgroundColor: Colors.redAccent,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isDetectingLocation = false;
        });
      }
    }
  }

  // Get live or cached numerical weather values.
  // Accepts int or double values from the weather model.
  double? getWeatherValue(String key, num? liveValue) {
    if (liveValue != null) {
      return liveValue.toDouble();
    }

    final value = _cachedWeather?[key];

    if (value is num) {
      return value.toDouble();
    }

    return null;
  }

  String getTemperature() {
    final temperature = getWeatherValue(
      'temperature',
      _weather?.temperature,
    );

    return temperature == null
        ? '--'
        : temperature.toStringAsFixed(0);
  }

  String getDescription() {
    if (_weather != null) {
      return _weather!.weatherDescription;
    }

    return _cachedWeather?['description']?.toString() ??
        'Weather unavailable';
  }

  String getFeelsLike() {
    if (_weather != null) {
      return _weather!.feelsLike.toStringAsFixed(1);
    }

    final value = _cachedWeather?['feelsLike'];

    if (value is num) {
      return value.toStringAsFixed(1);
    }

    return '--';
  }

  // Select an icon based on the weather description.
  IconData getWeatherIcon() {
    final description = getDescription().toLowerCase();

    if (description.contains('rain') ||
        description.contains('drizzle')) {
      return Icons.cloudy_snowing;
    }

    if (description.contains('storm') ||
        description.contains('thunder')) {
      return Icons.thunderstorm;
    }

    if (description.contains('snow') ||
        description.contains('ice')) {
      return Icons.ac_unit;
    }

    if (description.contains('fog') ||
        description.contains('mist')) {
      return Icons.foggy;
    }

    if (description.contains('cloud')) {
      return Icons.cloud;
    }

    return Icons.wb_sunny_rounded;
  }

  // Reusable weather detail card.
  Widget buildWeatherDetails(
      String title,
      String value,
      String unit,
      IconData icon,
      ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF142D4C),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            color: const Color(0xFF43B7FF),
            size: 25,
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white60,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            '$value $unit',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // Current weather dashboard.
  Widget buildWeatherHome() {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(
          color: Color(0xFF43B7FF),
        ),
      );
    }

    if (_weather == null && _cachedWeather == null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.cloud_off,
                color: Colors.white54,
                size: 65,
              ),
              const SizedBox(height: 15),
              Text(
                _errorMessage ?? 'Weather unavailable',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: fetchWeather,
                icon: const Icon(Icons.refresh),
                label: const Text('Try Again'),
              ),
            ],
          ),
        ),
      );
    }

    final humidity = getWeatherValue(
      'humidity',
      _weather?.humidity,
    );

    final wind = getWeatherValue(
      'windSpeed',
      _weather?.windSpeed,
    );

    final pressure = getWeatherValue(
      'pressure',
      _weather?.pressure,
    );

    final visibility = getWeatherValue(
      'visibility',
      _weather?.visibility,
    );

    return RefreshIndicator(
      onRefresh: fetchWeather,
      color: const Color(0xFF43B7FF),
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // City header.
          Row(
            children: [
              const Icon(
                Icons.location_on,
                color: Color(0xFF43B7FF),
              ),
              const SizedBox(width: 7),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _selectedCity.name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '${_selectedCity.adminName}, Pakistan',
                      style: const TextStyle(
                        color: Colors.white60,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: _isDetectingLocation
                    ? null
                    : detectCurrentLocation,
                tooltip: 'Detect current location',
                icon: _isDetectingLocation
                    ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Color(0xFF43B7FF),
                  ),
                )
                    : const Icon(
                  Icons.my_location,
                  color: Color(0xFF43B7FF),
                ),
              ),
              IconButton(
                onPressed: fetchWeather,
                tooltip: 'Refresh weather',
                icon: const Icon(
                  Icons.refresh,
                  color: Colors.white,
                ),
              ),
            ],
          ),

          const SizedBox(height: 25),

          // Current weather widget.
          if (_weather != null)
            CurrentWeather(
              weather: _weather!,
              isFavorite: _isFavorite,
              onFavoritePressed: toggleFavorite,
            )
          else
            Container(
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF1769AA),
                    Color(0xFF12365D),
                  ],
                ),
                borderRadius: BorderRadius.circular(25),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      IconButton(
                        onPressed: toggleFavorite,
                        icon: Icon(
                          _isFavorite
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: _isFavorite
                              ? Colors.redAccent
                              : Colors.white,
                        ),
                      ),
                    ],
                  ),
                  Icon(
                    getWeatherIcon(),
                    color: const Color(0xFFFFD166),
                    size: 85,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    '${getTemperature()}°',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 65,
                    ),
                  ),
                  Text(
                    getDescription(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 19,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Feels like ${getFeelsLike()}°C',
                    style: const TextStyle(
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),

          const SizedBox(height: 28),

          const Text(
            'Weather Details',
            style: TextStyle(
              color: Colors.white,
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 15),

          // Weather information grid.
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 13,
            mainAxisSpacing: 13,
            childAspectRatio: 1.35,
            children: [
              buildWeatherDetails(
                'Humidity',
                humidity?.toStringAsFixed(0) ?? '--',
                '%',
                Icons.water_drop,
              ),
              buildWeatherDetails(
                'Wind Speed',
                wind?.toStringAsFixed(1) ?? '--',
                'km/h',
                Icons.air,
              ),
              buildWeatherDetails(
                'Pressure',
                pressure?.toStringAsFixed(0) ?? '--',
                'hPa',
                Icons.speed,
              ),
              buildWeatherDetails(
                'Visibility',
                visibility?.toStringAsFixed(1) ?? '--',
                'km',
                Icons.visibility,
              ),
            ],
          ),

          const SizedBox(height: 25),

          if (_cachedWeather != null)
            const Text(
              'Showing saved weather data. Connect to the internet for updates.',
              style: TextStyle(
                color: Colors.orangeAccent,
                fontSize: 12,
              ),
            )
          else
            Text(
              'Last checked: ${DateFormat('hh:mm a').format(DateTime.now())}',
              style: const TextStyle(
                color: Colors.white54,
                fontSize: 12,
              ),
            ),

          const SizedBox(height: 15),

          const Center(
            child: Text(
              'Weather data provided by WeatherAPI.com',
              style: TextStyle(
                color: Colors.white38,
                fontSize: 11,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      buildWeatherHome(),
      SearchScreen(
        onCitySelected: onCitySelected,
      ),
      ForecastScreen(
        city: _selectedCity,
      ),
      FavoritesScreen(
        onCitySelected: onCitySelected,
      ),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF081B33),
      body: SafeArea(
        child: IndexedStack(
          index: _selectedIndex,
          children: pages,
        ),
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF102945),
        indicatorColor:
        const Color(0xFF43B7FF).withOpacity(0.2),
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.cloud),
            label: 'Weather',
          ),
          NavigationDestination(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month),
            label: 'Forecast',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
        ],
      ),
    );
  }
}
