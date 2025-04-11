import 'package:finalproject/database/album_db_helper.dart';
import 'package:finalproject/database/db_connection.dart';
import 'package:finalproject/database/dummy_data.dart';
import 'package:finalproject/database/recipe_db_helper.dart';
import 'package:finalproject/models/album_model.dart';
import 'package:finalproject/models/recipe_model.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart'; // Make sure you're using Flutter's testing package

void main() {
  // Initialize sqflite_common_ffi before using it
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;

  /////////////////////////////////////////////////////////////////////
  //////////////////// DB Setup Test //////////////////////////////////
  /////////////////////////////////////////////////////////////////////
  group('DBConnection Tests', () {
    test('Test if database is created and tables exist', () async {
      await DBConnection.dbRecipeApp.resetDatabase();
      // Get the database instance
      var db = await DBConnection.dbRecipeApp.recipeAppDatabase;

      // Check if the database exists
      expect(db, isNotNull);

      // Check if albums and recipes tables are created
      var albumsTableQuery = await db.rawQuery(
          'SELECT name FROM sqlite_master WHERE type="table" AND name="albums";');
      var recipesTableQuery = await db.rawQuery(
          'SELECT name FROM sqlite_master WHERE type="table" AND name="recipes";');

      expect(albumsTableQuery.isNotEmpty, true); // albums table should exist
      expect(recipesTableQuery.isNotEmpty, true); // recipes table should exist
    });

    test('Test initial data insertion (albums and recipes)', () async {
      await DBConnection.dbRecipeApp.resetDatabase();
      var db = await DBConnection.dbRecipeApp.recipeAppDatabase;

      // Fetch all albums
      var albumResults = await db.query('albums');
      expect(albumResults.length, dummyAlbums.length);

      // Fetch all recipes
      var recipeResults = await db.query('recipes');
      expect(recipeResults.length, dummyRecipes.length);

      // You can add more assertions based on specific data properties to ensure correctness.
    });
  });

  /////////////////////////////////////////////////////////////////////
  //////////////////// Album DB CRUD Test /////////////////////////////
  /////////////////////////////////////////////////////////////////////
  group('AlbumDbHelper Tests', () {
    final AlbumDbHelper albumDbHelper = AlbumDbHelper();

    setUp(() async {
      // Reset database before each test
      final db = await DBConnection.dbRecipeApp.recipeAppDatabase;
      await db.execute('DROP TABLE IF EXISTS recipes');
      await db.execute('DROP TABLE IF EXISTS albums');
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
    });

    test('Db exists', () async {
      final db = await DBConnection.dbRecipeApp.recipeAppDatabase;

      expect(db, isNotNull);
    });
    test('Insert Album returns success', () async {
      final result = await albumDbHelper
          .insertAlbum(AlbumModel(id: 1, name: "Test Album"));
      expect(result.isSuccess, true);
      expect(result.message.contains("Album inserted successfully"), true);
    });

    test('Read all albums after insert returns list', () async {
      await albumDbHelper
          .insertAlbum(AlbumModel(id: null, name: "First Album"));
      final result = await albumDbHelper.readAllAlbums();
      expect(result.isSuccess, true);
      expect(result.albumList.length, 1);
      expect(result.albumList.first.name, "First Album");
    });

    test('Read album by ID returns correct album', () async {
      final insertResult =
          await albumDbHelper.insertAlbum(AlbumModel(id: 1, name: "My Album"));
      final albums = await albumDbHelper.readAllAlbums();
      final id = albums.albumList.first.id!;

      final readResult = await albumDbHelper.readAlbumById(id);
      expect(readResult.isSuccess, true);
      expect(readResult.albumList.first.name, "My Album");
    });

    test('Update album works correctly', () async {
      await albumDbHelper.insertAlbum(AlbumModel(id: null, name: "Old Name"));
      final albums = await albumDbHelper.readAllAlbums();
      final updated =
          AlbumModel(id: albums.albumList.first.id, name: "New Name");
      final result = await albumDbHelper.updateAlbum(updated);
      expect(result.isSuccess, true);

      final updatedAlbum = await albumDbHelper.readAlbumById(updated.id!);
      expect(updatedAlbum.albumList.first.name, "New Name");
    });

    test('Delete album removes the record', () async {
      await albumDbHelper.insertAlbum(AlbumModel(id: null, name: "To Delete"));
      final albums = await albumDbHelper.readAllAlbums();
      final id = albums.albumList.first.id!;
      final deleteResult = await albumDbHelper.deleteAlbum(id);
      expect(deleteResult.isSuccess, true);

      final afterDelete = await albumDbHelper.readAlbumById(id);
      expect(afterDelete.isSuccess, false);
    });
  });

  /////////////////////////////////////////////////////////////////////
  //////////////////// Recipe db CRUD Test ////////////////////////////
  /////////////////////////////////////////////////////////////////////
  group('RecipeDbHelper Tests', () {
    final recipeHelper = RecipeDbHelper();
    final albumHelper = AlbumDbHelper();
    late int testAlbumId;

    setUp(() async {
      // Reset database before each test
      final db = await DBConnection.dbRecipeApp.recipeAppDatabase;
      await db.execute('DROP TABLE IF EXISTS recipes');
      await db.execute('DROP TABLE IF EXISTS albums');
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

      // Create a test album
      final insertResult =
          await albumHelper.insertAlbum(AlbumModel(name: 'Test Album'));
      final inserted = await albumHelper.readAllAlbums();
      testAlbumId = inserted.albumList.first.id!;
    });

    test('Insert Recipe', () async {
      final result = await recipeHelper.insertRecipe(
        RecipeModel(
          title: 'Test Recipe',
          coverImage: '',
          ingredients: [
            {"name": "beef shank", "amount": "500", "unit": "g"},
          ],
          instructions: 'Mix and cook.',
          steps: ['Mix', 'Cook'],
          albumId: testAlbumId,
        ),
      );
      expect(result.isSuccess, true);
      expect(result.message, contains('inserted'));
    });

    test('Read All Recipes', () async {
      final insertResult = await recipeHelper.insertRecipe(
        RecipeModel(
          title: 'Test Recipe',
          coverImage: '',
          ingredients: [
            {"name": "beef shank", "amount": "500", "unit": "g"},
          ],
          instructions: 'Mix and cook.',
          steps: ['Mix', 'Cook'],
          albumId: testAlbumId,
        ),
      );
      final result = await recipeHelper.readAllRecipes();
      expect(result.isSuccess, true);
      expect(result.recipeList.length, greaterThan(0));
    });

    test('Read Recipe by ID', () async {
      final insert = await recipeHelper.insertRecipe(
        RecipeModel(
          title: 'Test Recipe',
          coverImage: '',
          ingredients: [
            {"name": "beef shank", "amount": "500", "unit": "g"},
          ],
          instructions: 'Mix and cook.',
          steps: ['Mix', 'Cook'],
          albumId: testAlbumId,
        ),
      );

      final all = await recipeHelper.readAllRecipes();
      final recipeId = all.recipeList.first.id!;
      final result = await recipeHelper.readRecipeById(recipeId);

      expect(result.isSuccess, true);
      expect(result.recipeList.first.title, 'Test Recipe');
    });

    test('Update Recipe', () async {
      await recipeHelper.insertRecipe(
        RecipeModel(
          title: 'Test Recipe',
          coverImage: '',
          ingredients: [
            {"name": "beef shank", "amount": "500", "unit": "g"},
          ],
          instructions: 'Mix and cook.',
          steps: ['Mix', 'Cook'],
          albumId: testAlbumId,
        ),
      );
      final all = await recipeHelper.readAllRecipes();
      final recipe = all.recipeList.first;

      final updatedRecipe = RecipeModel(
        id: recipe.id,
        title: 'Updated Title',
        coverImage: '',
        ingredients: [
          {"name": "beef shank", "amount": "500", "unit": "g"},
        ],
        instructions: 'Mix and cook.',
        steps: ['Mix', 'Cook'],
        albumId: testAlbumId,
      );
      // recipe.copyWith(title: 'Updated Title');

      final result = await recipeHelper.updateRecipe(updatedRecipe);
      expect(result.isSuccess, true);

      final verify = await recipeHelper.readRecipeById(recipe.id!);
      expect(verify.recipeList.first.title, 'Updated Title');
    });

    test('Delete Recipe', () async {
      await recipeHelper.insertRecipe(
        RecipeModel(
          title: 'Test Recipe',
          coverImage: '',
          ingredients: [
            {"name": "beef shank", "amount": "500", "unit": "g"},
          ],
          instructions: 'Mix and cook.',
          steps: ['Mix', 'Cook'],
          albumId: testAlbumId,
        ),
      );
      final all = await recipeHelper.readAllRecipes();
      final recipeId = all.recipeList.first.id!;
      final result = await recipeHelper.deleteRecipe(recipeId);
      expect(result.isSuccess, true);
    });
  });
}
