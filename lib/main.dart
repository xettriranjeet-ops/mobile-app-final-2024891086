import 'package:material_ui/material_ui.dart';

import 'app_info.dart';
import 'screens/main_screen.dart';
import 'theme.dart';

void main() {
  runApp(const RecipeApp());
}

// The root widget: sets the title, the theme and the first screen.
class RecipeApp extends StatelessWidget {
  const RecipeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: appName,
      debugShowCheckedModeBanner: false,
      theme: buildTheme(Brightness.light),
      home: const MainScreen(),
    );
  }
}
