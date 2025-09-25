import 'package:flutter/material.dart';

import '../../core/resources/color_manager.dart';

class OnboardingPage extends StatelessWidget {
  final String logo;
  final String image;
  final String text;


  const OnboardingPage({
    super.key,
    required this.logo,
    required this.image,
    required this.text,

  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 40),
        // Logo فوق
        Image.asset(logo, height: 150),

        const Spacer(),
        // Image في النص
        Image.asset(image, height: 300),

        const SizedBox(height: 30),
        // Text تحت الصورة
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 18,
              color: ColorManager.gold,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        const Spacer(),
      ],
    );
  }
}
