
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

import '../models/city_model.dart';
import '../models/weather_model.dart';

class DatabaseService {
  static final DatabaseService instance =
  DatabaseService._internal();

  static Database? _database;

  DatabaseService._internal();

  // Get database instance
  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    _database = await _initDatabase();
    return _database!;
  }

  // Initialize SQLite database
  Future<Database> _initDatabase() async {
    final databasePath = await getDatabasesPath();

    final path = join(
      databasePath,
      'weatherwise.db',
    );

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createTables,
    );
  }

  // Create database tables
  Future<void> _createTables(
      Database db,
      int version,
      ) async {

    await db.execute('''
      CREATE TABLE cities (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        adminName TEXT,
        country TEXT NOT NULL,
        latitude REAL NOT NULL,
        longitude REAL NOT NULL,
        isFavorite INTEGER NOT NULL DEFAULT 0,
        UNIQUE(name, adminName)
      )
    ''');

    await db.execute('''
      CREATE TABLE weather_history (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        cityName TEXT NOT NULL,
        temperature REAL NOT NULL,
        humidity REAL NOT NULL,
        windSpeed REAL NOT NULL,
        description TEXT NOT NULL,
        time TEXT NOT NULL
      )
    ''');
  }

  // Insert or update a saved city
  Future<int> saveCity(CityModel city) async {
    final db = await database;

    return await db.insert(
      'cities',
      {
        'name': city.name,
        'adminName': city.adminName,
        'country': city.country,
        'latitude': city.latitude,
        'longitude': city.longitude,
        'isFavorite': city.isFavorite ? 1 : 0,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Get all saved cities
  Future<List<CityModel>> getSavedCities() async {
    final db = await database;

    final result = await db.query(
      'cities',
      orderBy: 'name ASC',
    );

    return result.map((item) {
      return CityModel.fromJson(item);
    }).toList();
  }

  // Get favorite cities
  Future<List<CityModel>> getFavoriteCities() async {
    final db = await database;

    final result = await db.query(
      'cities',
      where: 'isFavorite = ?',
      whereArgs: [1],
      orderBy: 'name ASC',
    );

    return result.map((item) {
      return CityModel.fromJson(item);
    }).toList();
  }

  // Update favorite status
  Future<int> updateFavorite(
      int id,
      bool isFavorite,
      ) async {
    final db = await database;

    return await db.update(
      'cities',
      {
        'isFavorite': isFavorite ? 1 : 0,
      },
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Delete saved city
  Future<int> deleteCity(int id) async {
    final db = await database;

    return await db.delete(
      'cities',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Save weather information in history
  Future<int> saveWeather(WeatherModel weather) async {
    final db = await database;

    return await db.insert(
      'weather_history',
      {
        'cityName': weather.cityName,
        'temperature': weather.temperature,
        'humidity': weather.humidity,
        'windSpeed': weather.windSpeed,
        'description': weather.weatherDescription,
        'time': weather.time.toIso8601String(),
      },
    );
  }

  // Get latest saved weather for a city
  Future<Map<String, dynamic>?> getLatestWeather(
      String cityName,
      ) async {
    final db = await database;

    final result = await db.query(
      'weather_history',
      where: 'cityName = ?',
      whereArgs: [cityName],
      orderBy: 'time DESC',
      limit: 1,
    );

    if (result.isEmpty) {
      return null;
    }

    return result.first;
  }

  // Get complete weather history
  Future<List<Map<String, dynamic>>> getWeatherHistory() async {
    final db = await database;

    return await db.query(
      'weather_history',
      orderBy: 'time DESC',
    );
  }

  // Delete old weather history
  Future<int> clearWeatherHistory() async {
    final db = await database;

    return await db.delete('weather_history');
  }
}
