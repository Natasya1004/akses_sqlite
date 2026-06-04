import 'dart:async';
import 'package:akses_sqlite/models/city.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DbHelperCity {
  // Membuka atau membuat database riau_cities.db
  static Future<Database> db() async {
    String path = await getDatabasesPath();
    final database = openDatabase(
      join(path, 'riau_cities.db'),
      onCreate: (database, version) async {
        await _createTable(database);
      },
      version: 1,
    );
    return database;
  }

  // Membuat tabel city baru
  static Future<void> _createTable(Database db) async {
    await db.execute('''
      CREATE TABLE city (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        capital TEXT,
        leader TEXT,
        area TEXT,
        population TEXT,
        subdistrict TEXT,
        urbanVillage TEXT,
        village TEXT,
        officialWebsite TEXT
      )
      ''');
  }

  // Ambil semua data kota (READ)
  static Future<List<City>> getCityList() async {
    final Database db = await DbHelperCity.db();
    final List<Map<String, dynamic>> maps = await db.query(
      'city',
      orderBy: 'name',
    );
    return List.generate(maps.length, (i) => City.forMap(maps[i]));
  }

  // Tambah data kota baru (CREATE)
  static Future<int> insert(City city) async {
    final db = await DbHelperCity.db();
    return await db.insert(
      'city',
      city.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Edit data kota (UPDATE)
  static Future<int> update(City city) async {
    final db = await DbHelperCity.db();
    return await db.update(
      'city',
      city.toMap(),
      where: 'id=?',
      whereArgs: [city.id],
    );
  }

  // Hapus data kota (DELETE)
  static Future<int> delete(int id) async {
    final db = await DbHelperCity.db();
    return await db.delete('city', where: 'id=?', whereArgs: [id]);
  }
}
