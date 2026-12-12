import 'package:material_ui/material_ui.dart';

// The app's colors are black and white.
// Light mode has a white background, dark mode has a black background.
ThemeData buildTheme(Brightness brightness) {
  final bool isDark = brightness == Brightness.dark;
  final Color background = isDark ? Colors.black : Colors.white;
  final Color foreground = isDark ? Colors.white : Colors.black;

  return ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.black,
      brightness: brightness,
      // "monochrome" makes every generated color a shade of grey.
      dynamicSchemeVariant: DynamicSchemeVariant.monochrome,
    ).copyWith(surface: background, primary: foreground, onPrimary: background),
    scaffoldBackgroundColor: background,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.black,
      foregroundColor: Colors.white,
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: background,
      selectedItemColor: foreground,
      unselectedItemColor: Colors.grey,
    ),
  );
}
