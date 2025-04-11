import 'dart:io';
import 'package:path/path.dart' as path;

import 'package:finalproject/core/app_colors.dart';
import 'package:finalproject/core/app_theme.dart';
import 'package:finalproject/core/dummy_date.dart';
import 'package:finalproject/database/db_connection.dart';
import 'package:finalproject/models/recipe_db_result.dart';
import 'package:finalproject/models/recipe_model.dart';
import 'package:finalproject/providers/album_provider.dart';
import 'package:finalproject/providers/recipe_provider.dart';
import 'package:finalproject/views/recipe_details_page.dart';
import 'package:finalproject/widgets/recipe_post/section_title.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:sqflite/sqflite.dart';

class RecipeFormPage extends StatefulWidget {
  final RecipeModel? recipe;

  const RecipeFormPage({Key? key, this.recipe}) : super(key: key);

  @override
  _RecipeFormPageState createState() => _RecipeFormPageState();
}

class _RecipeFormPageState extends State<RecipeFormPage> {
  /// State variables
  bool get isEditing => widget.recipe != null;
  File? _pickerImageFile;

  /// Form elements
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _instructionsController;
  late List<Map<String, dynamic>> _ingredientList;
  late List<String> _steps;
  late int _selectedAlbumId;
  late String? _coverImage;

  /// Initialize form data based on edit or create
  @override
  void initState() {
    super.initState();

    _titleController = TextEditingController(text: widget.recipe?.title ?? '');
    _instructionsController =
        TextEditingController(text: widget.recipe?.instructions ?? '');
    _ingredientList = widget.recipe?.ingredients
            .map((e) => {
                  "name": e["name"].toString(),
                  "amount": e["amount"].toString(),
                  "unit": e["unit"].toString()
                })
            .toList() ??
        [];
    _steps = widget.recipe?.steps ?? [];
    _selectedAlbumId = widget.recipe?.albumId ?? 0;
    _coverImage = widget.recipe?.coverImage;
  }

  /// State Update Methods
  Future<void> _selectImage() async {
    final imgPicker = ImagePicker();
    final pickedImg = await imgPicker.pickImage(source: ImageSource.gallery);
    if (pickedImg != null) {
      setState(() {
        _pickerImageFile = File(pickedImg.path);
      });
    }
  }

  void _addIngredient() {
    setState(() {
      _ingredientList.add({"name": "", "amount": "", "unit": ""});
    });
  }

  void _removeIngredient(int index) {
    setState(() {
      _ingredientList.removeAt(index);
    });
  }

  void _addStep() {
    setState(() {
      _steps.add("");
    });
  }

  void _removeStep(int index) {
    setState(() {
      _steps.removeAt(index);
    });
  }

  /// Database Interaction Methods
  void _saveRecipe(BuildContext context) async {
    if (_formKey.currentState == null) print("❌ currentstate is null");
    if (!_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Error: Fields required")));
      return;
    }

    try {
      // Save cover image into app and get the path
      if (_pickerImageFile != null) {
        final fileName = path.basename(_pickerImageFile!.path);
        final saveDir = await getApplicationDocumentsDirectory();
        final savedFile =
            await _pickerImageFile!.copy('${saveDir.path}/$fileName');
        if (savedFile != null) _coverImage = savedFile.path;
      }
      // Create new RecipeModel
      RecipeModel updatedRecipe = RecipeModel(
        id: isEditing ? widget.recipe!.id : null,
        title: _titleController.text,
        instructions: _instructionsController.text,
        ingredients: _ingredientList,
        steps: _steps,
        coverImage: _coverImage,
        albumId: _selectedAlbumId,
      );
      // DB operation to add / update the recipe
      final recipeProvider =
          Provider.of<RecipeProvider>(context, listen: false);
      String? errorMessage;
      // Adding new recipe
      if (!isEditing) {
        RecipeDBResult result = await recipeProvider.addRecipe(updatedRecipe);
        if (result.isSuccess) {
          Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                  builder: (context) =>
                      RecipeDetailsPage(recipeId: result.recipeList[0].id!)));
        } else {
          errorMessage = result.message;
        }
      }
      // Editing recipe
      else {
        errorMessage = await recipeProvider.updateRecipe(updatedRecipe);
        if (errorMessage == null) {
          Navigator.pop(context, updatedRecipe);
        }
      }

