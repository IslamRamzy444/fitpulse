import 'package:fitpulse/core/constants/ui_constants.dart';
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
  List<Widget> tabs = [
    const HomeTab(),
    const WorkoutListScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        automaticallyImplyLeading:false,
        title:Text(UIConstants.titleName),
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