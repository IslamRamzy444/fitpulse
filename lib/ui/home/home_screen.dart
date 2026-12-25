import 'package:fitpulse/core/constants/ui_constants.dart';
import 'package:fitpulse/models/workout.dart';
import 'package:fitpulse/ui/home/tabs/home_tab/home_tab.dart';
import 'package:fitpulse/ui/home/tabs/workout_list/workout_list_screen.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int activeIndex = 0;
  late List<Workout> workouts;

  @override
  void initState() {
    super.initState();
    workouts = List<Workout>.from(Workout.sampleWorkouts);
  }

  void _toggleWorkout(int index) {
    setState(() {
      final current = workouts[index];
      workouts[index] = Workout(
        name: current.name,
        category: current.category,
        durationMinutes: current.durationMinutes,
        isDone: !current.isDone,
      );
    });
  }

  void _addWorkout(Workout workout) {
    setState(() {
      workouts.add(workout);
    });
  }

  void _deleteWorkout(int index) {
    setState(() {
      workouts.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    final completedCount = workouts.where((w) => w.isDone).length;
    final totalMinutes = workouts
        .where((w) => w.isDone)
        .fold<int>(0, (sum, w) => sum + w.durationMinutes);

    final tabs = [
      HomeTab(
        completedCount: completedCount,
        totalMinutes: totalMinutes,
      ),
      WorkoutListScreen(
        workouts: workouts,
        onToggle: _toggleWorkout,
        onAdd: _addWorkout,
        onDelete: _deleteWorkout,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text(UIConstants.titleName),
      ),
      body: tabs[activeIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: activeIndex,
        onTap: (index) {
          setState(() {
            activeIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: UIConstants.homeLabel,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.fitness_center),
            label: UIConstants.workoutsLabel,
          ),
        ],
      ),
    );
  }
}