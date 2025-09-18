import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:stylish_task/presentation/pages/home/home_screen.dart';
import 'package:stylish_task/presentation/pages/onboarding/onboarding_screen.dart';
import 'package:stylish_task/presentation/pages/set_up/set_up_screen.dart';
import 'package:stylish_task/presentation/pages/sign_in/sign_in_screen.dart';
import 'package:stylish_task/presentation/pages/sign_up/sign_up_screen.dart';
import 'package:stylish_task/presentation/pages/splash/custom_splash_screen.dart';

import 'route_path.dart';
import 'page_transitions.dart';
import 'transition_config.dart';

mixin AppRouter {
  static final navigatorKey = GlobalKey<NavigatorState>(
    debugLabel: 'navigatorKey',
  );

  static const String initialLocation = RoutePath.splash;

  static final GoRouter router = GoRouter(
    debugLogDiagnostics: true,
    initialLocation: initialLocation,
    navigatorKey: navigatorKey,
    routes: [
      GoRoute(
        name: 'splash',
        path: RoutePath.splash,
        pageBuilder:
            (context, state) => PageTransitions.noTransitionPage(
              child: const CustomSplashScreen(),
              name: 'splash',
            ),
      ),

      GoRoute(
        name: 'onboarding',
        path: RoutePath.onboarding,
        pageBuilder:
            (context, state) => PageTransitions.slideRightPage(
              child: const OnboardingScreen(),
              name: 'onboarding',
              duration: TransitionConfig.authTransitionDuration,
            ),
      ),

      GoRoute(
        name: 'auth',
        path: RoutePath.auth,
        pageBuilder:
            (context, state) => PageTransitions.noTransitionPage(
              child: const SignInScreen(),
              name: 'auth',
            ),
      ),

      GoRoute(
        name: 'signUp',

        path: RoutePath.signUp,
        pageBuilder:
            (context, state) => PageTransitions.slideUpPage(
              child: const SignUpScreen(),
              name: 'signUp',
              duration: TransitionConfig.modalTransitionDuration,
            ),
      ),

      GoRoute(
        name: 'setupAccount',
        path: RoutePath.setupAccount,
        pageBuilder:
            (context, state) => PageTransitions.slideRightPage(
              child: const SetUpScreen(),
              name: 'setupAccount',
              duration: TransitionConfig.modalTransitionDuration,
            ),
      ),

      GoRoute(
        name: 'home',
        path: RoutePath.home,
        pageBuilder:
            (context, state) => PageTransitions.slideRightPage(
              child: const HomeScreen(),
              name: 'home',
              duration: TransitionConfig.mainTransitionDuration,
            ),
      ),
    ],

    // Error handling
    errorPageBuilder:
        (context, state) => PageTransitions.noTransitionPage(
          child: ErrorPage(error: state.error.toString()),
          name: 'error',
        ),

    redirect: (context, state) {
      return null; // No redirect for now
    },
  );
}

// Simple Error Page
class ErrorPage extends StatelessWidget {
  final String error;
  const ErrorPage({super.key, required this.error});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Error')),
    body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error, size: 64, color: Colors.red),
          const SizedBox(height: 16),
          const Text('Something went wrong!'),
          const SizedBox(height: 8),
          Text(error),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Go Back'),
          ),
        ],
      ),
    ),
  );
}
