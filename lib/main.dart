import 'package:finalproject/app.dart';
import 'package:finalproject/providers/auth_provider.dart';
import 'package:finalproject/providers/recipe_provider.dart';
import 'package:finalproject/widgets/main_layout.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(providers: [
      //ChangeNotifierProvider(create: (_) => AuthProvider()),
      ChangeNotifierProvider(create: (_) => RecipeProvider())
    ], child: App());
  }
}
