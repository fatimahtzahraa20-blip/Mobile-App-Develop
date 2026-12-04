import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/city_model.dart';
import '../models/weather_model.dart';

class DatabaseService {
  DatabaseService._privateConstructor();

  static final DatabaseService instance =
  DatabaseService._privateConstructor();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'weather_wise.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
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
      },
    );
  }

  Future<int> insertCity(CityModel city) async {
    final db = await database;

    return await db.insert(
      'cities',
      city.toMap()..remove('id'),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<CityModel>> getSavedCities() async {
    final db = await database;

    final result = await db.query(
      'cities',
      orderBy: 'name ASC',
    );

    return result.map((map) => CityModel.fromJson(map)).toList();
  }

  Future<int> updateFavorite(int id, bool isFavorite) async {
    final db = await database;

    return await db.update(
      'cities',
      {'isFavorite': isFavorite ? 1 : 0},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<List<CityModel>> getFavoriteCities() async {
    final db = await database;

    final result = await db.query(
      'cities',
      where: 'isFavorite = ?',
      whereArgs: [1],
      orderBy: 'name ASC',
    );

    return result.map((map) => CityModel.fromJson(map)).toList();
  }

  Future<int> deleteCity(int id) async {
    final db = await database;

    return await db.delete(
      'cities',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<void> closeDatabase() async {
    if (_database != null) {
      await _database!.close();
      _database = null;
    }
  }
}
