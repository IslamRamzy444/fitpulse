abstract class UIConstants {
  static const String titleName = 'FitPulse';
  static const String greeting = 'Welcome to FitPulse';
  static const String minLabel = 'min';
  static const String homeLabel = 'Home';
  static const String workoutsLabel = 'Workouts';
  static const String thisWeekLabel = 'This Week';
  static const String streakLabel = 'Streak';
  static const String minutesLabel = 'Minutes';
  static const String daysLabel = 'days';

  // Task 2 Strings
  static const String workoutDetailsTitle = 'Workout Details';
  static const String addWorkoutTitle = 'Add Workout';
  static const String nameLabel = 'Workout Name';
  static const String nameHint = 'e.g. Morning Run';
  static const String categoryLabel = 'Category';
  static const String durationLabel = 'Duration (minutes)';
  static const String durationHint = 'e.g. 30';
  static const String saveButton = 'Save Workout';
  static const String cancelButton = 'Cancel';
  static const String emptyNameError = 'Please enter a workout name';
  static const String invalidDurationError = 'Duration must be a positive number';
  static const String emptyCategoryError = 'Please select a category';
  static const String workoutCompletedMsg = 'Workout marked as completed';
  static const String workoutUncompletedMsg = 'Workout marked as pending';
  static const String workoutAddedMsg = 'Workout added successfully';
  static const String workoutDeletedMsg = 'Workout deleted';
  static const String statusDone = 'Completed';
  static const String statusPending = 'Pending';
  static const String durationDetailLabel = 'Duration';
  static const String categoryDetailLabel = 'Category';
  static const String statusDetailLabel = 'Status';

  static const List<String> categories = [
    'Cardio',
    'Strength',
    'Flexibility',
  ];
}