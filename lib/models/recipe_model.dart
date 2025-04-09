import 'dart:convert';

class RecipeModel {
  final int? id;
  final String title;
  final List<Map<String, dynamic>>
      ingredients; // List of ingredients [{"name": "", "amount": "", "unit": ""}]
  final String instructions;
  final List<String>? steps;
  final String coverImage;
  final int albumId;

  RecipeModel(
      {this.id,
      required this.title,
      required this.ingredients,
      required this.instructions,
      this.steps,
      required this.coverImage,
      required this.albumId});

  /// Convert RecipeModel to DB record format
  Map<String, dynamic> toDBRecord() {
    return {
      'recipeId': id,
      'title': title,
      'ingredients':
          json.encode(ingredients), // Convert ingredients list to JSON string
      'instructions': instructions,
      'steps': json.encode(steps),
      'coverImage': coverImage,
      'albumId': albumId
    };
  }

  /// Convert DB record format to RecipeModel
  static RecipeModel fromDBRecord(Map<String, dynamic> dbRecord) {
    return RecipeModel(
        id: dbRecord['recipeId'],
        title: dbRecord['title'],
        ingredients: List<Map<String, dynamic>>.from(
            json.decode(dbRecord['ingredients'])), // Decode JSON string to list
        instructions: dbRecord['instructions'],
        steps: List<String>.from(json.decode(dbRecord['steps'])),
        coverImage: dbRecord['coverImage'],
        albumId: dbRecord['albumId']);
  }
}
