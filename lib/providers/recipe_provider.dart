import 'package:finalproject/database/recipe_db_helper.dart';
import 'package:finalproject/models/recipe_db_result.dart';
import 'package:flutter/foundation.dart';
import '../models/recipe_model.dart';

class RecipeProvider with ChangeNotifier {
  // Store a list of all recipes loaded from database
  List<RecipeModel> _allRecipes = [];
  final RecipeDbHelper _db = RecipeDbHelper();

  List<RecipeModel> get allRecipes => _allRecipes;

  /// Load all recipes into context
  /// Return a string error message if unsuccessful
  // Call this method by context.read<RecipeProvider>().loadAllRecipes();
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

  /* CRUD operations on a recipe */
  /// All the below methods will call loadAllAlbums() on success to notify listener widgtes

  /// Insert a new recipe
  /// Return a RecipeDBResult that contains the inserted recipe
  Future<RecipeDBResult> addRecipe(RecipeModel recipe) async {
    RecipeDBResult result = await _db.insertRecipe(recipe);

    if (result.isSuccess) {
      await loadAllRecipes();
    }

    return result;
  }

  /// Delete an recipe
  /// Return a string error message if unsuccessful
  Future<String?> deleteRecipe(int id) async {
    RecipeDBResult result = await _db.deleteRecipe(id);

    if (result.isSuccess) {
      return await loadAllRecipes();
    } else {
      return result.message;
    }
  }

  /// Update an existing recipe
  /// Return a string error message if unsuccessful
  Future<String?> updateRecipe(RecipeModel recipe) async {
    RecipeDBResult result = await _db.updateRecipe(recipe);

    if (result.isSuccess) {
      return await loadAllRecipes();
    } else {
      return result.message;
    }
  }

  /// Get an recipe by id
  /// Return a RecipeModel if unsuccessful
  /// Return null if not found
  RecipeModel? getRecipeById(int id) {
    try {
      return _allRecipes.firstWhere((r) => r.id == id);
    } catch (e) {
      return null;
    }
  }
}
