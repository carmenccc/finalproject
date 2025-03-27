import 'package:finalproject/models/recipe_model.dart';
import 'package:flutter/material.dart';

class CollectionPage extends StatelessWidget {
  const CollectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy data for saved recipes, categorized by album
    final Map<String, List<Recipe>> categorizedRecipes = {
      'Favorites': [
        Recipe(
          id: 1,
          title: 'BeaverTails',
          ingredients: [
            {'name': 'Flour', 'amount': '2', 'unit': 'cups'},
            {'name': 'Sugar', 'amount': '1', 'unit': 'tbsp'}
          ],
          instructions: 'Mix all ingredients together and fry.',
          coverImage:
              'https://www.themealdb.com/images/media/meals/ryppsv1511815505.jpg',
          albumId: 1,
        ),
        Recipe(
          id: 2,
          title: 'Breakfast Potatoes',
          ingredients: [
            {'name': 'Potatoes', 'amount': '4', 'unit': 'pieces'},
            {'name': 'Olive Oil', 'amount': '2', 'unit': 'tbsp'}
          ],
          instructions: 'Cut potatoes and fry with olive oil.',
          coverImage:
              'https://www.themealdb.com/images/media/meals/1550441882.jpg',
          albumId: 1,
        ),
      ],
      'Desserts': [
        Recipe(
          id: 3,
          title: 'Canadian Butter Tarts',
          ingredients: [
            {'name': 'Butter', 'amount': '1/2', 'unit': 'cup'},
            {'name': 'Sugar', 'amount': '1', 'unit': 'cup'}
          ],
          instructions: 'Mix ingredients and bake.',
          coverImage:
              'https://www.themealdb.com/images/media/meals/wpputp1511812960.jpg',
          albumId: 2,
        ),
        Recipe(
          id: 4,
          title: 'Nanaimo Bars',
          ingredients: [
            {'name': 'Butter', 'amount': '1/2', 'unit': 'cup'},
            {'name': 'Cocoa Powder', 'amount': '2', 'unit': 'tbsp'}
          ],
          instructions: 'Mix, layer, and chill.',
          coverImage:
              'https://www.themealdb.com/images/media/meals/vwuprt1511813703.jpg',
          albumId: 2,
        ),
      ],
      'Main Dishes': [
        Recipe(
          id: 5,
          title: 'Montreal Smoked Meat',
          ingredients: [
            {'name': 'Beef Brisket', 'amount': '1', 'unit': 'kg'},
            {'name': 'Spices', 'amount': 'to taste', 'unit': ''}
          ],
          instructions: 'Smoke the beef with spices.',
          coverImage:
              'https://www.themealdb.com/images/media/meals/uttupv1511815050.jpg',
          albumId: 3,
        ),
        Recipe(
          id: 6,
          title: 'Poutine',
          ingredients: [
            {'name': 'Fries', 'amount': '1', 'unit': 'plate'},
            {'name': 'Gravy', 'amount': '1/2', 'unit': 'cup'}
          ],
          instructions: 'Top fries with gravy and cheese curds.',
          coverImage:
              'https://www.themealdb.com/images/media/meals/uuyrrx1487327597.jpg',
          albumId: 3,
        ),
      ]
    };
    return Scaffold(
      body: ListView(
        children: categorizedRecipes.entries.map((entry) {
          String category = entry.key;
          List<Recipe> recipes = entry.value;

          return ExpansionTile(
            title: Text(category,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            children: recipes.isEmpty
                ? [
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Text("No recipes saved in this category.",
                          style: TextStyle(color: Colors.grey)),
                    )
                  ]
                : recipes.map((recipe) {
                    return RecipeCard(
                      title: recipe.title,
                      imageUrl: recipe.coverImage,
                      albumId: recipe.albumId,
                    );
                  }).toList(),
          );
        }).toList(),
      ),
    );
  }
}

class RecipeCard extends StatelessWidget {
  final String title;
  final String imageUrl;
  final int albumId;

  RecipeCard({
    required this.title,
    required this.imageUrl,
    required this.albumId,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(title),
      leading: Image.network(imageUrl),
      onTap: () {
        // Handle recipe tap (view details, edit, delete, etc.)
        Navigator.pushNamed(context, "/recipeDetailsPage");
      },
    );
  }
}
