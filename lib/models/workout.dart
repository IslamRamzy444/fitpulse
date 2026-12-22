import 'package:fitpulse/core/resources/app_colors.dart';
import 'package:flutter/material.dart';

class Workout {
  final String name;
  final String category;
  final int durationMinutes;
  final bool isDone;
  Workout({
    required this.name,
    required this.category,
    required this.durationMinutes,
    this.isDone = false,
  });
  Color get categoryColor {
    switch (category.toLowerCase()) {
      case 'cardio':
        return AppColors.cardioColor;
      case 'strength':
        return AppColors.strengthColor;
      case 'flexibility':
        return AppColors.flexibilityColor;
      default:
        return AppColors.defaultCategoryColor;
    }
  }
  Color get categoryBgColor {
    switch (category.toLowerCase()) {
      case 'cardio':
        return AppColors.cardioBg;
      case 'strength':
        return AppColors.strengthBg;
      case 'flexibility':
        return AppColors.flexibilityBg;
      default:
        return AppColors.defaultCategoryBg;
    }
  }
  IconData get categoryIcon {
    switch (category.toLowerCase()) {
      case 'cardio':
        return Icons.favorite_rounded; 
      case 'strength':
        return Icons.fitness_center_rounded;
      case 'flexibility':
        return Icons.self_improvement_rounded;
      default:
        return Icons.sports_gymnastics_rounded;
    }
  }
  static List<Workout> sampleWorkouts = [
    Workout(name: 'Morning Yoga', category: 'Flexibility', durationMinutes: 30,isDone: true),
    Workout(name: 'Cardio Blast', category: 'Cardio', durationMinutes: 45),
    Workout(name: 'Strength Training', category: 'Strength', durationMinutes: 60),
    Workout(name: 'Evening Stretch', category: 'Flexibility', durationMinutes: 20,isDone: true),
    Workout(name: 'HIIT Session', category: 'Cardio', durationMinutes: 25),
  ];
}