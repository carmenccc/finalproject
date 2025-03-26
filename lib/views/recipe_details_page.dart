import 'package:finalproject/models/recipe_model.dart';
import 'package:finalproject/widgets/app_bar.dart';
import 'package:flutter/material.dart';

class RecipeDetailsPage extends StatefulWidget {
  // final Recipe recipe;
  // const RecipeDetailPage({Key? key, required this.recipe}) : super(key: key);

  const RecipeDetailsPage({super.key});

  @override
  State<RecipeDetailsPage> createState() => _RecipeDetailsPageState();
}

class _RecipeDetailsPageState extends State<RecipeDetailsPage> {
  /** Dummy Data for a recipe */
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: CustomAppBar(
      //   title: "Recipe Details",
      //   showBackButton: true,
      // ),
      body: Stack(children: [
        CustomScrollView(
          slivers: [
            SliverAppBar(
              expandedHeight: 200.0,
              floating: false,
              pinned: true,
              flexibleSpace: FlexibleSpaceBar(
                title: Text('Cover Image'),
                background: Image.network(
                  'https://www.themealdb.com/images/media/meals/ryppsv1511815505.jpg',
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SliverToBoxAdapter(
                child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Title"),
                    Divider(
                      color: Colors.grey.shade700,
                      thickness: 1.1,
                    ),
                    Text("Instructions"),
                    const SizedBox(height: 16),
                    Divider(
                      color: Colors.grey.shade700,
                      thickness: 1.1,
                    ),
                    Text("Ingredients"),
                    const SizedBox(height: 16),
                    Divider(
                      color: Colors.grey.shade700,
                      thickness: 1.1,
                    ),
                  ],
                )
              ],
            ))
          ],
        )
      ]),
    );
  }
}
