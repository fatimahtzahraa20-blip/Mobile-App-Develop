
import 'package:flutter/material.dart';

import '../models/city_model.dart';
import '../services/database_service.dart';

class FavoritesScreen extends StatefulWidget {
  final ValueChanged<CityModel> onCitySelected;

  const FavoritesScreen({
    super.key,
    required this.onCitySelected,
  });

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  late Future<List<CityModel>> _citiesFuture;

  @override
  void initState() {
    super.initState();
    _citiesFuture = loadCities();
  }

  Future<List<CityModel>> loadCities() {
    return DatabaseService.instance.getSavedCities();
  }

  Future<void> refreshCities() async {
    final future = loadCities();

    setState(() {
      _citiesFuture = future;
    });

    await future;
  }

  Future<void> toggleFavorite(CityModel city) async {
    if (city.id == null) return;

    await DatabaseService.instance.updateFavorite(
      city.id!,
      !city.isFavorite,
    );

    await refreshCities();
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
          'Favorite Cities',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        actions: [
          IconButton(
            onPressed: refreshCities,
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh cities',
          ),
        ],
      ),

      body: FutureBuilder<List<CityModel>>(
        future: _citiesFuture,

        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(
                color: Color(0xFF43B7FF),
              ),
            );
          }

          if (snapshot.hasError) {
            return const Center(
              child: Text(
                'Unable to load saved cities.',
                style: TextStyle(color: Colors.white70),
              ),
            );
          }

          final cities = snapshot.data ?? [];

          final favorites = cities
              .where((city) => city.isFavorite)
              .toList();

          final otherCities = cities
              .where((city) => !city.isFavorite)
              .toList();

          if (cities.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(25),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.location_city,
                      size: 65,
                      color: Colors.white24,
                    ),

                    SizedBox(height: 15),

                    Text(
                      'No saved cities yet.',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 8),

                    Text(
                      'Search for a city to add it here.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white54,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: refreshCities,
            color: const Color(0xFF43B7FF),

            child: ListView(
              padding: const EdgeInsets.all(20),

              children: [
                const Text(
                  'Your Favorites',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                if (favorites.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 15),
                    child: Text(
                      'You have not marked any cities as favorites.',
                      style: TextStyle(color: Colors.white54),
                    ),
                  ),

                ...favorites.map(
                      (city) => buildCityCard(city),
                ),

                const SizedBox(height: 25),

                const Text(
                  'Other Saved Cities',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                if (otherCities.isEmpty)
                  const Text(
                    'All saved cities are in your favorites.',
                    style: TextStyle(color: Colors.white54),
                  ),

                ...otherCities.map(
                      (city) => buildCityCard(city),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget buildCityCard(CityModel city) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),

      decoration: BoxDecoration(
        color: const Color(0xFF142D4C),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white10),
      ),

      child: ListTile(
        onTap: () => widget.onCitySelected(city),

        leading: const CircleAvatar(
          backgroundColor: Color(0xFF20476C),
          child: Icon(
            Icons.location_on,
            color: Color(0xFF43B7FF),
          ),
        ),

        title: Text(
          city.name,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),

        subtitle: Text(
          '${city.adminName}, Pakistan',
          style: const TextStyle(
            color: Colors.white60,
            fontSize: 12,
          ),
        ),

        trailing: IconButton(
          onPressed: () => toggleFavorite(city),
          tooltip: city.isFavorite
              ? 'Remove from favorites'
              : 'Add to favorites',

          icon: Icon(
            city.isFavorite
                ? Icons.favorite
                : Icons.favorite_border,
            color: city.isFavorite
                ? Colors.redAccent
                : Colors.white60,
          ),
        ),
      ),
    );
  }
}
