import 'package:material_ui/material_ui.dart';

import 'app_info.dart';
import 'screens/main_screen.dart';
import 'theme.dart';

void main() {
  runApp(const RecipeApp());
}

// The root widget. It is stateful because it remembers light or dark mode,
// and only the widget that builds MaterialApp can change the whole theme.
class RecipeApp extends StatefulWidget {
  const RecipeApp({super.key});

  @override
  State<RecipeApp> createState() => _RecipeAppState();
}

class _RecipeAppState extends State<RecipeApp> {
  bool _isDark = false;

  void _toggleTheme() {
    setState(() {
      _isDark = !_isDark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: appName,
      debugShowCheckedModeBanner: false,
      theme: buildTheme(Brightness.light),
      darkTheme: buildTheme(Brightness.dark),
      themeMode: _isDark ? ThemeMode.dark : ThemeMode.light,
      // The value and the function are passed down to the Home screen.
      home: MainScreen(isDark: _isDark, onToggleTheme: _toggleTheme),
    );
  }
}
