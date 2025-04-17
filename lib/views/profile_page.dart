import 'package:finalproject/core/app_colors.dart';
import 'package:finalproject/core/recipes_dummy_data.dart';
import 'package:finalproject/models/recipe_model.dart';
import 'package:finalproject/models/user_model.dart';
import 'package:finalproject/widgets/app_bar_nav_icon.dart';
import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    /* Dummy Data */
    final user = UserModel(
        username: "Jolina Don",
        userBio:
            "Kitchener | Coffee lover | Baking enthusiast | Trying to make the world a little brighter, one day at a time.");
    final idealRecipes = dummyRecipes;

    return Center(
      child: Scaffold(
          body: SingleChildScrollView(
        // Whole page scrollable
        child: Stack(children: [
          Column(
            children: [
              // ------------------ Cover Image ----------------------
              Container(
                height: MediaQuery.of(context).size.height / 3,
                decoration: BoxDecoration(
                    image: DecorationImage(
                  fit: BoxFit.cover,
                  image: NetworkImage(
                      "https://plus.unsplash.com/premium_photo-1661964412228-d4c51596f09a?q=80&w=1287&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D"),
                )),
              ),
              // --------- Divider box ----------------
              SizedBox(
                height: MediaQuery.of(context).size.height / 5.5,
              ),
              // ------------- Gallery of my best recipes --------------------
              Center(
                child: Text(
                  "BEST RECIPES",
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: AppColors.secondary),
                ),
              ),
              // Grid display of recipes
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
                child: GridView.builder(
                    shrinkWrap: true,
                    physics:
                        NeverScrollableScrollPhysics(), // Prevent scrolling from within the grid
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      // Define grid layout
                      crossAxisCount: 2, // Column length
                      crossAxisSpacing: 20,
                      mainAxisSpacing: 15,
                      childAspectRatio: 0.75, // Size of each item
                    ),
                    itemCount: idealRecipes.length,
                    itemBuilder: (context, index) {
                      return BestRecipeCard(recipe: idealRecipes[index]);
                    }),
              )
            ],
          ),
          // ---------------- Nav bar buttons ---------------------
          Positioned(
            top: 30,
            left: 10,
            right: 10,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  AppBarNavIcon(
                    icon: Icons.settings,
                    onPress: () => {},
                  ),
                  Spacer(),
                  AppBarNavIcon(
                    icon: Icons.edit,
                    onPress: () => {},
                  ),
                ],
              ),
            ),
          ),
          // ------------------- User Info Panel ---------------------
          // Absolutely positioned floating above
          Positioned(
            top: MediaQuery.of(context).size.height / 4,
            left: 50,
            right: 50,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: const Color.fromARGB(255, 239, 235, 233),
              ),
              child: Center(
                child: Column(
                  children: [
                    SizedBox(height: 20),
                    // username
                    Text(
                      "@ " + user.username,
                      style: TextStyle(fontSize: 20, color: AppColors.primary),
                    ),
                    SizedBox(
                      height: 24,
                    ),
                    // userbio
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 25),
                      child: Text(
                        user.userBio,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontSize: 12, color: AppColors.textSecondary),
                      ),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    // Data tags
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          UserDataTag(
                            tag: "Following",
                            value: "18",
                          ),
                          UserDataTag(
                            tag: "Recipes",
                            value: "121",
                          ),
                          UserDataTag(
                            tag: "Followers",
                            value: "1k",
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ]),
      )),
    );
  }
}

/// UI Widgets
/* Card widget for each recipe in grid */
class BestRecipeCard extends StatelessWidget {
  final RecipeModel recipe;
  const BestRecipeCard({
    super.key,
    required this.recipe,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // onTap: () {
      //   Navigator.pushNamed(context, "/recipeDetailsPage");
      // },
      child: Card(
        elevation: 2,
        shadowColor: AppColors.divider,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(5),
        ),
        child: Stack(
          children: [
            // Recipe image
            ClipRRect(
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(5), topRight: Radius.circular(5)),
              child: Image.network(
                recipe.coverImage ??
                    "https://media.istockphoto.com/id/1307964333/vector/kitchenware-vector-pattern.jpg?s=612x612&w=0&k=20&c=tyDNGwCSzJEzHRa_F0-6ANDfMJcUi2YkYCQXMPBxKQA=",
                width: double.infinity,
                height: 140,
                fit: BoxFit.cover,
              ),
            ),
            // Like Icon
            Positioned(
                top: 5,
                right: 5,
                child: Icon(
                  Icons.share,
                  color: Colors.white,
                )),
            // Text label
            Positioned(
              top: 135,
              child: Container(
                padding: EdgeInsets.all(10),
                width: 160,
                child: Column(
                  children: [
                    Text(
                      recipe.title,
                      style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.w600),
                    ),
                    Text(
                      recipe.instructions.length < 50
                          ? recipe.instructions
                          : recipe.instructions.substring(0, 50) + "...",
                      softWrap: true,
                      style:
                          TextStyle(fontSize: 10, color: AppColors.textPrimary),
                    ),
                    SizedBox(
                      height: 3,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            "By Jolina Don",
                            style: TextStyle(
                                fontSize: 10, color: AppColors.textSecondary),
                          ),
                        ),
                        Icon(
                          size: 14,
                          Icons.favorite,
                          color: AppColors.primary,
                        ),
                        SizedBox(
                          width: 2,
                        ),
                        Text(
                          "18",
                          style: TextStyle(
                              fontSize: 10, color: AppColors.textSubtile),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/* Icon Tag for User Data */
class UserDataTag extends StatelessWidget {
  final String tag;
  final String value;
  const UserDataTag({
    super.key,
    required this.tag,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          value,
          style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 14,
              fontWeight: FontWeight.w600),
        ),
        Text(
          tag,
          style: TextStyle(color: AppColors.textSecondary, fontSize: 11),
        ),
      ],
    );
  }
}
