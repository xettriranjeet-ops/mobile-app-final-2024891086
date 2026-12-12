import 'package:material_ui/material_ui.dart';

import 'favorites_screen.dart';
import 'home_screen.dart';
import 'search_screen.dart';

// Holds the bottom navigation bar and the three tabs.
class MainScreen extends StatefulWidget {
  final bool isDark;
  final VoidCallback onToggleTheme;

  const MainScreen({
    super.key,
    required this.isDark,
    required this.onToggleTheme,
  });

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _tab = 0; // 0 = Home, 1 = Search, 2 = Favorites

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // IndexedStack shows one child but keeps the others alive,
      // so a tab does not reload when you come back to it.
      body: IndexedStack(
        index: _tab,
        children: [
          HomeScreen(
            isDark: widget.isDark,
            onToggleTheme: widget.onToggleTheme,
          ),
          const SearchScreen(),
          // Built only while selected, so it reloads the saved meals
          // every time the Favorites tab is opened.
          _tab == 2 ? const FavoritesScreen() : const SizedBox(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _tab,
        onTap: (index) => setState(() => _tab = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
        ],
      ),
    );
  }
}
