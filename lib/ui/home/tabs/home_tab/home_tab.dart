import 'package:fitpulse/core/constants/ui_constants.dart' show UIConstants;
import 'package:fitpulse/core/resources/app_colors.dart';
import 'package:fitpulse/ui/home/tabs/home_tab/widgets/summary_card.dart';
import 'package:flutter/material.dart';

class HomeTab extends StatelessWidget {
  final int completedCount;
  final int totalMinutes;

  const HomeTab({
    super.key,
    required this.completedCount,
    required this.totalMinutes,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.04,
        vertical: height * 0.02,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            UIConstants.greeting,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          SizedBox(height: height * 0.02),
          Row(
            children: [
              Expanded(
                child: SummaryCard(
                  title: UIConstants.thisWeekLabel,
                  value: completedCount.toString(),
                  unit: UIConstants.workoutsLabel,
                  icon: Icons.fitness_center_rounded,
                  color: AppColors.primary,
                  backgroundColor: AppColors.primaryLight,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: SummaryCard(
                  title: UIConstants.minutesLabel,
                  value: totalMinutes.toString(),
                  unit: UIConstants.minLabel,
                  icon: Icons.timer_rounded,
                  color: AppColors.warning,
                  backgroundColor: AppColors.warningLight,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: SummaryCard(
                  title: UIConstants.streakLabel,
                  value: '7',
                  unit: UIConstants.daysLabel,
                  icon: Icons.local_fire_department_rounded,
                  color: AppColors.success,
                  backgroundColor: AppColors.successLight,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
