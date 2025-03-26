import 'package:finalproject/models/album_model.dart';
import 'package:finalproject/models/recipe_model.dart';
import 'package:flutter/material.dart';

class RecipeProvider with ChangeNotifier {
  List<Recipe> _recipes = [];
  List<Album> _albums = [];
  /** Dummy data here */

  List<Recipe> get recipes => _recipes;
  List<Album> get albums => _albums;

  // Fetch all albums
  Future<void> fetchAlbums() async {
    //_albums = await RecipeService.getAlbums();
    notifyListeners();
  }

  // Add a new album
  Future<void> addAlbum(Album album) async {
    //await RecipeService.insertAlbum(album);
    //_albums.add(album);
    notifyListeners();
  }

  // Fetch all recipes by albumId
  Future<void> fetchRecipesByAlbumId(int albumId) async {
    // _recipes = await RecipeService.getRecipesByAlbum(albumId);
    notifyListeners();
  }

  // Add a new recipe
  Future<void> addRecipe(Recipe recipe) async {
    //await RecipeService.insertRecipe(recipe);
    //_recipes.add(recipe);
    notifyListeners();
  }

  // Update an existing recipe
  Future<void> updateRecipe(Recipe recipe) async {
    // await RecipeService.updateRecipe(recipe);
    // final index = _recipes.indexWhere((r) => r.id == recipe.id);
    // if (index != -1) {
    //   _recipes[index] = recipe; // Update the recipe in the list
    //   notifyListeners();
    // }
  }

  // Delete a recipe
  Future<void> deleteRecipe(int id) async {
    // await RecipeService.deleteRecipe(id);
    // _recipes.removeWhere((recipe) => recipe.id == id);  // Remove from the list
    // notifyListeners();
  }
}
