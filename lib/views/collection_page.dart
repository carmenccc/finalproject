//Album imports
import 'package:finalproject/providers/album_provider.dart';
import 'package:finalproject/providers/album_provider.dart';
import 'package:finalproject/models/album_model.dart';

//Recipe imports
import 'package:finalproject/providers/recipe_provider.dart';
import 'package:finalproject/providers/recipe_provider.dart';
import 'package:finalproject/models/recipe_model.dart';
import 'package:finalproject/views/recipe_details_page.dart';
import 'package:finalproject/widgets/app_bar.dart';

//Practical package imports
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:io';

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

  //Initialize state adjustment
  //Fetch all recipies upon loadup
  @override
  void initState() {
    super.initState();
    fetchAssets();
    Future.microtask(() {
      context.read<RecipeProvider>().loadAllRecipes();
      context.read<AlbumProvider>().loadAllAlbums();
    });
  }

  //---------------------DB Functions----------------------
  //Method to fetch items from the database
  //Read each assets' provider upon loadup
  //Swap to watch assets once all information is loaded
  Future<void> fetchAssets() async {
    //Fetch the recipies from the DB
    _recipies = context.read<RecipeProvider>().allRecipes;

    //Fetch the albums from the DB
    _albums = context.read<AlbumProvider>().allAlbums;

    //Update loading status
    _isLoading = false;
  }

  //Change from loading assets to watching for changes
  Future<void> watchAssets() async {
    _recipies = context.watch<RecipeProvider>().allRecipes;
    _albums = context.watch<AlbumProvider>().allAlbums;
  }

  //Method to find specific albums
  List<RecipeModel> fetchRelevantRecipies(int requiredId) {
    List<RecipeModel> _finalReturn = [];
    for (RecipeModel recipe in _recipies) {
      if (recipe.albumId == requiredId) {
        _finalReturn.add(recipe);
      }
    }

    return _finalReturn;
  }

  //Delete function
  //Album & Recipie deletion combined into one function
  Future<void> _deleteAsset(int itemId, String itemType) async {
    //Define variable
    final result;

    //depending on the item type (indentifier) access DB helper and delete object
    if (itemType == "recipe") {
      result = context.read<RecipeProvider>().deleteRecipe(itemId);
    } else if (itemType == "album") {
      result = context.read<AlbumProvider>().deleteAlbum(itemId);
    }

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("$itemType was sucessfully deleted.")));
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
            child: Text("Cancel"),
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
    watchAssets();

    //Loop through all albums, adding them and associated recpies to the larger list
    for (int i = 0; i < _albums.length; i++) {
      //Find the relevant album name
      String relevantAlbumName = _albums[i].name;

      //Find all relevant recipies
      List<RecipeModel> relevantRecipies = fetchRelevantRecipies(i);

      //Set the gathered information into the Map
      categorizedRecipes[relevantAlbumName] = relevantRecipies;
    }

    /*Building the body of the page*/
    return Scaffold(
      appBar: CustomAppBar(
        title: "Recipe Collection",
        showBackButton: false,
      ),
      body: Center(
        child: ListView(
          children: categorizedRecipes.entries.map((entry) {
            String category = entry.key;
            List<RecipeModel> recipes = entry.value;

            /*Building the Dropdown Menu (Expasion Tiles) for Albums & Recipies*/
            return ExpansionTile(
              title: Text(
                category,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),

              /*Loading in the recipies*/
              children: [
                if (_isLoading)
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: CircularProgressIndicator(),
                    ),
                  )

                /*If there are no recipies in the album, display text accordingly*/
                else if (recipes.isEmpty)
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      "No recipes saved in this category.",
                      style: TextStyle(color: Colors.grey),
                    ),
                  )

                /*Build the recipies as List Tiles
                Padding allows for space between each entry
                Row to impliment icon button at the end of each recipe -> delete*/
                else
                  ...recipes.map((recipe) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 5.0, horizontal: 8.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          //Use Expanded to hold the (dynamic) list of recipies
                          Expanded(
                            child: ListTile(
                              contentPadding: EdgeInsets.zero,
                              title: Text(recipe.title),
                              leading: Image(
                                //Set width/height to avoid unbounded size
                                width: 50,
                                height: 50,
                                fit: BoxFit.cover,
                                image: recipe.coverImage != null
                                    ? FileImage(File(recipe.coverImage!))
                                    : AssetImage(
                                            'assets/images/placeholder-cover-image.jpg')
                                        as ImageProvider,
                              ),

                              //Redirect to recipie details when tile is pressed
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        RecipeDetailsPage(recipeId: recipe.id!),
                                  ),
                                );
                              },
                            ),
                          ),

                          //Leave the expanded to impliment the Delete Icon Button
                          IconButton(
                            icon: Icon(Icons.delete_forever),
                            onPressed: () =>
                                _confirmDelete(recipe.id!, "recipe"),
                          )
                        ],
                      ),
                    );
                  }),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }
}
