import '../config/app_config.dart';

/// Reusable form field validators kept outside UI widgets.
class AppValidators {
  AppValidators._();

  static const int minPasswordLength = 8;

  static final RegExp _emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  static String? fullName(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Enter your full name.';
    }
    if (trimmed.length < 2) {
      return 'Enter at least 2 characters.';
    }
    return null;
  }

  static String? email(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Enter your work email.';
    }
    if (!_emailRegex.hasMatch(trimmed)) {
      return 'Enter a valid email address.';
    }
    return null;
  }

  static String? password(String? value) {
    final text = value ?? '';
    if (text.isEmpty) {
      return 'Enter your password.';
    }
    if (text.length < minPasswordLength) {
      return 'Use at least $minPasswordLength characters.';
    }
    return null;
  }

  static String? confirmPassword(String? value, String originalPassword) {
    final text = value ?? '';
    if (text.isEmpty) {
      return 'Confirm your password.';
    }
    if (text != originalPassword) {
      return 'Passwords do not match.';
    }
    return null;
  }

  static String? jobLevel(int? value) {
    if (value == null) {
      return 'Select your job level.';
    }
    if (value < AppConfig.jobLevelMin || value > AppConfig.jobLevelMax) {
      return 'Job level must be between ${AppConfig.jobLevelMin} and ${AppConfig.jobLevelMax}.';
    }
    return null;
  }

  static String? workHours(int? value) {
    if (value == null) {
      return 'Select your daily work hours.';
    }
    if (value < AppConfig.workHoursMin || value > AppConfig.workHoursMax) {
      return 'Work hours must be between ${AppConfig.workHoursMin} and ${AppConfig.workHoursMax}.';
    }
    return null;
  }
}
