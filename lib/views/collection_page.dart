import 'package:finalproject/models/recipe_model.dart';
import 'package:flutter/material.dart';

class CollectionPage extends StatelessWidget {
  const CollectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy data for saved recipes, categorized by album
    //This is where the page would access the DB

    //Variables used for DB access
    //final Map<String, List<Recipe>> _recipies = [];
    //bool _isLoading = true;

    //Dummy data manually input
    final Map<String, List<RecipeModel>> categorizedRecipes = {
      'All Saved Recipies': [
        RecipeModel(
          id: 1,
          title: 'Pupusa',
          ingredients: [
            {'name': 'masa harnia', 'amount': '2', 'unit': 'cups'},
            {'name': 'warm water', 'amount': '1 - 1+1/4', 'unit': 'cups'},
            {'name': 'salt', 'amount': '1/2', 'unit': 'tsp'},
            {'name': 'shredded cheese', 'amount': '1', 'unit': 'cup'},
            {'name': 'refried beans', 'amount': '1', 'unit': 'cup'},
            {
              'name': 'cooked, shredded pork (chicarrón)',
              'amount': '1',
              'unit': 'cup'
            },
            {'name': 'curtido (cabbage slaw)', 'amount': '1', 'unit': 'cup'},
            {'name': 'salsa roja (tomato sauce)', 'amount': '1', 'unit': 'cup'},
          ],
          instructions: 'Arrange ingredients on the table for guests to enjoy.',
          coverImage:
              'https://media.istockphoto.com/id/1235012545/photo/a-dish-of-pupusas-and-others-mexican-food-on-the-table.jpg?s=2048x2048&w=is&k=20&c=owR5PZ5t3Vwa7hTnmcZiIbYoacXsZP9VU7H6eGlVRWA=',
          albumId: 2,
        ),
        RecipeModel(
            id: 2,
            title: 'Fried Rice',
            ingredients: [
              {'name': 'cooked rice', 'amount': '2', 'unit': 'cups'},
              {'name': 'peeled shrimp', 'amount': '1', 'unit': 'cup'},
              {'name': 'beaten eggs', 'amount': '2', 'unit': 'eggs'},
              {'name': 'mixed vegtables', 'amount': '1', 'unit': 'cup'},
              {'name': 'vegetable oil', 'amount': '2', 'unit': 'tbs'},
              {'name': 'soy sauce', 'amount': '2', 'unit': 'tbs'},
              {'name': 'sesame oil', 'amount': '1', 'unit': 'tsp'},
              {'name': 'minced garlic', 'amount': '2', 'unit': 'cloves'},
              {'name': 'chopped green onion', 'amount': '2', 'unit': 'stalks'},
              {'name': 'salt', 'amount': '1', 'unit': 'tsp'},
              {'name': 'pepper', 'amount': '1', 'unit': 'tsp'},
            ],
            instructions: 'Fry all ingredients together in a frying pan.',
            coverImage:
                'https://www.bigfattummy.com/wp-content/uploads/2017/09/Prawn-Egg-Fried-Rice-07-678x381.jpg.webp',
            albumId: 7),
      ],
      'Beef Noodle Soup': [
        //THIS WILL BE AN EMPTY ENTRY
        //Display the function of having an empty album
      ],
      'Pupusa': [
        RecipeModel(
          id: 1,
          title: 'Pupusa',
          ingredients: [
            {'name': 'masa harnia', 'amount': '2', 'unit': 'cups'},
            {'name': 'warm water', 'amount': '1 - 1+1/4', 'unit': 'cups'},
            {'name': 'salt', 'amount': '1/2', 'unit': 'tsp'},
            {'name': 'shredded cheese', 'amount': '1', 'unit': 'cup'},
            {'name': 'refried beans', 'amount': '1', 'unit': 'cup'},
            {
              'name': 'cooked, shredded pork (chicarrón)',
              'amount': '1',
              'unit': 'cup'
            },
            {'name': 'curtido (cabbage slaw)', 'amount': '1', 'unit': 'cup'},
            {'name': 'salsa roja (tomato sauce)', 'amount': '1', 'unit': 'cup'},
          ],
          instructions: 'Arrange ingredients on the table for guests to enjoy.',
          coverImage:
              'https://media.istockphoto.com/id/1235012545/photo/a-dish-of-pupusas-and-others-mexican-food-on-the-table.jpg?s=2048x2048&w=is&k=20&c=owR5PZ5t3Vwa7hTnmcZiIbYoacXsZP9VU7H6eGlVRWA=',
          albumId: 2,
        ),
      ],
      'Fried Rice': [
        RecipeModel(
            id: 2,
            title: 'Fried Rice',
            ingredients: [
              {'name': 'cooked rice', 'amount': '2', 'unit': 'cups'},
              {'name': 'peeled shrimp', 'amount': '1', 'unit': 'cup'},
              {'name': 'beaten eggs', 'amount': '2', 'unit': 'eggs'},
              {'name': 'mixed vegtables', 'amount': '1', 'unit': 'cup'},
              {'name': 'vegetable oil', 'amount': '2', 'unit': 'tbs'},
              {'name': 'soy sauce', 'amount': '2', 'unit': 'tbs'},
              {'name': 'sesame oil', 'amount': '1', 'unit': 'tsp'},
              {'name': 'minced garlic', 'amount': '2', 'unit': 'cloves'},
              {'name': 'chopped green onion', 'amount': '2', 'unit': 'stalks'},
              {'name': 'salt', 'amount': '1', 'unit': 'tsp'},
              {'name': 'pepper', 'amount': '1', 'unit': 'tsp'},
            ],
            instructions: 'Fry all ingredients together in a frying pan.',
            coverImage:
                'https://www.bigfattummy.com/wp-content/uploads/2017/09/Prawn-Egg-Fried-Rice-07-678x381.jpg.webp',
            albumId: 7),
      ],
    };

    //Scaffold will be rebuilt when database is fully implimented
    return Scaffold(
      body: ListView(
        children: categorizedRecipes.entries.map((entry) {
          String category = entry.key;
          List<RecipeModel> recipes = entry.value;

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
                      imageUrl: recipe.coverImage ??
                          "https://media.istockphoto.com/id/1307964333/vector/kitchenware-vector-pattern.jpg?s=612x612&w=0&k=20&c=tyDNGwCSzJEzHRa_F0-6ANDfMJcUi2YkYCQXMPBxKQA=",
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
