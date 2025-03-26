// import 'package:finalproject/models/recipe_model.dart';
// import 'package:finalproject/widgets/app_bar.dart';
// import 'package:flutter/material.dart';

// class RecipePost extends StatefulWidget {
//   // final Recipe? recipe;
//   // const RecipePost({Key? key, required this.recipe}) : super(key: key);

//   const RecipePost({super.key});

//   @override
//   State<RecipePost> createState() => _RecipePostState();
// }

// class _RecipePostState extends State<RecipePost> {
//   /** Dummy Data for a recipe */

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: CustomAppBar(
//         title: "Recipe Post",
//         showBackButton: true,
//       ),
//       body: Center(
//         child: Icon(Icons.book),
//       ),
//     );
//   }
// }

import 'package:finalproject/models/recipe_model.dart';
import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';

class RecipeFormPage extends StatefulWidget {
  final Recipe? recipe;

  const RecipeFormPage({Key? key, this.recipe}) : super(key: key);

  @override
  _RecipeFormPageState createState() => _RecipeFormPageState();
}

class _RecipeFormPageState extends State<RecipeFormPage> {
  late FormGroup form;

  bool get isEditing => widget.recipe != null;

  @override
  void initState() {
    super.initState();

    form = FormGroup({
      'title': FormControl<String>(
          value: widget.recipe?.title ?? '', validators: [Validators.required]),
      'instructions': FormControl<String>(
          value: widget.recipe?.instructions ?? '',
          validators: [Validators.required]),
      'coverImage': FormControl<String>(value: widget.recipe?.coverImage ?? ''),
      'ingredients': FormArray<FormGroup>(
        (widget.recipe?.ingredients
                    .map((ingredient) => _buildIngredientForm(ingredient))
                    .toList() ??
                [])
            .cast<AbstractControl<FormGroup>>(), // Explicit cast to fix error
      ),
    });
  }

  FormGroup _buildIngredientForm(Map<String, dynamic>? ingredient) {
    return FormGroup({
      'name': FormControl<String>(
        value: ingredient?['name'] ?? '',
        validators: [Validators.required],
      ),
      'amount': FormControl<String>(
        value: ingredient?['amount'] ?? '',
        validators: [Validators.required],
      ),
      'unit': FormControl<String>(
        value: ingredient?['unit'] ?? '',
      ),
    });
  }

  void _addIngredient() {
    (form.control('ingredients') as FormArray<FormGroup>)
        .add(_buildIngredientForm(null) as AbstractControl<FormGroup>);
  }

  void _removeIngredient(int index) {
    (form.control('ingredients') as FormArray<FormGroup>).removeAt(index);
  }

  void _saveRecipe() {
    if (form.valid) {
      final newRecipe = Recipe(
        id: widget.recipe?.id,
        title: form.control('title').value,
        ingredients: (form.control('ingredients') as FormArray)
            .controls
            .map((ingredientForm) => {
                  "name": (ingredientForm as FormGroup)
                      .control('name')
                      .value, // Cast each ingredientForm as FormGroup
                  "amount":
                      (ingredientForm as FormGroup).control('amount').value,
                  "unit": (ingredientForm as FormGroup).control('unit').value,
                })
            .toList(),
        instructions: form.control('instructions').value,
        coverImage: form.control('coverImage').value,
        albumId: widget.recipe?.albumId ?? 0,
      );

      if (isEditing) {
        // TODO: Call update function in provider
        print("Updating recipe: ${newRecipe.title}");
      } else {
        // TODO: Call create function in provider
        print("Creating new recipe: ${newRecipe.title}");
      }

      Navigator.pop(context, newRecipe);
    } else {
      form.markAllAsTouched(); // Show validation errors if any
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? "Edit Recipe" : "Create Recipe"),
        leading: BackButton(),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: ReactiveForm(
          formGroup: form,
          child: SingleChildScrollView(
            child: Column(
              children: [
                _buildStyledTextField('title', "Recipe Title"),
                SizedBox(height: 10),
                _buildStyledTextField('instructions', "Instructions",
                    maxLines: 3),
                SizedBox(height: 10),
                _buildStyledTextField('coverImage', "Cover Image URL"),
                SizedBox(height: 20),

                // **Ingredients Section**
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text("Ingredients",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ),
                SizedBox(height: 10),

                ReactiveFormArray(
                  formArrayName: 'ingredients',
                  builder: (context, formArray, child) {
                    return Column(
                      children:
                          List.generate(formArray.controls.length, (index) {
                        return _buildIngredientRow(index);
                      }),
                    );
                  },
                ),

                SizedBox(height: 10),
                ElevatedButton.icon(
                  onPressed: _addIngredient,
                  icon: Icon(Icons.add),
                  label: Text("Add Ingredient"),
                ),

                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _saveRecipe,
                  child: Text(isEditing ? "Update Recipe" : "Create Recipe"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStyledTextField(String controlName, String label,
      {int maxLines = 1}) {
    return ReactiveTextField<String>(
      formControlName: controlName,
      readOnly: isEditing, // Disable input when editing
      decoration: InputDecoration(
        labelText: label,
        border: isEditing ? InputBorder.none : OutlineInputBorder(),
        filled: isEditing,
        fillColor: isEditing ? Colors.grey[200] : Colors.white,
      ),
      maxLines: maxLines,
    );
  }

  Widget _buildIngredientRow(int index) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Expanded(
            child: ReactiveTextField<String>(
              formControlName: 'name',
              decoration: InputDecoration(labelText: "Name"),
            ),
          ),
          SizedBox(width: 10),
          Expanded(
            child: ReactiveTextField<String>(
              formControlName: 'amount',
              decoration: InputDecoration(labelText: "Amount"),
            ),
          ),
          SizedBox(width: 10),
          Expanded(
            child: ReactiveTextField<String>(
              formControlName: 'unit',
              decoration: InputDecoration(labelText: "Unit"),
            ),
          ),
          IconButton(
            icon: Icon(Icons.remove_circle, color: Colors.red),
            onPressed: () => _removeIngredient(index),
          ),
        ],
      ),
    );
  }
}
