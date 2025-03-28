import 'package:finalproject/core/app_colors.dart';
import 'package:finalproject/core/app_theme.dart';
import 'package:finalproject/models/recipe_model.dart';
import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';

class RecipeFormPage extends StatefulWidget {
  final Recipe? recipe;

  const RecipeFormPage({Key? key, this.recipe}) : super(key: key);

  // Dummy data for edit
  //const RecipeFormPage({Key? key}) : super(key: key);

  @override
  _RecipeFormPageState createState() => _RecipeFormPageState();
}

class _RecipeFormPageState extends State<RecipeFormPage> {
  //Recipe? recipe;
  /** Dummy Data */
  final List<Map<String, dynamic>> _albums = [
    {'id': 1, 'name': 'Favorite'},
    {'id': 2, 'name': 'Pupusa'},
    {'id': 3, 'name': 'Fried Rice'},
    {'id': 4, 'name': 'Bibimbap'},
  ];
  // Recipe recipe = Recipe(
  //   id: null,
  //   title: "Fried Rice",
  //   ingredients: [
  //     {"name": "cooked rice", "amount": "2", "unit": "cup"},
  //     {"name": "shrimp", "amount": "1", "unit": "cup"},
  //     {"name": "eggs", "amount": "2", "unit": "(beaten)"},
  //     {"name": "mixed vegetables", "amount": "1", "unit": "cup"},
  //     {"name": "vegetable oil", "amount": "2", "unit": "tbsp"},
  //     {"name": "soy sauce", "amount": "2", "unit": "tbsp"},
  //     {"name": "sesame oil", "amount": "1", "unit": "tsp"},
  //     {"name": "garlic", "amount": "2", "unit": "cloves"},
  //     {"name": "green onions", "amount": "2", "unit": "(chopped)"},
  //   ],
  //   instructions:
  //       "Stir-fried rice with vegetables, eggs, and protein, seasoned with soy sauce for a savory, flavorful dish.",
  //   coverImage:
  //       'https://www.themealdb.com//images//media//meals//ryppsv1511815505.jpg',
  //   albumId: 3,
  // );

  //Form elements
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _instructionsController;
  late List<Map<String, dynamic>> _ingredientList;
  late int _selectedAlbumId;
  late String _coverImage;

  bool get isEditing => widget.recipe != null;

  @override
  void initState() {
    super.initState();

    // Initialize form data based on edit or create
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
    _selectedAlbumId = widget.recipe?.albumId ?? 1;
    _coverImage = widget.recipe?.coverImage ??
        'https://www.themealdb.com//images//media//meals//ryppsv1511815505.jpg';
  }

  void _selectImage() {}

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

  void _saveRecipe() {
    if (_formKey.currentState!.validate()) {
      Recipe updatedRecipe = Recipe(
        title: _titleController.text,
        instructions: _instructionsController.text,
        ingredients: _ingredientList,
        coverImage: _coverImage,
        albumId: _selectedAlbumId,
      );

      //TODO: db operation to add / update the recipe

      Navigator.pop(context, updatedRecipe);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? "Edit Recipe" : "Create Recipe"),
        leading: BackButton(),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(16.0),
        child: ElevatedButton(
          onPressed: _saveRecipe,
          style: ElevatedButton.styleFrom(
            minimumSize: Size(double.infinity, 50), // Makes button full width
          ),
          child: Text(isEditing ? 'Update Recipe' : 'Create Recipe'),
        ),
      ),
      body: SingleChildScrollView(
          padding: EdgeInsets.all(0),
          child: Column(
            children: [
              // Cover image
              InkWell(
                onTap: _selectImage,
                child: SizedBox(
                  height: 250,
                  child: Stack(
                    children: [
                      Image.network(_coverImage!,
                          width: double.infinity, fit: BoxFit.cover),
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
                    ),
                    SizedBox(
                      height: 16,
                    ),

                    // Instructions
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

                    // Ingredients
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        section_title(titleText: "Ingredients"),
                      ],
                    ),
                    Column(
                      spacing: 8,
                      children: _ingredientList.length == 0
                          ? [
                              Padding(
                                padding: const EdgeInsets.only(
                                    top: 16.0, bottom: 16.0),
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
                                          _ingredientList[index]['name'] = val,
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
                    SizedBox(height: 16),

                    // Album dropdown
                    DropdownButtonFormField<int>(
                        value: _selectedAlbumId,
                        decoration: InputDecoration(labelText: 'Save to Album'),
                        items: _albums
                            .map((e) => DropdownMenuItem<int>(
                                  value: e['id'],
                                  child: Text(e['name']),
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
          )),
    );
  }
}

class section_title extends StatelessWidget {
  final String titleText;
  const section_title({super.key, required this.titleText});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        titleText,
        maxLines: 1,
        style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).primaryColor),
      ),
    );
  }
}
