import 'package:fitpulse/core/constants/ui_constants.dart';

abstract class Validators {
  static String? validateWorkoutName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return UIConstants.emptyNameError;
    }
    return null;
  }

  static String? validateDuration(String? value) {
    if (value == null || value.trim().isEmpty) {
      return UIConstants.invalidDurationError;
    }
    final int? parsed = int.tryParse(value.trim());
    if (parsed == null || parsed <= 0) {
      return UIConstants.invalidDurationError;
    }
    return null;
  }

  static String? validateCategory(String? value) {
    if (value == null || value.trim().isEmpty) {
      return UIConstants.emptyCategoryError;
    }
    return null;
  }
}