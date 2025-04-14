import 'package:flutter/material.dart';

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
