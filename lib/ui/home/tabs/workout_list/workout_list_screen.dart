import 'package:fitpulse/core/constants/ui_constants.dart';
import 'package:fitpulse/core/resources/app_colors.dart';
import 'package:fitpulse/core/routes/app_routes.dart';
import 'package:fitpulse/models/workout.dart';
import 'package:fitpulse/ui/add_workout/add_workout_screen.dart';
import 'package:fitpulse/ui/home/tabs/workout_list/widgets/workout_card.dart';
import 'package:flutter/material.dart';

class WorkoutListScreen extends StatefulWidget {
  final List<Workout> workouts;
  final ValueChanged<int> onToggle;
  final ValueChanged<Workout> onAdd;
  final ValueChanged<int> onDelete;

  const WorkoutListScreen({
    super.key,
    required this.workouts,
    required this.onToggle,
    required this.onAdd,
    required this.onDelete,
  });

  @override
  State<WorkoutListScreen> createState() => _WorkoutListScreenState();
}

class _WorkoutListScreenState extends State<WorkoutListScreen> {
  Future<void> _openAddWorkout() async {
    final result = await Navigator.push<Workout>(
      context,
      MaterialPageRoute(builder: (_) => const AddWorkoutScreen()),
    );
    if (result != null) {
      widget.onAdd(result);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(UIConstants.workoutAddedMsg)),
      );
    }
  }

  void _handleDelete(int index) {
    final removedName = widget.workouts[index].name;
    widget.onDelete(index);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${UIConstants.workoutDeletedMsg}: $removedName'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Stack(
      children: [
        widget.workouts.isEmpty
            ? const Center(child: Text(UIConstants.emptyNameError))
            : ListView.separated(
                padding: EdgeInsets.symmetric(
                  horizontal: width * 0.04,
                  vertical: height * 0.02,
                ).copyWith(bottom: 90),
                itemCount: widget.workouts.length,
                separatorBuilder: (_, _) => SizedBox(height: height * 0.015),
                itemBuilder: (context, index) {
                  final workout = widget.workouts[index];
                  return Dismissible(
                    key: ValueKey('${workout.name}_$index'),
                    direction: DismissDirection.endToStart,
                    background: Container(
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      decoration: BoxDecoration(
                        color: AppColors.errorLight,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(
                        Icons.delete_rounded,
                        color: AppColors.error,
                      ),
                    ),
                    onDismissed: (_) => _handleDelete(index),
                    child: WorkoutCard(
                      workout: workout,
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          AppRoutes.workout,
                          arguments: workout,
                        );
                      },
                      onToggle: () => widget.onToggle(index),
                    ),
                  );
                },
              ),
        Positioned(
          right: width * 0.04,
          bottom: height * 0.02,
          child: FloatingActionButton(
            onPressed: _openAddWorkout,
            child: const Icon(Icons.add),
          ),
        ),
      ],
    );
  }
}