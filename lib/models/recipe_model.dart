import 'dart:convert';

class Recipe {
  final int? id;
  final String title;
  final List<Map<String, dynamic>> ingredients;
  // List of ingredients [{"name": "", "amount": "", "unit": ""}]
  final String instructions;
  final String coverImage;
  final int albumId;

  Recipe(
      {this.id,
      required this.title,
      required this.ingredients,
      required this.instructions,
      required this.coverImage,
      required this.albumId});

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'ingredients':
          json.encode(ingredients), // Convert ingredients list to JSON string
      'instructions': instructions,
      'coverImage': coverImage,
      'albumId': albumId
    };
  }

  factory Recipe.fromMap(Map<String, dynamic> dbRecord) {
    return Recipe(
        id: dbRecord['id'],
        title: dbRecord['title'],
        ingredients: List<Map<String, dynamic>>.from(
            json.decode(dbRecord['ingredients'])), // Decode JSON string to list
        instructions: dbRecord['instructions'],
        coverImage: dbRecord['image'],
        albumId: dbRecord['albumId']);
  }
}
