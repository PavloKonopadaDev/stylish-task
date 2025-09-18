import 'package:flutter/material.dart';
import 'package:stylish_task/generated/assets/colors.gen.dart';

class OnboardingNavigationWidget extends StatelessWidget {
  final int currentPage;
  final int totalPages;
  final VoidCallback? onNext;
  final VoidCallback? onPrevious;
  final VoidCallback? onGetStarted;
  final VoidCallback? onSkip;

  const OnboardingNavigationWidget({
    super.key,
    required this.currentPage,
    required this.totalPages,
    this.onNext,
    this.onPrevious,
    this.onGetStarted,
    this.onSkip,
  });

  bool get isLastPage => currentPage == totalPages - 1;
  bool get isFirstPage => currentPage == 0;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: 100,
          child:
              !isFirstPage
                  ? TextButton(
                    onPressed: onPrevious,
                    style: TextButton.styleFrom(
                      overlayColor: Colors.transparent,
                      splashFactory: NoSplash.splashFactory,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                    ),
                    child: const Text(
                      'Prev',
                      style: TextStyle(
                        fontFamily: 'Montserrat',
                        fontWeight: FontWeight.w600,
                        fontSize: 18,
                        height: 1.0,
                        letterSpacing: 0,
                        color: ColorName.lightGrey,
                      ),
                    ),
                  )
                  : null,
        ),

        Expanded(
          child: SizedBox(
            height: 10,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: currentPage == 0 ? 40 : 10,
                      height: currentPage == 0 ? 8 : 10,
                      decoration: BoxDecoration(
                        color:
                            currentPage == 0
                                ? const Color(0xFF17223B)
                                : const Color(0x3317223B),
                        borderRadius: BorderRadius.circular(100),
                      ),
                    ),

                    const SizedBox(width: 10),

                    Container(
                      width: currentPage == 1 ? 40 : 10,
                      height: currentPage == 1 ? 8 : 10,
                      decoration: BoxDecoration(
                        color:
                            currentPage == 1
                                ? const Color(0xFF17223B)
                                : const Color(0x3317223B),
                        borderRadius: BorderRadius.circular(100),
                      ),
                    ),

                    const SizedBox(width: 10),

                    Container(
                      width: currentPage == 2 ? 40 : 10,
                      height: currentPage == 2 ? 8 : 10,
                      decoration: BoxDecoration(
                        color:
                            currentPage == 2
                                ? const Color(0xFF17223B)
                                : const Color(0x3317223B),
                        borderRadius: BorderRadius.circular(100),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),

        SizedBox(
          width: 120,
          child: TextButton(
            onPressed: isLastPage ? onGetStarted : onNext,
            style: TextButton.styleFrom(
              overlayColor: Colors.transparent,
              splashFactory: NoSplash.splashFactory,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            ),
            child: Text(
              isLastPage ? 'Get Started' : 'Next',
              style: TextStyle(
                fontFamily: 'Montserrat',
                fontWeight: FontWeight.w600,
                fontSize: isLastPage ? 16 : 18,
                height: 1.0,
                letterSpacing: 0,
                color: ColorName.primary,
              ),
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
      ],
    );
  }
}
