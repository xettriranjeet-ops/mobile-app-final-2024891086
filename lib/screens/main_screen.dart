import 'package:material_ui/material_ui.dart';

import 'home_screen.dart';
import 'search_screen.dart';

// Holds the bottom navigation bar and the three tabs.
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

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
        children: const [
          HomeScreen(),
          SearchScreen(),
          Center(child: Text('Favorites')),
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
