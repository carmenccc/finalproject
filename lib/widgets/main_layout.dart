import 'package:finalproject/database/db_connection.dart';
import 'package:finalproject/views/collection_page.dart';
import 'package:finalproject/views/home_page.dart';
import 'package:finalproject/views/profile_page.dart';
import 'package:finalproject/views/recipe_post.dart';
import 'package:finalproject/widgets/app_bar.dart';
import 'package:flutter/material.dart';

/* Common Layout for Main Screens */
class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  /// State variables for bottom navigation
  int _selectedIndex = 0;
  final List<Widget> _pages = [
    const HomePage(),
    const CollectionPage(),
    const ProfilePage(),
  ];

  /// Handle bottom nav bar tap
  void _onItemTap(int tapIndex) {
    if (tapIndex == _selectedIndex) return;
    setState(() {
      _selectedIndex = tapIndex;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // // Temp app bar for dev environment
      // appBar: CustomAppBar(
      //   title: "Recipe Manager",
      //   showBackButton: false,
      //   actions: [
      //     // TEMP: button to reset dummy data
      //     IconButton(
      //         onPressed: () async {
      //           await DBConnection.dbRecipeApp.resetDatabase();
      //         },
      //         icon: Icon(Icons.settings_backup_restore)),
      //     // TEMP: button to download db file
      //     IconButton(
      //         onPressed: () async {
      //           await DBConnection.downloadDbFile();
      //         },
      //         icon: Icon(Icons.download)),
      //   ],
      // ),
      body: _pages[_selectedIndex],
      /* Floating button to create recipe page */
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => RecipeFormPage(),
            ),
          );
        },
        tooltip: "Create Recipe",
        child: Icon(Icons.add),
      ),
      /* Bottom Navigation Bar */
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(boxShadow: [
          BoxShadow(
            color: Colors.grey,
            offset: Offset(0, -4),
            blurRadius: 3,
          ),
        ]),
        child: BottomNavigationBar(
            currentIndex: _selectedIndex,
            onTap: _onItemTap,
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
              BottomNavigationBarItem(
                  icon: Icon(Icons.bookmark), label: "My Recipes"),
              BottomNavigationBarItem(
                  icon: Icon(Icons.person), label: "Profile"),
            ]),
      ),
    );
  }
}
