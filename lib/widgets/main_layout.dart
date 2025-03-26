import 'package:finalproject/views/collection_page.dart';
import 'package:finalproject/views/home_page.dart';
import 'package:finalproject/views/profile_page.dart';
import 'package:finalproject/widgets/app_bar.dart';
import 'package:flutter/material.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _selectedIndex = 0;
  final List<Widget> _pages = [
    const HomePage(),
    const CollectionPage(),
    const ProfilePage(),
  ];

  void _onItemTap(int tapIndex) {
    if (tapIndex == _selectedIndex) return;
    setState(() {
      _selectedIndex = tapIndex;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: "Recipe Manager",
      ),
      body: _pages[_selectedIndex],
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, "/recipePost");
        },
        tooltip: "Create Recipe",
        child: Icon(Icons.add),
      ),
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
            selectedItemColor: Colors.deepPurpleAccent,
            unselectedItemColor: const Color.fromRGBO(85, 127, 116, 0.741),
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
