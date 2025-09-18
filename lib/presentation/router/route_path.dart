mixin RoutePath {
  static String getPageName({required String fullPath}) {
    final firstIndex = fullPath.lastIndexOf('/');
    return fullPath.substring(firstIndex + 1);
  }

  // Initial Routes
  static const splash = '/splash';

  // Authentication Routes
  static const onboarding = '/onboarding';
  static const auth = '/sign_in';
  static const signUp = '/sign_up';
  static const setupAccount = '/setup_account';

  // Home/Main Routes
  static const home = '/home';
}
