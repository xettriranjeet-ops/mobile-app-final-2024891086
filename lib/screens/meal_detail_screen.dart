import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import '../services/favorites_storage.dart';
import '../services/meal_api.dart';
import '../widgets/error_view.dart';
import '../widgets/network_photo.dart';

// The full recipe of one meal.
class MealDetailScreen extends StatefulWidget {
  final Meal meal; // the tapped meal (it may only have id, name and image)

  const MealDetailScreen({super.key, required this.meal});

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  Meal? _details; // null until the full recipe has arrived
  bool _hasError = false;
  bool _isFavorite = false; // decides which heart icon to show

  @override
  void initState() {
    super.initState();
    _loadDetails();
    _loadFavorite();
  }

  Future<void> _loadFavorite() async {
    final isFavorite = await FavoritesStorage().isFavorite(widget.meal.id);
    if (!mounted) return;
    setState(() {
      _isFavorite = isFavorite;
    });
  }

  Future<void> _toggleFavorite() async {
    final isFavorite = await FavoritesStorage().toggle(widget.meal);
    if (!mounted) return;
    setState(() {
      _isFavorite = isFavorite;
    });
  }

  Future<void> _loadDetails() async {
    setState(() {
      _hasError = false;
    });
    try {
      final details = await MealApi().fetchMeal(widget.meal.id);
      if (!mounted) return;
      setState(() {
        _details = details;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _hasError = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.meal.name),
        actions: [
          IconButton(
            tooltip: 'Favorite',
            icon: Icon(_isFavorite ? Icons.favorite : Icons.favorite_border),
            onPressed: _toggleFavorite,
          ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_hasError) {
      return ErrorView(onRetry: _loadDetails);
    }
    final meal = _details;
    if (meal == null) {
      return const Center(child: CircularProgressIndicator());
    }
    final textTheme = Theme.of(context).textTheme;
    // SafeArea keeps the text clear of the system navigation buttons.
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          NetworkPhoto(url: meal.imageUrl, height: 250),
          const SizedBox(height: 16),
          Text(meal.name, style: textTheme.headlineSmall),
          const SizedBox(height: 4),
          Text('Category: ${meal.category}'),
          Text('Area: ${meal.area}'),
          const SizedBox(height: 16),
          Text('Ingredients', style: textTheme.titleLarge),
          const SizedBox(height: 8),
          // "..." spreads the list of widgets into "children".
          ...meal.ingredients.map((ingredient) => Text('• $ingredient')),
          const SizedBox(height: 16),
          Text('Instructions', style: textTheme.titleLarge),
          const SizedBox(height: 8),
          Text(meal.instructions),
        ],
      ),
    );
  }
}
