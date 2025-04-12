//Album imports
import 'package:finalproject/database/album_db_helper.dart';
import 'package:finalproject/models/album_db_result.dart';
import 'package:finalproject/models/album_model.dart';

//Recipe imports
import 'package:finalproject/database/recipe_db_helper.dart';
import 'package:finalproject/models/recipe_db_result.dart';
import 'package:finalproject/models/recipe_model.dart';

//Practical package imports
import 'package:flutter/material.dart';

class CollectionPage extends StatefulWidget {
  const CollectionPage({super.key});

  @override
  CollectionPageState createState() {
    return CollectionPageState();
  }
}

class CollectionPageState extends State<CollectionPage> {
  //Variables used for DB access
  List<RecipeModel> _recipies = [];
  List<AlbumModel> _albums = [];
  bool _isLoading = true;
  String _recipieMessage = "";
  String _albumMessage = "";

  //Initialize state adjustment
  //Fetch all recipies upon loadup
  @override
  void initState() {
    super.initState();
  }

  //---------------------DB Functions----------------------
  //Method to fetch items from the database
  Future<void> fetchAssets() async {
    //Fetch the recipies from the DB
    /*
    RecipeDBResult recipeResult = await RecipeDbHelper().readAllRecipes();
    if (recipeResult.isSuccess) {
      _recipies = recipeResult.recipeList;
    } else {
      _recipieMessage = recipeResult.message;
    }
    */

    //Fetch the albums from the DB
    AlbumDBResult albumResult = await AlbumDbHelper().readAllAlbums();
    if (albumResult.isSuccess) {
      _albums = albumResult.albumList;
    } else {
      _albumMessage = albumResult.message;
    }

    //Update loading status
    _isLoading = false;
  }

  Future<void> fetchRelevantRecipies(int albumId) async {
    RecipeDBResult recipeResult =
        await RecipeDbHelper().getRecipesByAlbumId(albumId);

    if (recipeResult.isSuccess) {
      _recipies = recipeResult.recipeList;
    } else {
      _recipieMessage = recipeResult.message;
    }
  }

  //Delete function
  //Album & Recipie deletion combined into one function
  Future<void> _deleteAsset(int itemId, String itemType) async {
    //Define variable
    var result;

    //depending on the item type (indentifier) access DB helper and delete object
    if (itemType == "recipe") {
      RecipeDBResult result = await RecipeDbHelper().deleteRecipe(itemId);
    } else if (itemType == "album") {
      AlbumDBResult result = await AlbumDbHelper().deleteAlbum(itemId);
    }

    if (mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(result.message)));
    }

    //If the recipie was successfully deleted, reload all assets and update page
    if (result.isSuccess) {
      setState(() {
        fetchAssets();
      });
    }
  }

  //Confirming the deletion process
  //Different messages must be displayed based on what is getting deleted
  Future<void> _confirmDelete(int itemId, String itemType) async {
    String cautionMessage = "";
    if (itemType == "recipe") {
      cautionMessage = "Are you sure you want to delete this recipie?";
    } else if (itemType == "album") {
      cautionMessage = "Are you sure you want to delete this album? ";
      cautionMessage +=
          "All stored recipies will be deleted if you delete this album!";
    }

    bool? confirm = await showDialog(
      context: context,
      //Create the popup for the user to see upon clicking delete button
      builder: (context) => AlertDialog(
        title: Text("Confirm Deletion"),
        content: Text(cautionMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text("cancel"),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text("Delete", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirm == true) {
      _deleteAsset(itemId, itemType);
    }
  }

  //Clicking on a recipie leads to the details page
  //Do I have to do something here? I'll come back to it lol

  @override
  Widget build(BuildContext context) {
    //---------------Constructing the List for the ExpansionTile-------------------------
    //Prepare variable for larger lists
    //These lists have the title of the album + any recipies associated with said album
    final Map<String, List<RecipeModel>> categorizedRecipes = {};

    //Loop through all albums, adding them and associated recpies to the larger list
    for (int i = 1; i < _albums.length; i++) {
      //Find the relevant album name
      String relevantAlbumName = _albums[i].name;

      //Find all relevant recipies
      fetchRelevantRecipies(i);
      List<RecipeModel> relevantRecipies = _recipies;

      //Set the gathered information into the Map
      categorizedRecipes[relevantAlbumName] = relevantRecipies;
    }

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
