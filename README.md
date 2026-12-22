# FitPulse 🏋️‍♂️

A Flutter fitness tracking app built as part of the **SkillMe App Developer Internship**.

## ✨ Features Implemented So Far

- **Home Screen**
  - Personalized time-based greeting header
  - Row of 3 responsive summary cards (Workouts this week, Minutes, Streak)
  - Built with a reusable `SummaryCard` widget using `MediaQuery` scaling
- **Workout List Screen**
  - Displays hardcoded sample workouts using `ListView.builder`
  - Each item rendered via a separate, reusable `WorkoutCard` widget
  - Category-based icons and color coding (`Cardio`, `Strength`, `Flexibility`)
- **Data Model**
  - `Workout` class with `name`, `category`, `durationMinutes`, and `isDone`
  - Category style helpers (icon, foreground color, soft background color)
- **Theming & Responsive UI**
  - Centralized `AppColors` palette (Material 3 light theme)
  - Centralized `AppTheme` with consistent typography, card radius, and navigation bar styles
  - `MediaQuery`-driven scaling for cards and spacing across phones, tablets, and Chrome
- **Navigation**
  - `BottomNavigationBar` switching between **Home** and **Workouts** tabs
  - Consistent color theme applied across both screens via `ThemeData`

## 📸 Screenshots

> Add your emulator/Chrome screenshots here before submitting.

| Home Screen | Workout List Screen |
| :---: | :---: |
| ![Home Screen](screenshots/home_screen.png) | ![Workout List Screen](screenshots/workout_list_screen.png) |

## 🛠️ Tech Stack

- **Framework:** Flutter (Dart)
- **UI:** Material 3
- **Targets:** Android Emulator / Physical Device / Chrome (Web)

## 🚀 Getting Started

```bash
# Install dependencies
flutter pub get

# Run on Chrome (low RAM option)
flutter run -d chrome

# Or run on a connected device/emulator
flutter run
