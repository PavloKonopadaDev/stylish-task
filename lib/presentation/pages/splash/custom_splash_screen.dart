import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:stylish_task/data/api/store_api/local_storage_api.dart';
import 'package:stylish_task/domain/use_cases/auth_use_cases.dart';
import 'package:stylish_task/generated/assets/assets.gen.dart';
import 'package:stylish_task/injector.dart';
import 'package:stylish_task/presentation/router/route_path.dart';

class CustomSplashScreen extends ConsumerStatefulWidget {
  const CustomSplashScreen({super.key});

  @override
  ConsumerState<CustomSplashScreen> createState() => _CustomSplashScreenState();
}

class _CustomSplashScreenState extends ConsumerState<CustomSplashScreen> {
  @override
  void initState() {
    super.initState();
    _startSplashSequence();
  }

  void _startSplashSequence() async {
    await Future.delayed(const Duration(seconds: 3));

    if (mounted) {
      await _navigateToNext();
    }
  }

  Future<void> _navigateToNext() async {
    try {
      final localStorage = getIt<LocalStorageApi>();
      final authUseCases = getIt<AuthUseCases>();

      final isOnboardingCompleted = await localStorage.isOnboardingCompleted();

      String nextRoute;

      if (!isOnboardingCompleted) {
        nextRoute = RoutePath.onboarding;
      } else {
        final isLoggedIn = await localStorage.isLoggedIn();
        final currentUser = authUseCases.currentUser;

        if (isLoggedIn && currentUser != null) {
          final userData = await authUseCases.getUserData(currentUser.id);
          if (userData?.additionalText == null ||
              userData!.additionalText!.isEmpty) {
            nextRoute = RoutePath.setupAccount;
          } else {
            nextRoute = RoutePath.home;
          }
        } else {
          nextRoute = RoutePath.auth;
        }
      }

      if (mounted) {
        context.go(nextRoute);
      }
    } catch (e) {
      if (mounted) {
        context.go(RoutePath.onboarding);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SizedBox.expand(
        child: IconAssets.images.splashScreenImage.image(fit: BoxFit.cover),
      ),
    );
  }
}
