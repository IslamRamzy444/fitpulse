import 'package:fitpulse/models/workout.dart';
import 'package:fitpulse/ui/home/tabs/workout_list/widgets/workout_card.dart';
import 'package:flutter/material.dart';

class WorkoutListScreen extends StatelessWidget {
  const WorkoutListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return ListView.separated(
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.04,
        vertical: height * 0.02,
      ),
      itemBuilder: (context, index) => WorkoutCard(workout: Workout.sampleWorkouts[index]),
      separatorBuilder: (context, index) => SizedBox(height: height * 0.02),
      itemCount: Workout.sampleWorkouts.length,
    );
  }
}