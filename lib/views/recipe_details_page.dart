import 'package:finalproject/models/recipe_model.dart';
import 'package:finalproject/views/recipe_post.dart';
import 'package:finalproject/widgets/app_bar.dart';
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
      // appBar: CustomAppBar(
      //   title: "Recipe Details",
      //   showBackButton: true,
      // ),
      body: Stack(children: [
        CustomScrollView(
          slivers: [
            SliverAppBar(
              expandedHeight: 300.0,
              floating: false,
              pinned: true,
              flexibleSpace: FlexibleSpaceBar(
                title: Text('Cover Image'),
                background: Image.network(
                  'https://www.themealdb.com/images/media/meals/ryppsv1511815505.jpg',
                  fit: BoxFit.cover,
                ),
              ),
              actions: [
                // Menu button
                IconButton(
                    icon: Icon(Icons.more_vert),
                    onPressed: () {
                      // calculate menu display position
                      // final RenderBox renderBox = _menuKey.currentContext!
                      //     .findRenderObject() as RenderBox;
                      // final position = renderBox.localToGlobal(Offset.zero);
                      showMenu(
                        context: context,
                        position: RelativeRect.fromLTRB(100, 100, 0.0, 0.0),
                        items: [
                          PopupMenuItem<String>(
                            value: 'edit',
                            child: Text('Edit Recipe'),
                          )
                        ],
                      ).then((value) {
                        if (value == 'edit') {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    RecipeFormPage(recipe: recipe),
                              ));
                        }
                      });
                    })
              ],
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
