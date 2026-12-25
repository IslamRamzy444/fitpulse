import 'package:fitpulse/core/constants/ui_constants.dart';
import 'package:fitpulse/core/resources/app_colors.dart';
import 'package:fitpulse/models/workout.dart';
import 'package:flutter/material.dart';

class WorkoutCard extends StatelessWidget {
  final Workout workout;
  final VoidCallback? onTap;
  final VoidCallback? onToggle;

  const WorkoutCard({
    super.key,
    required this.workout,
    this.onTap,
    this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;
    final double screenWidth = screenSize.width;
    final bool isCompact = screenWidth < 360;
    final bool isTablet = screenWidth >= 600;
    final double scale = (screenWidth / 390).clamp(0.9, 1.25);

    final double cardPadding = 14.0 * scale;
    final double iconBoxSize = (isTablet ? 56.0 : 48.0) * scale;
    final double iconSize = 24.0 * scale;
    final double gap = 14.0 * scale;
    final double checkIconSize = 26.0 * scale;
    final double titleFontSize = (isTablet ? 18.0 : 16.0) * scale;
    final double durationFontSize = (isCompact ? 11.5 : 12.0) * scale;

    final TextTheme textTheme = Theme.of(context).textTheme;

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(cardPadding),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: iconBoxSize,
                height: iconBoxSize,
                decoration: BoxDecoration(
                  color: workout.categoryBgColor,
                  borderRadius: BorderRadius.circular(12 * scale),
                ),
                child: Icon(
                  workout.categoryIcon,
                  color: workout.categoryColor,
                  size: iconSize,
                ),
              ),
              SizedBox(width: gap),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      workout.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: (textTheme.titleMedium ?? const TextStyle())
                          .copyWith(
                            fontSize: titleFontSize,
                            decoration: workout.isDone
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                            color: workout.isDone
                                ? AppColors.textLight
                                : AppColors.textPrimary,
                          ),
                    ),
                    SizedBox(height: 4 * scale),
                    Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 8 * scale,
                      runSpacing: 4,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 8 * scale,
                            vertical: 2 * scale,
                          ),
                          decoration: BoxDecoration(
                            color: workout.categoryBgColor,
                            borderRadius: BorderRadius.circular(6 * scale),
                          ),
                          child: Text(
                            workout.category,
                            style: TextStyle(
                              fontSize: 11 * scale,
                              fontWeight: FontWeight.w600,
                              color: workout.categoryColor,
                            ),
                          ),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.access_time_rounded,
                              size: 14 * scale,
                              color: AppColors.textSecondary,
                            ),
                            SizedBox(width: 4 * scale),
                            Text(
                              '${workout.durationMinutes} ${UIConstants.minLabel}',
                              style: (textTheme.bodySmall ?? const TextStyle())
                                  .copyWith(fontSize: durationFontSize),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(width: 8 * scale),
              GestureDetector(
                onTap: onToggle,
                child: Icon(
                  workout.isDone
                      ? Icons.check_circle_rounded
                      : Icons.radio_button_unchecked_rounded,
                  color: workout.isDone ? AppColors.success : AppColors.border,
                  size: checkIconSize,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
