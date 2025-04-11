import 'package:finalproject/database/db_connection.dart';
import 'package:finalproject/models/recipe_db_result.dart';
import 'package:finalproject/models/recipe_model.dart';

class RecipeDbHelper {
  // CRUD
  Future<RecipeDBResult> insertRecipe(RecipeModel recipe) async {
    final db = await DBConnection.dbRecipeApp.recipeAppDatabase;
    try {
      // db.insert: can take a Map as Row, with key as column name and value as value
      int recipeId = await db.insert('recipes', recipe.toDBRecord());
      RecipeDBResult insertResult = await readRecipeById(recipeId);
      if (insertResult.recipeList.length > 0) {
        // Insert success
        return RecipeDBResult(
            isSuccess: true,
            message: "Recipe inserted successfully with ID $recipeId",
            recipeList: insertResult.recipeList);
      } else {
        return RecipeDBResult(
            isSuccess: false,
            message: "Failed to insert recipe",
            recipeList: []);
      }
    } catch (e) {
      return RecipeDBResult(
          isSuccess: false, message: "Error: $e", recipeList: []);
    }
  }

  Future<RecipeDBResult> readAllRecipes() async {
    final db = await DBConnection.dbRecipeApp.recipeAppDatabase;

    try {
      final data = await db.query('recipes');
      if (data.isNotEmpty) {
        // Convert record map to RecipeModel object
        List<RecipeModel> recipes =
            data.map((e) => RecipeModel.fromDBRecord(e)).toList();
        return RecipeDBResult(
            isSuccess: true,
            message: "Recipes Retrived Successfully",
            recipeList: recipes);
      } else {
        return RecipeDBResult(
            isSuccess: false, message: "No Recipe Found", recipeList: []);
      }
    } catch (e) {
      return RecipeDBResult(
          isSuccess: false, message: "Error: $e", recipeList: []);
    }
  }

  Future<RecipeDBResult> readRecipeById(int id) async {
    final db = await DBConnection.dbRecipeApp.recipeAppDatabase;

    try {
      final data = await db.query(
        'recipes',
        where: 'recipeId = ?',
        whereArgs: [id],
      );
      if (data.isNotEmpty) {
        // Convert record map to RecipeModel object
        List<RecipeModel> recipes =
            data.map((e) => RecipeModel.fromDBRecord(e)).toList();
        return RecipeDBResult(
            isSuccess: true,
            message: "Recipe Retrived Successfully",
            recipeList: recipes);
      } else {
        return RecipeDBResult(
            isSuccess: false,
            message: "No Matching Recipe Found",
            recipeList: []);
      }
    } catch (e) {
      return RecipeDBResult(
          isSuccess: false, message: "Error: $e", recipeList: []);
    }
  }

  Future<RecipeDBResult> getRecipesByAlbumId(int albumId) async {
    final db = await DBConnection.dbRecipeApp.recipeAppDatabase;

    try {
      final data = await db.query(
        'recipes',
        where: 'albumId = ?',
        whereArgs: [albumId],
      );
      if (data.isNotEmpty) {
        // Convert record map to RecipeModel object
        List<RecipeModel> recipes =
            data.map((e) => RecipeModel.fromDBRecord(e)).toList();
        return RecipeDBResult(
            isSuccess: true,
            message: "Recipe Retrived Successfully",
            recipeList: recipes);
      } else {
        return RecipeDBResult(
            isSuccess: false,
            message: "No Matching Recipe Found",
            recipeList: []);
      }
    } catch (e) {
      return RecipeDBResult(
          isSuccess: false, message: "Error: $e", recipeList: []);
    }
  }

  Future<RecipeDBResult> updateRecipe(RecipeModel recipe) async {
    final db = await DBConnection.dbRecipeApp.recipeAppDatabase;

    try {
      int id = recipe.id!;
      int rowsAffected = await db.update(
        'recipes',
        recipe.toDBRecord(),
        where: 'recipeId = ?',
        whereArgs: [id],
      );
      if (rowsAffected > 0) {
        return RecipeDBResult(
            isSuccess: true,
            message: "Recipe updated Successfully",
            recipeList: []);
      } else {
        return RecipeDBResult(
            isSuccess: false,
            message: "No Matching Record Found",
            recipeList: []);
      }
    } catch (e) {
      return RecipeDBResult(
          isSuccess: false, message: "Error: $e", recipeList: []);
    }
  }

  Future<RecipeDBResult> deleteRecipe(int id) async {
    final db = await DBConnection.dbRecipeApp.recipeAppDatabase;

    try {
      int rowsDeleted = await db.delete(
        'recipes',
        where: 'recipeId = ?',
        whereArgs: [id],
      );
      if (rowsDeleted > 0) {
        return RecipeDBResult(
            isSuccess: true,
            message: "Recipe deleted Successfully",
            recipeList: []);
      } else {
        return RecipeDBResult(
            isSuccess: false,
            message: "No Matching Record Found",
            recipeList: []);
      }
    } catch (e) {
      return RecipeDBResult(
          isSuccess: false, message: "Error: $e", recipeList: []);
    }
  }
}
