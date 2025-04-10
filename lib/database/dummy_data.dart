import 'package:finalproject/models/album_model.dart';
import 'package:finalproject/models/recipe_model.dart';

/**List of albums */
List<AlbumModel> dummyAlbums = [
  AlbumModel(id: 0, name: 'Default'),
  AlbumModel(id: 1, name: 'Noodles'),
  AlbumModel(id: 2, name: 'Main Course'),
  AlbumModel(id: 3, name: 'Apetizer'),
  AlbumModel(id: 4, name: 'Wraps'),
  // {'id': 5, 'name': 'Beef Brisket'},
  // {'id': 6, 'name': 'Bibimbap'},
  // {'id': 7, 'name': 'Fried Rice'},
  // {'id': 8, 'name': 'Shawarma'},
];

/**List of recipes */
List<RecipeModel> dummyRecipes = [
  RecipeModel(
    id: 1,
    title: "Beef Noodle Soup",
    ingredients: [
      {"name": "beef shank", "amount": "500", "unit": "g"},
      {"name": "wheat noodles", "amount": "2", "unit": "servings"},
      {"name": "beef broth", "amount": "4", "unit": "cups"},
      {"name": "garlic", "amount": "3", "unit": "cloves"},
      {"name": "ginger", "amount": "1", "unit": "tbsp"},
      {"name": "soy sauce", "amount": "3", "unit": "tbsp"},
      {"name": "star anise", "amount": "2", "unit": "pieces"},
      {"name": "green onions", "amount": "2", "unit": "(chopped)"},
    ],
    instructions:
        "Simmer beef and spices to create a flavorful broth, then serve over wheat noodles with green onions.",
    steps: [
      "Boil beef broth, then add beef shank, garlic, ginger, and star anise.",
      "Simmer for 1 hour until beef is tender.",
      "Cook wheat noodles separately and place them in a bowl.",
      "Pour hot broth over the noodles and garnish with green onions."
    ],
    // coverImage:
    //     "https://www.themealdb.com/images/media/meals/sxxpst1468569714.jpg",
    albumId: 1,
  ),
  RecipeModel(
    id: 2,
    title: "Pupusa",
    ingredients: [
      {"name": "masa harina", "amount": "2", "unit": "cups"},
      {"name": "water", "amount": "1.5", "unit": "cups"},
      {"name": "cheese", "amount": "1", "unit": "cup"},
      {"name": "refried beans", "amount": "0.5", "unit": "cup"},
      {"name": "salt", "amount": "0.5", "unit": "tsp"},
    ],
    instructions:
        "Mix masa dough, stuff with cheese and beans, flatten into discs, and cook on a hot griddle.",
    steps: [
      "Mix masa harina, water, and salt until a soft dough forms.",
      "Flatten a portion of dough, add cheese and beans, then seal and shape into a disc.",
      "Cook on a hot griddle for 4 minutes per side until golden brown.",
      "Serve warm with salsa or curtido."
    ],
    // coverImage:
    //     "https://www.themealdb.com/images/media/meals/ryppsv1511815505.jpg",
    albumId: 2,
  ),
  RecipeModel(
    id: 3,
    title: "Spicy Ramen",
    ingredients: [
      {"name": "ramen noodles", "amount": "2", "unit": "packs"},
      {"name": "chicken broth", "amount": "4", "unit": "cups"},
      {"name": "chili paste", "amount": "2", "unit": "tbsp"},
      {"name": "garlic", "amount": "3", "unit": "cloves"},
      {"name": "soft-boiled eggs", "amount": "2", "unit": "(halved)"},
      {"name": "green onions", "amount": "2", "unit": "(chopped)"},
      {"name": "mushrooms", "amount": "1", "unit": "cup"},
      {"name": "soy sauce", "amount": "2", "unit": "tbsp"},
    ],
    instructions:
        "Boil broth with chili paste and garlic, cook ramen noodles, and serve topped with eggs, onions, and mushrooms.",
    steps: [
      "Bring chicken broth to a boil, then add chili paste and minced garlic.",
      "Simmer for 5 minutes, then add soy sauce and mushrooms.",
      "Cook ramen noodles separately and add them to the broth.",
      "Top with halved soft-boiled eggs and chopped green onions."
    ],
    // coverImage:
    //     "https://www.themealdb.com/images/media/meals/adxcbq1619787919.jpg",
    albumId: 1,
  ),
  RecipeModel(
    id: 4,
    title: "Beef Stew",
    ingredients: [
      {"name": "beef chuck", "amount": "500", "unit": "g"},
      {"name": "carrots", "amount": "2", "unit": "pieces"},
      {"name": "potatoes", "amount": "2", "unit": "pieces"},
      {"name": "beef broth", "amount": "4", "unit": "cups"},
      {"name": "onion", "amount": "1", "unit": "(chopped)"},
      {"name": "garlic", "amount": "2", "unit": "cloves"},
      {"name": "tomato paste", "amount": "2", "unit": "tbsp"},
      {"name": "bay leaves", "amount": "2", "unit": "leaves"},
    ],
    instructions:
        "Brown beef, then simmer with broth, vegetables, and seasonings until tender and flavorful.",
    steps: [
      "Brown beef in a pot with oil.",
      "Add onions, garlic, and tomato paste, then cook for 3 minutes.",
      "Pour in beef broth and bay leaves, then simmer for 1 hour.",
      "Add carrots and potatoes, then cook for another 30 minutes."
    ],
    // coverImage:
    //     "https://www.themealdb.com/images/media/meals/vptqpw1511798500.jpg",
    albumId: 2,
  ),
  RecipeModel(
    id: 5,
    title: "Beef Brisket",
    ingredients: [
      {"name": "beef brisket", "amount": "1.5", "unit": "kg"},
      {"name": "onion", "amount": "1", "unit": "(sliced)"},
      {"name": "garlic", "amount": "4", "unit": "cloves"},
      {"name": "beef broth", "amount": "2", "unit": "cups"},
      {"name": "soy sauce", "amount": "3", "unit": "tbsp"},
      {"name": "brown sugar", "amount": "2", "unit": "tbsp"},
      {"name": "bay leaves", "amount": "2", "unit": "leaves"},
    ],
    instructions:
        "Slow cook brisket with seasonings and broth until tender and flavorful.",
    steps: [
      "Sear brisket on all sides in a hot pan.",
      "Place in a slow cooker with onion, garlic, broth, soy sauce, sugar, and bay leaves.",
      "Cook on low for 6-8 hours until tender.",
      "Slice and serve with sauce."
    ],
    // coverImage:
    //     "https://www.themealdb.com/images/media/meals/wvpsxx1468256321.jpg",
    albumId: 3,
  ),
  RecipeModel(
    id: 6,
    title: "Bibimbap",
    ingredients: [
      {"name": "rice", "amount": "2", "unit": "cups"},
      {"name": "beef", "amount": "200", "unit": "g"},
      {"name": "spinach", "amount": "1", "unit": "cup"},
      {"name": "carrots", "amount": "1", "unit": "cup"},
      {"name": "egg", "amount": "1", "unit": "(fried)"},
      {"name": "gochujang", "amount": "2", "unit": "tbsp"},
    ],
    instructions:
        "Serve rice with sautéed vegetables, beef, and egg, topped with gochujang sauce.",
    steps: [
      "Cook beef and vegetables separately.",
      "Serve over rice with a fried egg.",
      "Drizzle with gochujang sauce and mix before eating."
    ],
    // coverImage:
    //     "https://www.themealdb.com/images/media/meals/adxcbq1619787919.jpg",
    albumId: 2,
  ),
  RecipeModel(
    id: 7,
    title: "Fried Rice",
    ingredients: [
      {"name": "cooked rice", "amount": "2", "unit": "cups"},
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
    steps: [
      "Heat oil in a wok, then sauté garlic and shrimp.",
      "Add beaten eggs and cook until scrambled.",
      "Add cooked rice, mixed vegetables, soy sauce, and sesame oil.",
      "Stir-fry until heated through, then top with green onions."
    ],
    // coverImage:
    //     "https://www.themealdb.com/images/media/meals/ryppsv1511815505.jpg",
    albumId: 2,
  ),
  RecipeModel(
    id: 8,
    title: "Shawarma",
    ingredients: [
      {"name": "chicken thighs", "amount": "500", "unit": "g"},
      {"name": "garlic", "amount": "3", "unit": "cloves"},
      {"name": "yogurt", "amount": "1", "unit": "cup"},
      {"name": "lemon juice", "amount": "2", "unit": "tbsp"},
      {"name": "pita bread", "amount": "4", "unit": "pieces"},
      {"name": "cucumber", "amount": "1", "unit": "(sliced)"},
      {"name": "tomato", "amount": "1", "unit": "(sliced)"},
    ],
    instructions:
        "Marinate chicken in yogurt and spices, grill, then serve in pita with fresh vegetables.",
    steps: [
      "Marinate chicken in yogurt, garlic, lemon juice, and spices for 2 hours.",
      "Grill chicken until cooked through, then slice.",
      "Serve in pita bread with cucumber and tomato slices."
    ],
    // coverImage:
    //     "https://www.themealdb.com/images/media/meals/kcv6hj1598733479.jpg",
    albumId: 4,
  ),
];

/**One single recipe */
RecipeModel dummyRecipe = RecipeModel(
  id: 7,
  title: "Fried Rice",
  ingredients: [
    {"name": "cooked rice", "amount": "2", "unit": "cups"},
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
  steps: [
    "Heat oil in a wok, then sauté garlic and shrimp.",
    "Add beaten eggs and cook until scrambled.",
    "Add cooked rice, mixed vegetables, soy sauce, and sesame oil.",
    "Stir-fry until heated through, then top with green onions."
  ],
  // coverImage:
  //     "https://www.themealdb.com/images/media/meals/ryppsv1511815505.jpg",
  albumId: 2,
);
