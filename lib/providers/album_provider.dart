import 'package:finalproject/database/album_db_helper.dart';
import 'package:finalproject/models/album_db_result.dart';
import 'package:finalproject/models/album_model.dart';
import 'package:flutter/widgets.dart';

class AlbumProvider with ChangeNotifier {
  final AlbumDbHelper _db = AlbumDbHelper();
  // Store a list of all abums loaded from database
  List<AlbumModel> _allAlbums = [];

  List<AlbumModel> get allAlbums => _allAlbums;

  /// Load all albums into context
  /// Return a string error message if unsuccessful
  // Call this method by context.read<AlbumProvider>().loadAllAlbums();
  Future<String?> loadAllAlbums() async {
    AlbumDBResult result = await _db.readAllAlbums();
    if (result.isSuccess) {
      _allAlbums = result.albumList;
      // This method will notify the listner widgets to rebuild UI
      notifyListeners();
      return null;
    } else {
      return result.message;
    }
  }

  /* CRUD operations on an album */
  /// All the below methods will call loadAllAlbums() on success to notify listener widgtes

  /// Insert a new album
  /// Return a string error message if unsuccessful
  Future<String?> addAlbum(AlbumModel album) async {
    AlbumDBResult result = await _db.insertAlbum(album);

    if (result.isSuccess) {
      return await loadAllAlbums();
    } else {
      return result.message;
    }
  }

  /// Delete an album
  /// Return a string error message if unsuccessful
  Future<String?> deleteAlbum(int id) async {
    AlbumDBResult result = await _db.deleteAlbum(id);

    if (result.isSuccess) {
      return await loadAllAlbums();
    } else {
      return result.message;
    }
  }

  /// Update an existing album
  /// Return a string error message if unsuccessful
  Future<String?> updateAlbum(AlbumModel album) async {
    AlbumDBResult result = await _db.updateAlbum(album);

    if (result.isSuccess) {
      return await loadAllAlbums();
    } else {
      return result.message;
    }
  }
}
