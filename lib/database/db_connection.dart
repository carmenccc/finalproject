import 'dart:convert';
import 'dart:io';

import 'package:finalproject/database/dummy_data.dart';
import 'package:finalproject/models/album_model.dart';
import 'package:finalproject/models/recipe_model.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DBConnection {
  // Creates a Singleton Instance of the DBConnection class
  // by calling a private constructor
  static final DBConnection dbRecipeApp = DBConnection._init();

  // Stores database connection
  static Database? _database;

  DBConnection._init();

  Future<Database> get recipeAppDatabase async {
    // (ensures only one instance in the entire app)
    if (_database != null) return _database!;
    _database = await _getDB();
    return _database!;
  }

  Future<Database> _getDB() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath,
        'RecipeApp_database.db'); // database folder path + name of the database file

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDatabase, // Call back funcion that creates the database
    );
  }

  Future<void> _createDatabase(Database db, int version) async {
    await db.execute('''
      CREATE TABLE albums (
        albumId INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL
      );
    ''');

    await db.execute('''
      CREATE TABLE recipes (
        recipeId INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        coverImage TEXT,
        ingredients TEXT,
        instructions TEXT,
        steps TEXT,
        albumId INTEGER,
        FOREIGN KEY(albumId) REFERENCES albums(albumId) ON DELETE CASCADE
      );
    ''');

    // Seeding initial data
    await _seedData(db);
  }

  // Seed initial data with data from ./lib/database/dummy_data.dart
  Future<void> _seedData(Database db) async {
    // Insert albums
    for (AlbumModel album in dummyAlbums) {
      await db.insert('albums', {'albumId': album.id, 'name': album.name});
    }

    // Insert recipes
    for (RecipeModel recipe in dummyRecipes) {
      await db.insert('recipes', {
        'recipeId': recipe.id,
        'title': recipe.title,
        'coverImage': recipe.coverImage,
        'ingredients': jsonEncode(recipe.ingredients),
        'instructions': recipe.instructions,
        'steps': jsonEncode(recipe.steps),
        'albumId': recipe.albumId,
      });
    }
  }

  // TEMP: reset all data to the original dummy_data
  Future<void> resetDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'RecipeApp_database.db');

    // Delete the existing database file
    await deleteDatabase(path);

    // Reset the database instance so it gets re-initialized
    _database = null;

    // Recreate the database (will trigger _createDatabase with dummy data)
    await recipeAppDatabase;

    print('✅ Database reset and reinitialized.');
  }

  // TEMP: download db file
  static Future<void> downloadDbFile() async {
    // Ensure the database instance exist
    var db = await DBConnection.dbRecipeApp.recipeAppDatabase;

    final dbPath = await getDatabasesPath();
    final dbFile =
        File('${dbPath}/RecipeApp_database.db'); // replace with your DB name

    if (await dbFile.exists()) print('📕dbFile exists');
    // Downloads folder path on Android
    final downloadsDir = Directory('/storage/emulated/0/Download');

    if (await downloadsDir.exists()) {
      final exportPath = '${downloadsDir.path}/recipes_copy.db';
      await dbFile.copy(exportPath);
      print('✅ DB copied to: $exportPath');
    } else {
      print('❌ Downloads directory not found');
    }
  }
}
