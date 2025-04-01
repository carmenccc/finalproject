import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  static const LatLng _pGooglePlex= LatLng(43.4783, -80.5241);
  @override
  Widget build(BuildContext context) {
    // Dummy data
    final String country = 'Canadian';
    final List<Map<String, String>> dummyDishes = [];

    return Column(
      children: [
        // Map banner section
        Container(
          height: 300,
          padding: EdgeInsets.all(24),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            boxShadow: [BoxShadow(blurRadius: 10, color: Colors.black26)],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: GoogleMap(initialCameraPosition:CameraPosition(
              target: _pGooglePlex,
              zoom: 8))
          ),
        ),

        // Dishes gallery
        Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            "Dishes from your country",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ),

        // Scrollable section of dishes GridView
        Expanded(
          child: SingleChildScrollView(
            child: Center(
              child: Text("Dishes Grid"),
            ),
          ),
        ),
      ],
    );
  }
}
