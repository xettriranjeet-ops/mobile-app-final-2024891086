// One meal. The list endpoint only gives id, name and image.
class Meal {
  final String id;
  final String name;
  final String imageUrl;

  const Meal({required this.id, required this.name, required this.imageUrl});

  factory Meal.fromJson(Map<String, dynamic> json) {
    return Meal(
      id: json['idMeal'] ?? '',
      name: json['strMeal'] ?? '',
      imageUrl: json['strMealThumb'] ?? '',
    );
  }
}
