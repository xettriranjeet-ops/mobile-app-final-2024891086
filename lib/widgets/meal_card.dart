import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import 'network_photo.dart';

// One row in a list of meals: thumbnail and name.
class MealCard extends StatelessWidget {
  final Meal meal;
  final VoidCallback onTap;

  const MealCard({super.key, required this.meal, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: NetworkPhoto(url: meal.imageUrl, width: 56, height: 56),
        title: Text(meal.name),
        onTap: onTap,
      ),
    );
  }
}
