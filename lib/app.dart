import 'package:finalproject/views/splash_screen.dart';
import 'package:finalproject/views/collection_page.dart';
import 'package:finalproject/views/home_page.dart';
import 'package:finalproject/views/profile_page.dart';
import 'package:finalproject/views/recipe_details_page.dart';
import 'package:finalproject/views/recipe_post.dart';
import 'package:finalproject/widgets/main_layout.dart';
import 'package:flutter/material.dart';
import 'package:finalproject/core/app_theme.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      // theme: ThemeData(
      //   // TODO
      //   colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      //   useMaterial3: true,
      // ),
      theme: AppTheme.lightTheme,
      initialRoute: '/splashScreen',
      routes: {
        '/splashScreen': (context) => SplashScreen(),
        //'/loginPage': (context) => LoginPage(),
        '/homePage': (context) => HomePage(),
        "/collectionPage": (context) => CollectionPage(),
        "/profilePage": (context) => ProfilePage(),
        "/recipeDetailsPage": (context) => RecipeDetailsPage(),
        "/recipePost": (context) => RecipeFormPage(),
      },
      home: MainLayout(),
    );
  }
}
