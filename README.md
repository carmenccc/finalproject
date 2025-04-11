# Backend Documentation

This documentation covers:

- Data Structures
- Methods for interacting with the database
- Provider methods for state management

## 1. Relevant Files

```
📁 finalproject/
├── 📁 lib/
│   ├── 📁 database/
│   │   ├── db_connection.dart    // Control db schema here
│   │   ├── album_db_helper.dart
│   │   ├── recipe_db_helper.dart
│   │   └── dummy_data.dart       // Modify inital seeding data here
│   ├── 📁 models/
│   │   ├── album_model.dart
│   │   ├── recipe_model.dart
│   │   ├── album_db_result.dart
│   │   └── recipe_db_result.dart
│   ├── 📁 providers/             // Use methods from providers for CRUD
│   │   ├── album_provider.dart
│   │   └── recipe_provider.dart
│   └── main.dart
├── pubspec.yaml
└── README.md
```

## 2. Database Schema

_File_: 📁 /lib/database/db_connection.dart

```dart

CREATE TABLE albums (
    albumId INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL
);

CREATE TABLE recipes (
    recipeId INTEGER PRIMARY KEY AUTOINCREMENT,
    title TEXT NOT NULL,
    coverImage TEXT,
    ingredients TEXT,
    instructions TEXT,
    steps TEXT,
    albumId INTEGER,
    FOREIGN KEY(albumId) REFERENCES albums(albumId) ON DELETE CASCADE
);
```

## 3. Data Models

### 3.1 AlbumModel

```dart
class  AlbumModel {
	final  int?  id;
	final  String  name;
};

// Example
AlbumModel(
  id: 1,
  name: "Album Title",
);
```

### 3.2 RecipeModel

```dart
class  RecipeModel {
	final  int?  id;
	final  String  title;
	final  List<Map<String, dynamic>>
	ingredients;  // List of ingredients [{"name": "", "amount": "", "unit": ""}]
	final  String  instructions;
	final  List<String>?  steps;
	final  String?  coverImage;
	final  int  albumId;
};

// Example
RecipeModel(
 id: 1,
 name: "Spaghetti Bolognese",
 ingredients: ["Spaghetti", "Tomato Sauce", "Ground Beef", "Onion"],
 instructions: "Cook spaghetti and prepare sauce with ground beef...",
 createdAt: DateTime.now(),
 albumId: 1,
 updatedAt: null,
);
```

## 4. Providers

### 4.1 AlbumProvider

_File_: 📁 /lib/providers/album_provider.dart

**Purpose**: Communicates with the `AlbumDbHelper` to perform CRUD operations on the `albums` table. This class uses `ChangeNotifier` to automatically update the UI when changes occur to the album data.

**State Management**: `allAlbums`: A list of all albums currently loaded into the provider.

| Method                          | Description                                                           | Parameters         | Returns                                                                    |
| ------------------------------- | --------------------------------------------------------------------- | ------------------ | -------------------------------------------------------------------------- |
| `loadAllAlbums()`               | Loads all albums from the database and updates the `_allAlbums` list. | _(none)_           | `String?` — returns `null` if successful, an error message if unsuccessful |
| `addAlbum(AlbumModel album)`    | Adds a new album to the database.                                     | `AlbumModel album` | `String?` — returns `null` if successful, an error message if unsuccessful |
| `deleteAlbum(int id)`           | Deletes an album from the database by its ID.                         | `int id`           | `String?` — returns `null` if successful, an error message if unsuccessful |
| `updateAlbum(AlbumModel album)` | Updates an existing album in the database.                            | `AlbumModel album` | `String?` — returns `null` if successful, an error message if unsuccessful |

---

**💡 Usage Example**

```dart
final provider = context.read<AlbumProvider>();

// Load all albums
// This method will notify the subsriber widget to update UI
String? error = await provider.loadAllAlbums();
if (error == null) {
  print("Albums loaded successfully");
} else {
  print("Error: $error");
}

/// -------All the other methods call the loadAllAlbums() internally -----
// Add a new album
AlbumModel newAlbum = AlbumModel(name: "New Album");
error = await provider.addAlbum(newAlbum);
if (error == null) {
  print("Album added successfully");
} else {
  print("Error: $error");
}

// Delete an album by ID
error = await provider.deleteAlbum(1);
if (error == null) {
  print("Album deleted successfully");
} else {
  print("Error: $error");
}

// Update an existing album
AlbumModel updatedAlbum = AlbumModel(id: 1, name: "Updated Album");
error = await provider.updateAlbum(updatedAlbum);
if (error == null) {
  print("Album updated successfully");
} else {
  print("Error: $error");
}
```

### 4.2 RecipeProvider

