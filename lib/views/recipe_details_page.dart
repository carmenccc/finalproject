import 'package:finalproject/core/app_colors.dart';
import 'package:finalproject/models/recipe_model.dart';
import 'package:finalproject/views/recipe_post.dart';
import 'package:finalproject/widgets/app_bar.dart';
import 'package:finalproject/widgets/recipe_post/section_title.dart';
import 'package:flutter/material.dart';

class RecipeDetailsPage extends StatelessWidget {
  const RecipeDetailsPage({super.key});
  // final Recipe? recipe;
  // const RecipeDetailsPage({Key? key, this.recipe}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // GlobalKey for menu botton to locate its position
    final GlobalKey _menuKey = GlobalKey();

    /** Dummy Data */
    Recipe recipe = Recipe(
      id: null,
      title: "Fried Rice",
      ingredients: [
        {"name": "cooked rice", "amount": "2", "unit": "cup"},
        {"name": "shrimp", "amount": "1", "unit": "cup"},
        {"name": "eggs", "amount": "2", "unit": "(beaten)"},
        {"name": "mixed vegetables", "amount": "1", "unit": "cup"},
        {"name": "vegetable oil", "amount": "2", "unit": "tbsp"},
        {"name": "soy sauce", "amount": "2", "unit": "tbsp"},
        {"name": "sesame oil", "amount": "1", "unit": "tsp"},
        {"name": "garlic", "amount": "2", "unit": "cloves"},
        {"name": "green onions", "amount": "2", "unit": "(chopped)"},
      ],
      instructions:
          "Stir-fried rice with vegetables, eggs, and protein, seasoned with soy sauce for a savory, flavorful dish.",
      coverImage:
          'https://www.themealdb.com//images//media//meals//ryppsv1511815505.jpg',
      albumId: 3,
    );

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                // Cover image
                Hero(
                  tag: recipe.title,
                  child: Container(
                    height: MediaQuery.of(context).size.height / 2.1,
                    decoration: BoxDecoration(
                        image: DecorationImage(
                      fit: BoxFit.cover,
                      image: NetworkImage(recipe.coverImage),
                    )),
                  ),
                ),

                // Nav buttons
                Positioned(
                  top: 30,
                  left: 10,
                  right: 10,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        NavIconButton(
                          icon: Icons.arrow_back_ios_new,
                          onPress: () => {Navigator.pop(context)},
                        ),
                        Spacer(),
                        NavIconButton(
                          icon: Icons.edit,
                          onPress: () => {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    RecipeFormPage(recipe: recipe),
                              ),
                            )
                          },
                        ),
                      ],
                    ),
                  ),
                ),

                // Detail content panel
                Positioned(
                  top: MediaQuery.of(context).size.width - 2,
                  left: 0,
                  right: 0,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                )
              ],
            ),
            // Drag handle
            Center(
              child: Container(
                width: 40,
                height: 8,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
            SizedBox(height: 10),

            // Recipe details
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    recipe.title,
                    style: TextStyle(
                      color: AppColors.primary,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Text(
                    recipe.instructions,
                    style:
                        TextStyle(fontSize: 16, color: AppColors.textSecondary),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  // Ingredient list
                  SectionTitle(titleText: "Ingredients"),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: List.generate(recipe.ingredients.length, (index) {
                      return Column(children: [
                        Row(
                          children: [
                            // Name
                            Expanded(
                              child: EntryText(
                                  text: recipe.ingredients[index]['name']),
                            ),
                            SizedBox(width: 8),
                            // Amount
                            SizedBox(
                                width: 20,
                                child: EntryText(
                                  text: recipe.ingredients[index]["amount"],
                                )),
                            // Unit
                            SizedBox(
                              width: 80,
                              child: EntryText(
                                  text: recipe.ingredients[index]["unit"]),
                            ),
                          ],
                        ),
                        Divider(
                          color: AppColors.divider,
                          height: 10,
                        )
                      ]);
                    }),
                  )
                ],
              ),
            ),

            SizedBox(
              height: 50,
            ),
          ],
        ),
      ),
    );
  }
}

class EntryText extends StatelessWidget {
  final text;
  const EntryText({
    super.key,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        color: AppColors.textSecondary,
        fontSize: 16,
      ),
    );
  }
}

class NavIconButton extends StatelessWidget {
  final icon;
  final onPress;
  const NavIconButton({super.key, required this.icon, required this.onPress});

  @override
  Widget build(BuildContext context) {
    return Container(
      //padding: EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(10),
      ),
      child: IconButton(
        iconSize: 16,
        onPressed: onPress,
        icon: Icon(icon),
      ),
    );
  }
}
