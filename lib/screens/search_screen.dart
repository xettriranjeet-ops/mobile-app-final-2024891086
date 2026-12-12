import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import '../services/meal_api.dart';
import '../widgets/error_view.dart';
import '../widgets/meal_card.dart';
import 'meal_detail_screen.dart';

// Search tab: find meals by name.
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController(); // reads the text field
  List<Meal> _results = [];
  String _query = ''; // the last name that was searched for
  bool _isLoading = false;
  bool _hasError = false;

  @override
  void dispose() {
    _controller.dispose(); // free the controller with the screen
    super.dispose();
  }

  Future<void> _search(String text) async {
    final query = text.trim();
    if (query.isEmpty) return;
    FocusScope.of(context).unfocus(); // hide the keyboard
    setState(() {
      _query = query;
      _isLoading = true;
      _hasError = false;
    });
    try {
      final results = await MealApi().searchMeals(query);
      // Ignore the answer if the user has started a newer search.
      if (!mounted || query != _query) return;
      setState(() {
        _results = results;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted || query != _query) return;
      setState(() {
        _hasError = true;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: _controller,
              textInputAction: TextInputAction.search,
              onSubmitted: _search, // the keyboard's search key
              decoration: InputDecoration(
                hintText: 'Meal name, e.g. chicken',
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: () => _search(_controller.text),
                ),
              ),
            ),
          ),
          Expanded(child: _buildResults()), // takes the remaining height
        ],
      ),
    );
  }

  Widget _buildResults() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_hasError) {
      return ErrorView(onRetry: () => _search(_query));
    }
    if (_query.isEmpty) {
      return const Center(child: Text('Type a meal name to search.'));
    }
    if (_results.isEmpty) {
      return Center(child: Text('No meals found for "$_query".'));
    }
    return ListView.builder(
      itemCount: _results.length,
      itemBuilder: (context, index) {
        final meal = _results[index];
        return MealCard(
          meal: meal,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => MealDetailScreen(meal: meal),
              ),
            );
          },
        );
      },
    );
  }
}
