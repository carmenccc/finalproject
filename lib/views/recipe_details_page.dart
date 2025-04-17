import 'dart:io';

import 'package:finalproject/core/app_colors.dart';
import 'package:finalproject/models/recipe_model.dart';
import 'package:finalproject/providers/recipe_provider.dart';
import 'package:finalproject/views/recipe_post.dart';
import 'package:finalproject/widgets/app_bar_nav_icon.dart';
import 'package:finalproject/widgets/app_bar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class RecipeDetailsPage extends StatefulWidget {
  int recipeId;

  /// RecipeDetailsPage Constructor
  /// recieve the recipeId as parameter to render single recipe details
  RecipeDetailsPage({super.key, required this.recipeId});

  @override
  State<RecipeDetailsPage> createState() => _RecipeDetailsPageState();
}

class _RecipeDetailsPageState extends State<RecipeDetailsPage>
    with SingleTickerProviderStateMixin {
  // Controller for tab bar
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    // Define tab view for displaying recipe details
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    /** Retrieve Recipe Date from Provider */
    // Use watch to subscribe for updates, so this widget rebuild when recipes data changes
    RecipeModel? recipe =
        context.watch<RecipeProvider>().getRecipeById(widget.recipeId);

    return recipe == null
        ? Scaffold(
            appBar: CustomAppBar(
              title: "Recipe Details",
              showBackButton: true,
            ),
            body: Center(
              child: Text("Recipe does not exist or failed to load..."),
            ),
          )
        : Scaffold(
            body: SingleChildScrollView(
              child: Column(
                children: [
                  // ----------------- Hero Section --------------------
                  Stack(
                    children: [
                      // Cover image
                      Hero(
                        tag: recipe.title,
                        child: Container(
                          height: MediaQuery.of(context).size.height / 2.2,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                                fit: BoxFit.cover,
                                image: recipe.coverImage != null
                                    ? FileImage(File(recipe.coverImage!))
                                    : AssetImage(
                                        'assets/images/placeholder-cover-image.jpg')),
                          ),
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
                              AppBarNavIcon(
                                icon: Icons.arrow_back_ios_new,
                                onPress: () => {Navigator.pop(context)},
                              ),
                              Spacer(),
                              AppBarNavIcon(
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
                      // Rounded panel corner
                      Positioned(
                        top: MediaQuery.of(context).size.width - 20,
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

                  // ------------ Recipe details ---------------
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Title
                        Text(
                          recipe.title,
                          style: TextStyle(
                            color: AppColors.primary,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(
                          height: 16,
                        ),
                        // Icon tags
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            IconTag(icon: Icons.alarm, text: "10 Min"),
                            SizedBox(width: 10),
                            IconTag(icon: Icons.eco, text: "120 cal"),
                            SizedBox(width: 10),
                            IconTag(
                                icon: Icons.star_half_rounded, text: "Easy"),
                          ],
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        // Instructions
                        Text(
                          recipe.instructions,
                          style: TextStyle(
                              fontSize: 16, color: AppColors.textPrimary),
                        ),
                        SizedBox(
                          height: 8,
                        ),
                        // ------------ Tab View for Details ---------------
                        // TabBar
                        TabBar(
                          controller: _tabController,
                          indicatorWeight: 2,
                          textScaler: TextScaler.linear(1.1),
                          tabs: [
                            Tab(text: 'Ingredients'),
                            Tab(text: 'Steps'),
                          ],
                        ),
                        // Tab view
                        Container(
                          padding: EdgeInsets.fromLTRB(30, 16, 30, 16),
                          color: Colors.deepOrange[50],
                          height: 240,
                          child: TabBarView(
                            controller: _tabController,
                            children: [
                              // Ingredients
                              IngredientTable(recipe: recipe),
                              // Steps
                              StepsList(recipe: recipe),
                            ],
                          ),
                        ),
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

/// UI Widgets
/* List view for cooking steps */
class StepsList extends StatelessWidget {
  const StepsList({
    super.key,
    required this.recipe,
  });

  final RecipeModel recipe;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: recipe.steps!.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Row(
            children: [
              // Numbered Circle Icon
              CircleAvatar(
                radius: 18,
                backgroundColor: AppColors.divider,
                child: Text(
                  (index + 1).toString(),
                  style: TextStyle(
                    //fontSize: 14,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(width: 5),
              // Step text
              Expanded(
                child: Text(
                  recipe.steps![index],
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

/* Table for recipe ingredients */
class IngredientTable extends StatelessWidget {
  const IngredientTable({
    super.key,
    required this.recipe,
  });

  final RecipeModel recipe;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: List.generate(recipe.ingredients.length, (index) {
          return Column(children: [
            Row(
              children: [
                // Name
                Expanded(
                  child: EntryText(text: recipe.ingredients[index]['name']),
                ),
                SizedBox(width: 8),
                // Amount
                SizedBox(
                    width: 30,
                    child: EntryText(
                      text: recipe.ingredients[index]["amount"],
                    )),
                // Unit
                SizedBox(
                  width: 80,
                  child: EntryText(text: recipe.ingredients[index]["unit"]),
                ),
              ],
            ),
            Divider(
              color: AppColors.divider,
              height: 10,
            )
          ]);
        }),
      ),
    );
  }
}

/* Icon Tag General Dish Data */
class IconTag extends StatelessWidget {
  final icon;
  final text;

  const IconTag({super.key, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          icon,
          size: 20,
          color: AppColors.textSubtile,
        ),
        Text(
          text,
          style: TextStyle(
            fontWeight: FontWeight.w300,
            color: AppColors.textSubtile,
          ),
        ),
      ],
    );
  }
}

/* Text Styling for Ingredient Entries */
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
