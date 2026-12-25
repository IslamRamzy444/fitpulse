import 'package:fitpulse/core/routes/app_routes.dart';
import 'package:fitpulse/models/workout.dart';
import 'package:fitpulse/ui/home/home_screen.dart';
import 'package:fitpulse/ui/workout_detail/workout_detail_screen.dart';
import 'package:flutter/material.dart';

class RouteGenerator {
  static Route<dynamic> getRoutes(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.home:
        return MaterialPageRoute(builder: (_) => HomeScreen());
      case AppRoutes.workout:
        final workout = settings.arguments as Workout;
        return MaterialPageRoute(builder: (_) => WorkoutDetailScreen(workout: workout));
      default:
        return unDefinedRoute();
    }
  }
  static Route<dynamic> unDefinedRoute() {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        appBar: AppBar(title: const Text('No Route Found')),
        body: const Center(child: Text('No Route Found')),
      ),
    );
  }
}