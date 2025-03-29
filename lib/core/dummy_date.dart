import 'package:finalproject/models/recipe_model.dart';

/**List of albums */
List<Map<String, dynamic>> dummyAlbums = [
  {'id': 1, 'name': 'Beef Noodle Soup'},
  {'id': 2, 'name': 'Pupusa'},
  {'id': 3, 'name': 'Spicy Ramen'},
  {'id': 4, 'name': 'Beef Stew'},
  {'id': 5, 'name': 'Beef Brisket'},
  {'id': 6, 'name': 'Bibimbap'},
  {'id': 7, 'name': 'Fried Rice'},
  {'id': 8, 'name': 'Shawarma'},
];

/**List of recipes */
List<Recipe> dummyRecipes = [
  Recipe(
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
    coverImage:
        'https://www.themealdb.com/images/media/meals/sxxpst1468569714.jpg',
    albumId: 1,
  ),
  Recipe(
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
    coverImage:
        'https://www.themealdb.com/images/media/meals/yqpvwp1511813387.jpg',
    albumId: 2,
  ),
  Recipe(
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
    coverImage:
        'https://www.themealdb.com/images/media/meals/uyqrrv1511816027.jpg',
    albumId: 3,
  ),
  Recipe(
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
    coverImage:
        'https://www.themealdb.com/images/media/meals/vptqpw1511798500.jpg',
    albumId: 4,
  ),
  Recipe(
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
    coverImage:
        'https://www.themealdb.com/images/media/meals/sxxpst1468569714.jpg',
    albumId: 5,
  ),
  Recipe(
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
    coverImage:
        'https://www.themealdb.com/images/media/meals/adxcbq1619787919.jpg',
    albumId: 6,
  ),
  Recipe(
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
    coverImage:
        'https://www.themealdb.com/images/media/meals/ryppsv1511815505.jpg',
    albumId: 7,
  ),
  Recipe(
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
    coverImage:
        'https://www.themealdb.com/images/media/meals/kcv6hj1598733479.jpg',
    albumId: 8,
  ),
];

/**One single recipe */
Recipe dummyRecipe = Recipe(
  id: 7,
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
  albumId: 7,
);
