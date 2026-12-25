# FitPulse 🏋️‍♂️

A Flutter fitness tracking app built as part of the **SkillMe App Developer Internship**.

## ✨ Features Implemented So Far

- **Home Screen**
  - Personalized time-based greeting header
  - Row of 3 responsive summary cards (Workouts this week, Minutes, Streak)
  - Summary cards now update dynamically in real time when workouts are completed or deleted
  - Built with a reusable `SummaryCard` widget using `MediaQuery` scaling
- **Workout List Screen**
  - Interactive workout list built with `ListView.separated`
  - Each item rendered via a separate, reusable `WorkoutCard` widget
  - Category-based icons and color coding (`Cardio`, `Strength`, `Flexibility`)
  - Tap the check icon to toggle completion (`isDone`) and update Home stats instantly
  - Swipe-to-delete via `Dismissible` with a confirmation `SnackBar`
  - `FloatingActionButton` to open the **Add Workout** form
- **Workout Details Screen**
  - Receives a `Workout` via route arguments and displays category, duration, and completion status using a reusable `DetailRow` component
- **Add Workout Screen**
  - Form with name, category dropdown, and duration fields
  - Inline validation via `Validators` (empty name, positive duration, category required)
  - Returns the new `Workout` via `Navigator.pop` and appends it to the list
- **Data Model & Validation**
  - `Workout` class with `name`, `category`, `durationMinutes`, and `isDone`
  - Category style helpers (icon, foreground color, soft background color)
  - Reusable `Validators` class for form error handling
- **Theming, Constants & Responsive UI**
  - Centralized `AppColors` palette (Material 3 light theme)
  - Centralized `AppTheme` with consistent typography, cards, inputs, snackbars, and FAB styles
  - Centralized `UIConstants` for all user-facing strings
  - `MediaQuery`-driven scaling for cards and spacing across phones, tablets, and Chrome
- **Navigation**
  - `BottomNavigationBar` switching between **Home** and **Workouts** tabs
  - Named routes via `AppRoutes` / `RouteGenerator`

## 📸 Screenshots

| Home Screen | Workout List Screen |
| :---: | :---: |
| ![Home Screen](screenshots/screenshot3.png) | ![Workout List Screen](screenshots/screenshot4.png) |

| Workout Details | Add Workout |
| :---: | :---: |
| ![Workout Details](screenshots/screenshot6.png) | ![Add Workout](screenshots/screenshot7.png) |

| Swipe to Delete | Updated Home Summary |
| :---: | :---: |
| ![Swipe to Delete](screenshots/screenshot9.png) | ![Updated Home Summary](screenshots/screenshot10.png) |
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
```
## Internship

This project was built during the remote [Flutter internship](https://www.skill-me-intern.in/internships/flutter-app-development?utm_source=github&utm_medium=readme&utm_campaign=project_readme) at [SkillMe](https://www.skill-me-intern.in/?utm_source=github&utm_medium=readme). Each weekly milestone was reviewed and approved by the SkillMe team.

[![SkillMe Flutter internship](https://img.shields.io/static/v1?label=SkillMe&message=Flutter%20internship&color=4f46e5)](https://www.skill-me-intern.in/portfolio.html?student_id=3099)

Verified Proof of Work: https://www.skill-me-intern.in/portfolio.html?student_id=3099
