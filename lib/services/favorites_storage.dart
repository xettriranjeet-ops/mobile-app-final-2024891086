import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/meal.dart';

// Saves the favorite meals on the device with shared_preferences.
// Each meal is stored as one JSON string in a list of strings.
class FavoritesStorage {
  static const String _key = 'favorites';

  Future<List<Meal>> load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(_key) ?? []; // null on the first run
    return saved.map((text) => Meal.fromJson(jsonDecode(text))).toList();
  }

  Future<bool> isFavorite(String id) async {
    final meals = await load();
    return meals.any((meal) => meal.id == id);
  }

  // Removes the meal if it is saved, adds it if it is not.
  // Returns true if the meal is a favorite afterwards.
  Future<bool> toggle(Meal meal) async {
    final meals = await load();
    final wasSaved = meals.any((saved) => saved.id == meal.id);
    if (wasSaved) {
      meals.removeWhere((saved) => saved.id == meal.id);
    } else {
      meals.add(meal);
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _key,
      meals.map((saved) => jsonEncode(saved.toJson())).toList(),
    );
    return !wasSaved;
  }
}