_File_: 📁 /lib/providers/recipe_provider.dart

**Purpose**: Communicates with the `RecipeDbHelper` to perform CRUD operations on the `recipes` table. This class uses `ChangeNotifier` to notify listeners (e.g., the UI) when the recipe list is updated.

**State**: `allRecipes`: A list of all recipes currently loaded into the provider.

| Method                             | Description                                                             | Parameters           | Returns                                                                                              |
| ---------------------------------- | ----------------------------------------------------------------------- | -------------------- | ---------------------------------------------------------------------------------------------------- |
| `loadAllRecipes()`                 | Loads all recipes from the database and updates the `_allRecipes` list. | _(none)_             | `String?` — returns `null` if successful, an error message if unsuccessful                           |
| `addRecipe(RecipeModel recipe)`    | Adds a new recipe to the database.                                      | `RecipeModel recipe` | `RecipeDBResult` — returns the inserted recipe in the recipeList if successful, empty list if failed |
| `deleteRecipe(int id)`             | Deletes a recipe from the database by its ID.                           | `int id`             | `String?` — returns `null` if successful, an error message if unsuccessful                           |
| `updateRecipe(RecipeModel recipe)` | Updates an existing recipe in the database.                             | `RecipeModel recipe` | `String?` — returns `null` if successful, an error message if unsuccessful                           |

---

**💡 Usage Example**

```dart
final provider = context.read<RecipeProvider>();

// Load all recipes
String? error = await provider.loadAllRecipes();
if (error == null) {
  print("Recipes loaded successfully");
} else {
  print("Error: $error");
}

// Add a new recipe
RecipeModel newRecipe = RecipeModel(name: "New Recipe", albumId: 1);
error = await provider.addRecipe(newRecipe);
if (error == null) {
  print("Recipe added successfully");
} else {
  print("Error: $error");
}

// Delete a recipe by ID
error = await provider.deleteRecipe(1);
if (error == null) {
  print("Recipe deleted successfully");
} else {
  print("Error: $error");
}

// Update an existing recipe
RecipeModel updatedRecipe = RecipeModel(id: 1, name: "Updated Recipe", albumId: 1);
error = await provider.updateRecipe(updatedRecipe);
if (error == null) {
  print("Recipe updated successfully");
} else {
  print("Error: $error");
}
```

## 5. Database Methods

### 5.1 DBConnection

_File_: 📁 /lib/database/db_connection.dart

**Purpose**:

- Manages the DB connection
- Create database schema
- Seed inital data

**Methods**:

- `recipeAppDatabase`: A getter that provides the database connection.
- `_createDatabase`: Creates tables (albums and recipes) when the database is initialized.
- `_seedData`: Inserts initial dummy data into the database from the dummy_data.dart.

### 5.2 AlbumDbHelper

_File_: 📁 /lib/database/album_db_helper.dart

**Purpose**: CRUD methods to directly interact with the `albums` table in the database.

**Methods**:

- `insertAlbum(AlbumModel album)`: Inserts a new album into the database.
- `readAllAlbums()`: Retrieves all albums from the database.
- `readAlbumById(int id)`: Retrieves a specific album by its ID.
- `updateAlbum(AlbumModel album)`: Updates an existing album in the database.
- `deleteAlbum(int id)`: Deletes an album from the database.

**Return Type**: `AlbumDBResult`

| Field       | Type               | Description                                    |
| ----------- | ------------------ | ---------------------------------------------- |
| `isSuccess` | `bool`             | Indicates whether the operation was successful |
| `message`   | `String`           | Description or error message                   |
| `albumList` | `List<AlbumModel>` | List of albums (used in read methods)          |

---

### 5.3 RecipeDbHelper

_File_: 📁 /lib/database/recipe_db_helper.dart

**Purpose**: CRUD methods to directly interact with the `albums` table in the database.

**Methods**:

- `insertRecipe(RecipeModel recipe)`: Inserts a new recipe into the database.
- `readAllRecipes()`: Retrieves all recipes from the database.
- `readRecipeById(int id)`: Retrieves a specific recipe by its ID.
- `getRecipesByAlbumId(int albumId)`: Retrieves recipes by the album ID.
- `updateRecipe(RecipeModel recipe)`: Updates an existing recipe in the database.
- `deleteRecipe(int id)`: Deletes a recipe from the database.

**Return Type**: `RecipeDBResult`

| Field        | Type                | Description                                       |
| ------------ | ------------------- | ------------------------------------------------- |
| `isSuccess`  | `bool`              | Indicates whether the operation was successful    |
| `message`    | `String`            | Description or error message                      |
| `recipeList` | `List<RecipeModel>` | List of recipes (used in read and insert methods) |
