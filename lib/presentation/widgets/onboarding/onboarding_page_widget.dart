import 'package:flutter/material.dart';
import 'package:stylish_task/generated/assets/assets.gen.dart';
import 'package:stylish_task/generated/assets/colors.gen.dart';

class OnboardingPageWidget extends StatelessWidget {
  final AssetGenImage image;
  final String title;
  final String description;

  const OnboardingPageWidget({
    super.key,
    required this.image,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Spacer(flex: 2),

          Container(
            height: 300,
            width: double.infinity,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: image.image(fit: BoxFit.contain),
            ),
          ),

          const SizedBox(height: 40),

          Text(
            title,
            style: const TextStyle(
              fontFamily: 'Montserrat',
              fontWeight: FontWeight.w800,
              fontSize: 24,
              height: 1.0,
              letterSpacing: 0,
              color: Colors.black,
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 16),

          Text(
            description,
            style: const TextStyle(
              fontFamily: 'Montserrat',
              fontWeight: FontWeight.w600,
              fontSize: 14,
              height: 24 / 14,
              letterSpacing: 0.02 * 14,
              color: ColorName.secondaryGrey,
            ),
            textAlign: TextAlign.center,
          ),

          const Spacer(flex: 3),
        ],
      ),
    );
  }
}
