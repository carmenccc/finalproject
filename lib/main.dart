import 'package:finalproject/app.dart';
import 'package:finalproject/providers/album_provider.dart';
import 'package:finalproject/providers/recipe_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
        /* Providers for centralized recipe data managing */
        providers: [
          ChangeNotifierProvider(create: (_) => RecipeProvider()),
          ChangeNotifierProvider(create: (_) => AlbumProvider()),
        ],
        child: Consumer2<AlbumProvider, RecipeProvider>(
            builder: (context, albums, recipes, child) {
          // Load provider data on app start
          albums.loadAllAlbums();
          recipes.loadAllRecipes();
          return App();
        }));
  }
}