      if (errorMessage != null) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(errorMessage)));
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error in saving recipe: ${e.toString()}')));
    }
  }

  @override
  Widget build(BuildContext context) {
    /** Dummy Data */
    // final List<Map<String, dynamic>> _albums = dummyAlbums;
    final albumProvider = Provider.of<AlbumProvider>(context, listen: true);
    final _albums = albumProvider.allAlbums;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? "Edit Recipe" : "Create Recipe"),
        leading: BackButton(),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(16.0),
        child: ElevatedButton(
          onPressed: () {
            _saveRecipe(context);
          },
          style: ElevatedButton.styleFrom(
            minimumSize: Size(double.infinity, 50), // Makes button full width
          ),
          child: Text(isEditing ? 'Update Recipe' : 'Create Recipe'),
        ),
      ),
      body: SingleChildScrollView(
          padding: EdgeInsets.all(0),
          child: Form(
            key: _formKey, // Associate the form key with the whole form
            child: Column(
              children: [
                // ------------------ Cover image--------------------------------
                InkWell(
                  onTap: _selectImage,
                  child: SizedBox(
                    height: 250,
                    child: Stack(
                      children: [
                        _pickerImageFile != null
                            ? Image.file(
                                _pickerImageFile!,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              )
                            : _coverImage != null
                                ? Image.file(File(_coverImage!),
                                    width: double.infinity, fit: BoxFit.cover)
                                : Image.asset(
                                    'assets/images/placeholder-cover-image.jpg',
                                    width: double.infinity,
                                    fit: BoxFit.cover),
                        Container(
                          width: double.infinity,
                          height: 250,
                          color: const Color.fromARGB(155, 109, 108, 108),
                        ),
                        Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.add_a_photo,
                                  size: 40,
                                  color:
                                      const Color.fromARGB(205, 255, 255, 255)),
                              Text("Upload your recipe photo",
                                  style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: const Color.fromARGB(
                                          205, 255, 255, 255))),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // ------------------ Edit / Add Form --------------------------------
                Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    children: [
                      // Title
                      TextFormField(
                        controller: _titleController,
                        decoration: InputDecoration(labelText: 'Recipe Title'),
                        validator: (value) =>
                            value!.isEmpty ? 'Title is requied' : null,
                        keyboardType: TextInputType.text,
                      ),
                      SizedBox(
                        height: 16,
                      ),

                      TextFormField(
                        controller: _instructionsController,
                        decoration: InputDecoration(labelText: 'Instructions'),
                        maxLines: 3,
                        validator: (value) =>
                            value!.isEmpty ? 'Instructions are requied' : null,
                      ),
                      SizedBox(
                        height: 16,
                      ),

                      // -------------- Ingredients ---------------------
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SectionTitle(titleText: "Ingredients"),
                        ],
                      ),
                      Column(
                        spacing: 8,
                        children: _ingredientList.length == 0
                            ? [
                                Padding(
                                  padding: const EdgeInsets.only(
                                      top: 2.0, bottom: 8.0),
                                  child: Text(
                                    "Add ingredients to your recipe",
                                    style:
                                        TextStyle(color: AppColors.textSubtile),
                                  ),
                                ),
                              ]
                            : List.generate(_ingredientList.length, (index) {
                                return Row(
                                  children: [
                                    // Name
                                    Expanded(
                                      child: TextFormField(
                                        decoration:
                                            InputDecoration(hintText: "Name"),
                                        initialValue: _ingredientList[index]
                                            ['name'],
                                        onChanged: (val) =>
                                            _ingredientList[index]['name'] =
                                                val,
                                      ),
                                    ),
                                    SizedBox(width: 8),
                                    // Amount
                                    SizedBox(
                                      width: 50,
                                      child: TextFormField(
                                        initialValue: _ingredientList[index]
                                            ["amount"],
                                        decoration:
                                            InputDecoration(hintText: '0'),
                                        keyboardType: TextInputType.number,
                                        validator: (value) =>
                                            value!.isEmpty ? 'Required' : null,
                                        onChanged: (value) =>
                                            _ingredientList[index]["amount"] =
                                                value,
                                      ),
                                    ),
                                    SizedBox(width: 8),
                                    // Unit
                                    SizedBox(
                                      width: 80,
                                      child: TextFormField(
                                        initialValue: _ingredientList[index]
                                            ["unit"],
                                        decoration:
                                            InputDecoration(hintText: 'Unit'),
                                        validator: (value) =>
                                            value!.isEmpty ? 'Required' : null,
                                        onChanged: (value) =>
                                            _ingredientList[index]["unit"] =
                                                value,
                                      ),
                                    ),
                                    SizedBox(width: 8),
                                    // Remove button
                                    IconButton(
                                      icon: Icon(Icons.remove_circle,
                                          color: Colors.red),
                                      onPressed: () => _removeIngredient(index),
                                    ),
                                  ],
                                );
                              }),
                      ),
                      Center(
                        child: IconButton(
                            onPressed: _addIngredient,
                            icon: Icon(Icons.add_circle)),
                      ),
                      // ---------------------------------------

                      // Steps
                      // -------------- Steps ---------------------
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SectionTitle(titleText: "Steps"),
                        ],
                      ),
                      Column(
                        spacing: 8,
                        children: _steps.length == 0
                            ? [
                                Padding(
                                  padding: const EdgeInsets.only(
                                      top: 2.0, bottom: 8.0),
                                  child: Text(
                                    "Add steps to guide your cooking",
                                    style:
                                        TextStyle(color: AppColors.textSubtile),
                                  ),
                                ),
                              ]
                            : List.generate(_steps.length, (index) {
                                return Row(
                                  children: [
                                    // Order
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
                                    SizedBox(width: 8),
                                    // Step
                                    Expanded(
                                      child: TextFormField(
                                        decoration: InputDecoration(
                                            hintText: "Step..."),
                                        initialValue: _steps[index],
                                        onChanged: (val) => _steps[index] = val,
                                      ),
                                    ),

                                    // Remove button
                                    IconButton(
                                      icon: Icon(Icons.remove_circle,
                                          color: Colors.red),
                                      onPressed: () => _removeStep(index),
                                    ),
                                  ],
                                );
                              }),
                      ),
                      Center(
                        child: IconButton(
                            onPressed: _addStep, icon: Icon(Icons.add_circle)),
                      ),
                      SizedBox(height: 24),
                      // ---------------------------------------

                      // Album dropdown
                      DropdownButtonFormField<int>(
                          value: _selectedAlbumId,
                          decoration:
                              InputDecoration(labelText: 'Save to Album'),
                          items: _albums
                              .map((e) => DropdownMenuItem<int>(
                                    value: e.id,
                                    child: Text(e.name),
                                  ))
                              .toList(),
                          onChanged: (value) {
                            setState(() {
                              _selectedAlbumId = value!;
                            });
                          }),
                      SizedBox(height: 20),
                    ],
                  ),
                ),
              ],
            ),
          )),
    );
  }
}
