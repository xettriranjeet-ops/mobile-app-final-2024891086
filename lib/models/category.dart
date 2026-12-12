// One meal category, for example "Seafood".
class Category {
  final String name;
  final String imageUrl;

  const Category({required this.name, required this.imageUrl});

  // Builds a Category from one item of the API's "categories" list.
  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      name: json['strCategory'] ?? '',
      imageUrl: json['strCategoryThumb'] ?? '',
    );
  }
}
