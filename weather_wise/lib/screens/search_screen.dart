
import 'package:flutter/material.dart';

import '../models/city_model.dart';
import '../services/city_service.dart';
import '../services/database_service.dart';

class SearchScreen extends StatefulWidget {
  final ValueChanged<CityModel> onCitySelected;

  const SearchScreen({
    super.key,
    required this.onCitySelected,
  });

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController =
  TextEditingController();

  final CityService _cityService = CityService();

  List<CityModel> _cities = [];

  bool _isLoading = false;
  String? _errorMessage;
  bool _hasSearched = false;

  Future<void> searchCities(String query) async {
    if (query.trim().isEmpty) {
      setState(() {
        _cities = [];
        _hasSearched = false;
        _errorMessage = null;
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = null;
      _hasSearched = true;
    });

    try {
      final results = await _cityService.searchCities(query.trim());

      if (!mounted) return;

      setState(() {
        _cities = results;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _cities = [];
        _isLoading = false;
        _errorMessage = 'Unable to search cities. Check your internet connection.';
      });
    }
  }

  Future<void> selectCity(CityModel city) async {
    try {
      await DatabaseService.instance.saveCity(city);
    } catch (e) {
      debugPrint('Unable to save city: $e');
    }

    if (!mounted) return;

    widget.onCitySelected(city);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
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
          'Search City',
          style: TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Find Weather in Pakistan',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Search for a city to check its latest weather.',
                style: TextStyle(
                  color: Colors.white60,
                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 24),

              // Search Field
              TextField(
                controller: _searchController,

                style: const TextStyle(
                  color: Colors.white,
                ),

                textInputAction: TextInputAction.search,

                onSubmitted: searchCities,

                decoration: InputDecoration(
                  hintText: 'Enter city name...',
                  hintStyle: const TextStyle(
                    color: Colors.white54,
                  ),

                  prefixIcon: const Icon(
                    Icons.search,
                    color: Color(0xFF43B7FF),
                  ),

                  suffixIcon: IconButton(
                    icon: const Icon(
                      Icons.arrow_forward,
                      color: Color(0xFF43B7FF),
                    ),
                    onPressed: () {
                      searchCities(_searchController.text);
                    },
                  ),

                  filled: true,
                  fillColor: const Color(0xFF142D4C),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),

                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(
                      color: Colors.white12,
                    ),
                  ),

                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(
                      color: Color(0xFF43B7FF),
                      width: 1.5,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 28),

              const Text(
                'Search Results',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 14),

              Expanded(
                child: _buildSearchResults(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchResults() {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(
          color: Color(0xFF43B7FF),
        ),
      );
    }

    if (_errorMessage != null) {
      return Center(
        child: Text(
          _errorMessage!,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.redAccent,
            fontSize: 14,
          ),
        ),
      );
    }

    if (_cities.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              _hasSearched
                  ? Icons.location_off
                  : Icons.location_city,
              size: 55,
              color: Colors.white24,
            ),

            const SizedBox(height: 14),

            Text(
              _hasSearched
                  ? 'No Pakistani cities found.'
                  : 'Search for a Pakistani city',
              style: const TextStyle(
                color: Colors.white60,
                fontSize: 15,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.separated(
      itemCount: _cities.length,

      separatorBuilder: (context, index) {
        return const SizedBox(height: 12);
      },

      itemBuilder: (context, index) {
        final city = _cities[index];

        return InkWell(
          onTap: () => selectCity(city),

          borderRadius: BorderRadius.circular(16),

          child: Container(
            padding: const EdgeInsets.all(16),

            decoration: BoxDecoration(
              color: const Color(0xFF142D4C),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: Colors.white12,
              ),
            ),

            child: Row(
              children: [
                Container(
                  height: 46,
                  width: 46,

                  decoration: BoxDecoration(
                    color: const Color(0xFF43B7FF)
                        .withOpacity(0.15),
                    borderRadius: BorderRadius.circular(13),
                  ),

                  child: const Icon(
                    Icons.location_on,
                    color: Color(0xFF43B7FF),
                  ),
                ),

                const SizedBox(width: 14),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,

                    children: [
                      Text(
                        city.name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 5),

                      Text(
                        city.adminName.isNotEmpty
                            ? '${city.adminName}, Pakistan'
                            : 'Pakistan',

                        style: const TextStyle(
                          color: Colors.white60,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),

                const Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.white54,
                  size: 16,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
