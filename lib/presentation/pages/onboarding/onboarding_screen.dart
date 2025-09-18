import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:stylish_task/generated/assets/assets.gen.dart';
import 'package:stylish_task/generated/l10n/app_localizations.dart';
import 'package:stylish_task/presentation/logic/onboarding/onboarding_notifier.dart';
import 'package:stylish_task/presentation/router/route_path.dart';
import 'package:stylish_task/presentation/widgets/onboarding/onboarding_navigation_widget.dart';
import 'package:stylish_task/presentation/widgets/onboarding/onboarding_page_widget.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    final notifier = ref.read(onboardingProvider.notifier);
    final currentPage = ref.read(onboardingProvider).currentPage;

    if (currentPage < 2) {
      notifier.nextPage();
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _previousPage() {
    final notifier = ref.read(onboardingProvider.notifier);
    final currentPage = ref.read(onboardingProvider).currentPage;

    if (currentPage > 0) {
      notifier.previousPage();
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _skipToEnd() {
    ref.read(onboardingProvider.notifier).setPage(2);
    _pageController.animateToPage(
      2,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  Future<void> _getStarted() async {
    await ref.read(onboardingProvider.notifier).completeOnboarding();

    if (mounted) {
      context.go(RoutePath.auth);
    }
  }

  @override
  Widget build(BuildContext context) {
    final onboardingState = ref.watch(onboardingProvider);
    final tr = AppLocalizations.of(context)!;

    final pages = [
      OnboardingPageData(
        image: IconAssets.images.onboardingFirstImage,
        title: tr.chooseProducts,
        description: tr.onboardingText,
      ),
      OnboardingPageData(
        image: IconAssets.images.onboardingSecondImage,
        title: tr.makePayments,
        description: tr.onboardingText,
      ),
      OnboardingPageData(
        image: IconAssets.images.onboardingThirdImage,
        title: tr.getYourOrder,
        description: tr.onboardingText,
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
              child: SizedBox(
                height: 48,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Text(
                          '${onboardingState.currentPage + 1}',
                          style: const TextStyle(
                            fontFamily: 'Montserrat',
                            fontWeight: FontWeight.w600,
                            fontSize: 18,
                            height: 1.0,
                            letterSpacing: 0,
                            color: Colors.black,
                          ),
                        ),
                        const Text(
                          '/3',
                          style: TextStyle(
                            fontFamily: 'Montserrat',
                            fontWeight: FontWeight.w600,
                            fontSize: 18,
                            height: 1.0,
                            letterSpacing: 0,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),

                    SizedBox(
                      width: 70,
                      child:
                          onboardingState.currentPage < 2
                              ? TextButton(
                                onPressed: _skipToEnd,
                                style: TextButton.styleFrom(
                                  overlayColor: Colors.transparent,
                                  splashFactory: NoSplash.splashFactory,
                                ),
                                child: const Text(
                                  'Skip',
                                  style: TextStyle(
                                    fontFamily: 'Montserrat',
                                    fontWeight: FontWeight.w600,
                                    fontSize: 18,
                                    height: 1.0,
                                    letterSpacing: 0,
                                    color: Colors.black,
                                  ),
                                ),
                              )
                              : null,
                    ),
                  ],
                ),
              ),
            ),

            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  ref.read(onboardingProvider.notifier).setPage(index);
                },
                itemCount: pages.length,
                itemBuilder: (context, index) {
                  final page = pages[index];
                  return OnboardingPageWidget(
                    image: page.image,
                    title: page.title,
                    description: page.description,
                  );
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(bottom: 18.0),
              child: OnboardingNavigationWidget(
                currentPage: onboardingState.currentPage,
                totalPages: pages.length,
                onNext: _nextPage,
                onPrevious: _previousPage,
                onGetStarted: _getStarted,
                onSkip: _skipToEnd,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class OnboardingPageData {
  final AssetGenImage image;
  final String title;
  final String description;

  const OnboardingPageData({
    required this.image,
    required this.title,
    required this.description,
  });
}
