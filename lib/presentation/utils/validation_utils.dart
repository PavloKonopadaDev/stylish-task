mixin ValidationUtils {
  static RegExp emailRegExp = RegExp(
    r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{2,3}\.[0-9]{2,3}\.[0-9]{2,3}\.[0-9]{2,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$',
  );

  // Email validation
  static bool isValidEmail(String email) {
    return emailRegExp.hasMatch(email.trim());
  }

  // Password validation (at least 6 characters)
  static bool isValidPassword(String password) {
    return password.length >= 6;
  }

  // Min length validation
  static bool hasMinLength(String value, int minLength) {
    return value.length >= minLength;
  }

  // Max length validation
  static bool hasMaxLength(String value, int maxLength) {
    return value.length <= maxLength;
  }

  // Helper method to get validation error message
  static String? getEmailError(String email) {
    if (email.isEmpty) return 'Email is required';
    if (!isValidEmail(email)) return 'Please enter a valid email';
    return null;
  }

  static String? getPasswordError(String password) {
    if (password.isEmpty) return 'Password is required';
    if (!isValidPassword(password)) {
      return "Password must be at least 6 characters";
    }
    return null;
  }

  static String? getConfirmPasswordError(
    String password,
    String confirmPassword,
  ) {
    if (confirmPassword.isEmpty) return 'Confirm password is required';
    if (password != confirmPassword) return 'Passwords do not match';
    return null;
  }

  static String? getAdditionalTextError(String text) {
    if (text.isEmpty) return 'Please enter some text';
    if (!hasMinLength(text, 3)) return 'Text must be at least 3 characters';
    if (!hasMaxLength(text, 200)) {
      return 'Text must be less than 200 characters';
    }
    return null;
  }
}
