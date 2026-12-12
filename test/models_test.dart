import 'package:flutter_test/flutter_test.dart';
import 'package:recipe_explorer/models/category.dart';
import 'package:recipe_explorer/models/meal.dart';

void main() {
  test('Category.fromJson reads the name and image', () {
    final category = Category.fromJson({
      'strCategory': 'Seafood',
      'strCategoryThumb': 'seafood.png',
    });
    expect(category.name, 'Seafood');
    expect(category.imageUrl, 'seafood.png');
  });

  test('Meal.fromJson keeps only the filled ingredients', () {
    final meal = Meal.fromJson({
      'idMeal': '1',
      'strMeal': 'Soup',
      'strIngredient1': 'water',
      'strMeasure1': '1 cup',
      'strIngredient2': 'salt',
      'strMeasure2': null,
      'strIngredient3': '',
      'strMeasure3': ' ',
      'strIngredient4': null,
    });
    expect(meal.ingredients, ['1 cup water', 'salt']);
    expect(meal.area, ''); // a missing field becomes an empty string
  });

  test('a saved favorite can be read back', () {
    const meal = Meal(id: '1', name: 'Soup', imageUrl: 'soup.jpg');
    final copy = Meal.fromJson(meal.toJson());
    expect(copy.id, '1');
    expect(copy.name, 'Soup');
    expect(copy.imageUrl, 'soup.jpg');
  });
}
