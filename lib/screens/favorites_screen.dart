import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import '../services/favorites_storage.dart';
import '../widgets/meal_card.dart';
import 'meal_detail_screen.dart';

// Favorites tab: the meals saved on this device.
class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  List<Meal> _favorites = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    final favorites = await FavoritesStorage().load();
    if (!mounted) return;
    setState(() {
      _favorites = favorites;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_favorites.isEmpty) {
      return const Center(
        child: Text('No favorites yet. Tap the heart on a recipe.'),
      );
    }
    return ListView.builder(
      itemCount: _favorites.length,
      itemBuilder: (context, index) {
        final meal = _favorites[index];
        return MealCard(
          meal: meal,
          onTap: () async {
            // Wait until the detail screen is closed, then reload,
            // because the heart may have been switched off there.
            await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => MealDetailScreen(meal: meal),
              ),
            );
            _loadFavorites();
          },
        );
      },
    );
  }
}
