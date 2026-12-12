import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/category.dart';
import '../models/meal.dart';

// Every call to TheMealDB is made here, never inside a widget.
class MealApi {
  static const String baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  // Sends one GET request and returns the decoded JSON.
  // Throws if there is no internet, the server is too slow or it fails.
  Future<Map<String, dynamic>> _get(String path) async {
    final response = await http
        .get(Uri.parse('$baseUrl/$path'))
        .timeout(const Duration(seconds: 30)); // first load can be slow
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

  Future<List<Meal>> fetchMealsByCategory(String category) async {
    final data = await _get(
      'filter.php?c=${Uri.encodeQueryComponent(category)}',
    );
    return _toMeals(data);
  }

  // Full details of one meal.
  Future<Meal> fetchMeal(String id) async {
    final data = await _get('lookup.php?i=${Uri.encodeQueryComponent(id)}');
    final meals = _toMeals(data);
    if (meals.isEmpty) {
      throw Exception('Meal not found');
    }
    return meals.first;
  }

  // Meals whose name contains the text. Empty list if there are none.
  Future<List<Meal>> searchMeals(String name) async {
    final data = await _get('search.php?s=${Uri.encodeQueryComponent(name)}');
    return _toMeals(data);
  }

  // Turns {"meals": [...]} into Meal objects.
  // The API sends {"meals": null} when there is nothing, so use an empty list.
  List<Meal> _toMeals(Map<String, dynamic> data) {
    final List list = data['meals'] ?? [];
    return list.map((json) => Meal.fromJson(json)).toList();
  }
}
