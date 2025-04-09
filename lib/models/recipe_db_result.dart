import 'package:finalproject/models/recipe_model.dart';

class RecipeDBResult {
  final bool isSuccess;
  final String message;
  List<RecipeModel> recipeList;

  RecipeDBResult(
      {required this.isSuccess,
      required this.message,
      required this.recipeList});
}
