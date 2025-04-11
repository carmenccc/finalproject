import 'package:finalproject/database/recipe_db_helper.dart';
import 'package:finalproject/models/recipe_db_result.dart';
import 'package:flutter/foundation.dart';
import '../models/recipe_model.dart';

class RecipeProvider with ChangeNotifier {
  List<RecipeModel> _allRecipes = [];
  final RecipeDbHelper _db = RecipeDbHelper();

  List<RecipeModel> get allRecipes => _allRecipes;

  Future<String?> loadAllRecipes() async {
    RecipeDBResult result = await _db.readAllRecipes();
    if (result.isSuccess) {
      _allRecipes = result.recipeList;
      notifyListeners();
      return null;
    } else {
      return result.message;
    }
  }

  Future<RecipeDBResult> addRecipe(RecipeModel recipe) async {
    RecipeDBResult result = await _db.insertRecipe(recipe);

    if (result.isSuccess) {
      await loadAllRecipes();
    }

    return result;
  }

  Future<String?> deleteRecipe(int id) async {
    RecipeDBResult result = await _db.deleteRecipe(id);

    if (result.isSuccess) {
      return await loadAllRecipes();
    } else {
      return result.message;
    }
  }

  Future<String?> updateRecipe(RecipeModel recipe) async {
    RecipeDBResult result = await _db.updateRecipe(recipe);

    if (result.isSuccess) {
      return await loadAllRecipes();
    } else {
      return result.message;
    }
  }

  RecipeModel? getRecipeById(int id) {
    try {
      return _allRecipes.firstWhere((r) => r.id == id);
    } catch (e) {
      return null;
    }
  }

  // Future<List<RecipeModel>> loadRecipesByAlbum(int albumId) async {
  //   // Filter recipes of specified album
  //   return _allRecipes.where((recipe) => recipe.albumId == albumId).toList();
  //   // notifyListeners();
  // }
}
