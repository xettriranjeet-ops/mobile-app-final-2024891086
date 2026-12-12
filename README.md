# Recipe Explorer: "Ranjit Khatiwada"

Final project for Mobile App Design (Flutter), semester 2026-2.

- **Name:** Ranjit Khatiwada
- **Student ID:** 2024891086
- **App name:** Ranjit Khatiwada
- **Flutter version:** Flutter 3.50.3 • channel stable • https://github.com/flutter/flutter.git

The app browses recipes from [TheMealDB](https://www.themealdb.com) by category,
searches meals by name, shows full recipes and saves favorites on the device.

## How to run

1. Start an Android emulator with internet access.
2. In a terminal:

```sh
git clone https://github.com/xettriranjeet-ops/mobile-app-final--2024891086-.git
cd mobile-app-final--2024891086-
flutter pub get
flutter run
```

## Project structure

```
lib/
  main.dart            app entry, light/dark theme switching
  app_info.dart        app name, student name and ID
  theme.dart           black and white ThemeData
  models/              Category, Meal (fromJson)
  services/            MealApi (all web requests), FavoritesStorage
  screens/             main (tabs), home, meal list, detail, search, favorites, about
  widgets/             meal card, network photo, error view with Retry
```

## Optional extensions implemented

- Dark mode switch (icon in the Home app bar)

## Screenshots

| Home | Meal list | Meal detail | Search |
|---|---|---|---|
| <img src="screenshots/home.png" width="180"> | <img src="screenshots/meal_list.png" width="180"> | <img src="screenshots/detail.png" width="180"> | <img src="screenshots/search.png" width="180"> |

| Favorites | About | Dark mode |
|---|---|---|
| <img src="screenshots/favorites.png" width="180"> | <img src="screenshots/about.png" width="180"> | <img src="screenshots/dark.png" width="180"> |
