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
}
