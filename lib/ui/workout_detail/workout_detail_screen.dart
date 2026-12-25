import 'package:fitpulse/core/constants/ui_constants.dart';
import 'package:fitpulse/core/resources/app_colors.dart';
import 'package:fitpulse/models/workout.dart';
import 'package:fitpulse/ui/workout_detail/widgets/detail_row.dart';
import 'package:flutter/material.dart';

class WorkoutDetailScreen extends StatelessWidget {
  final Workout workout;

  const WorkoutDetailScreen({super.key, required this.workout});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(UIConstants.workoutDetailsTitle)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 96,
                height: 96,
                decoration: BoxDecoration(
                  color: workout.categoryBgColor,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Icon(
                  workout.categoryIcon,
                  size: 48,
                  color: workout.categoryColor,
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              workout.name,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 16),
            DetailRow(
              label: UIConstants.categoryDetailLabel,
              value: workout.category,
              icon: workout.categoryIcon,
              iconColor: workout.categoryColor,
            ),
            const SizedBox(height: 12),
            DetailRow(
              label: UIConstants.durationDetailLabel,
              value: '${workout.durationMinutes} ${UIConstants.minLabel}',
              icon: Icons.access_time_rounded,
            ),
            const SizedBox(height: 12),
            DetailRow(
              label: UIConstants.statusDetailLabel,
              value: workout.isDone
                  ? UIConstants.statusDone
                  : UIConstants.statusPending,
              icon: workout.isDone
                  ? Icons.check_circle_rounded
                  : Icons.radio_button_unchecked_rounded,
              iconColor: workout.isDone
                  ? AppColors.success
                  : AppColors.textLight,
            ),
          ],
        ),
      ),
    );
  }
}
