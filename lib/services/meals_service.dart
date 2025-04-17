import 'dart:convert';
import 'package:http/http.dart' as http;

class MealsService {
  static const String baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  Future<List<Map<String, dynamic>>> getMealsByArea(String area) async {
    print('Fetching meals for area: $area');
    print('URL: $baseUrl/filter.php?a=$area');
    final response = await http.get(Uri.parse('$baseUrl/filter.php?a=$area'));

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      if (data['meals'] == null) return [];
      return List<Map<String, dynamic>>.from(data['meals']);
    } else {
      throw Exception('Failed to load meals');
    }
  }

  String getCountryFromLatLng(double lat, double lng) {
    // This is a simplified version. In a real app, you would use reverse geocoding
    // For demo purposes, we'll return 'Canadian' if in North America
    if (lat >= 25.0 && lat <= 71.0 && lng >= -140.0 && lng <= -50.0) {
      return 'Canadian';
    }
    return 'Canadian'; // Default to Canadian for demo
  }
}
