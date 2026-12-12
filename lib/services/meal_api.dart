import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/category.dart';

// Every call to TheMealDB is made here, never inside a widget.
class MealApi {
  static const String baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  // Sends one GET request and returns the decoded JSON.
  // Throws if there is no internet, the server is too slow or it fails.
  Future<Map<String, dynamic>> _get(String path) async {
    final response = await http
        .get(Uri.parse('$baseUrl/$path'))
        .timeout(const Duration(seconds: 10));
    if (response.statusCode != 200) {
      throw Exception('Request failed: ${response.statusCode}');
    }
    return jsonDecode(response.body);
  }

  Future<List<Category>> fetchCategories() async {
    final data = await _get('categories.php');
    final List list = data['categories'] ?? [];
    return list.map((json) => Category.fromJson(json)).toList();
  }
}
