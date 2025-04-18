import 'package:finalproject/database/db_connection.dart';
import 'package:finalproject/models/album_db_result.dart';
import 'package:finalproject/models/album_model.dart';

class AlbumDbHelper {
  // Album CRUD Operations
  // All methods returns a AlbumDBResult object with result messages
  Future<AlbumDBResult> insertAlbum(AlbumModel album) async {
    final db = await DBConnection.dbRecipeApp.recipeAppDatabase;
    try {
      // db.insert: can take a Map as Row, with key as column name and value as value
      int albumId = await db.insert('albums', album.toDBRecord());
      if (albumId > 0) {
        // Insert succeeds
        return AlbumDBResult(
            isSuccess: true,
            message: "Album inserted successfully with ID $albumId",
            albumList: []);
      } else {
        // Insert fails
        return AlbumDBResult(
            isSuccess: false, message: "Failed to insert album", albumList: []);
      }
    } catch (e) {
      return AlbumDBResult(
          isSuccess: false, message: "Error: $e", albumList: []);
    }
  }

  Future<AlbumDBResult> readAllAlbums() async {
    final db = await DBConnection.dbRecipeApp.recipeAppDatabase;

    try {
      final data = await db.query('albums');
      if (data.isNotEmpty) {
        // Convert record map to AlbumModel object
        List<AlbumModel> albums =
            data.map((e) => AlbumModel.fromDBRecord(e)).toList();
        // Read success
        return AlbumDBResult(
            isSuccess: true,
            message: "Albums Retrived Successfully",
            albumList: albums);
      } else {
        // Read fails
        return AlbumDBResult(
            isSuccess: false, message: "No Album Found", albumList: []);
      }
    } catch (e) {
      return AlbumDBResult(
          isSuccess: false, message: "Error: $e", albumList: []);
    }
  }

  Future<AlbumDBResult> readAlbumById(int id) async {
    final db = await DBConnection.dbRecipeApp.recipeAppDatabase;

    try {
      final data = await db.query(
        'albums',
        where: 'albumId = ?',
        whereArgs: [id],
      );
      if (data.isNotEmpty) {
        // Convert record map to AlbumModel object
        List<AlbumModel> albums =
            data.map((e) => AlbumModel.fromDBRecord(e)).toList();
        // Read succeeds
        return AlbumDBResult(
            isSuccess: true,
            message: "Album Retrived Successfully",
            albumList: albums);
      } else {
        // Read fails
        return AlbumDBResult(
            isSuccess: false,
            message: "No Matching album Found",
            albumList: []);
      }
    } catch (e) {
      return AlbumDBResult(
          isSuccess: false, message: "Error: $e", albumList: []);
    }
  }

  Future<AlbumDBResult> updateAlbum(AlbumModel album) async {
    final db = await DBConnection.dbRecipeApp.recipeAppDatabase;

    try {
      int id = album.id!;
      int rowsAffected = await db.update(
        'albums',
        album.toDBRecord(),
        where: 'albumId = ?',
        whereArgs: [id],
      );
      if (rowsAffected > 0) {
        // Update succeeds
        return AlbumDBResult(
            isSuccess: true,
            message: "Album updated Successfully",
            albumList: []);
      } else {
        // Update fails
        return AlbumDBResult(
            isSuccess: false,
            message: "No Matching Record Found",
            albumList: []);
      }
    } catch (e) {
      return AlbumDBResult(
          isSuccess: false, message: "Error: $e", albumList: []);
    }
  }

  Future<AlbumDBResult> deleteAlbum(int id) async {
    final db = await DBConnection.dbRecipeApp.recipeAppDatabase;

    try {
      int rowsDeleted = await db.delete(
        'albums',
        where: 'albumId = ?',
        whereArgs: [id],
      );
      if (rowsDeleted > 0) {
        // Delete succeeds
        return AlbumDBResult(
            isSuccess: true,
            message: "Album deleted Successfully",
            albumList: []);
      } else {
        // Delete fails
        return AlbumDBResult(
            isSuccess: false,
            message: "No Matching Record Found",
            albumList: []);
      }
    } catch (e) {
      return AlbumDBResult(
          isSuccess: false, message: "Error: $e", albumList: []);
    }
  }
}
