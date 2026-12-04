
import 'dart:convert';

import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;

import '../models/city_model.dart';

class LocationService {
  Future<bool> isLocationEnabled() async {
    return await Geolocator.isLocationServiceEnabled();
  }

  Future<LocationPermission> checkPermission() async {
    LocationPermission permission =
    await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    return permission;
  }

  Future<Position> getCurrentLocation() async {
    final serviceEnabled = await isLocationEnabled();

    if (!serviceEnabled) {
      throw Exception('Please enable your device location.');
    }

    final permission = await checkPermission();

    if (permission == LocationPermission.denied) {
      throw Exception('Location permission was denied.');
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception(
        'Location permission is permanently denied. Enable it in app settings.',
      );
    }

    return await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        timeLimit: Duration(seconds: 20),
      ),
    );
  }

  Future<CityModel> getPakistanCity() async {
    final position = await getCurrentLocation();

    final uri = Uri.https(
      'api.bigdatacloud.net',
      '/data/reverse-geocode-client',
      {
        'latitude': position.latitude.toString(),
        'longitude': position.longitude.toString(),
        'localityLanguage': 'en',
      },
    );

    final response = await http.get(uri).timeout(
      const Duration(seconds: 20),
    );

    if (response.statusCode != 200) {
      throw Exception('Unable to identify your current city.');
    }

    final data = jsonDecode(response.body)
    as Map<String, dynamic>;

    final countryCode = data['countryCode']?.toString();

    if (countryCode != 'PK') {
      throw Exception(
        'Your current location is outside Pakistan. WeatherWise supports Pakistani cities only.',
      );
    }

    final cityName =
    data['city']?.toString().trim().isNotEmpty == true
        ? data['city'].toString()
        : data['locality']?.toString().trim() ?? '';

    if (cityName.isEmpty) {
      throw Exception(
        'Could not identify a city at your current location. Please search manually.',
      );
    }

    return CityModel(
      name: cityName,
      adminName: data['principalSubdivision']?.toString() ?? '',
      country: 'Pakistan',
      latitude: position.latitude,
      longitude: position.longitude,
    );
  }

  Future<void> openLocationSettings() async {
    await Geolocator.openLocationSettings();
  }

  Future<void> openAppSettings() async {
    await Geolocator.openAppSettings();
  }
}
