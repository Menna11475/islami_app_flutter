

import 'package:flutter/material.dart';

import '../../core/resources/assets_manager.dart';
import '../../core/resources/color_manager.dart';
import '../main_layout/main_layout.dart';
import 'onboarding_page.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  final List<OnboardingPage> pages = const [
    OnboardingPage(
      logo: AssetsImage.islamiLogo,
      image: AssetsImage.firstImage,
      text: 'Welcome To Islami App',
    ),
    OnboardingPage(
      logo: AssetsImage.islamiLogo,
      image: AssetsImage.secondImage,
      text: 'Welcome To Islami\n\n\n We Are Very Excited To Have You In Our Community',
    ),
    OnboardingPage(
      logo: AssetsImage.islamiLogo,
      image: AssetsImage.thirdImage,
      text: 'Reading the Quran\n\n\n Read, and your Lord is the Most Generous',
    ),
    OnboardingPage(
      logo: AssetsImage.islamiLogo,
      image:AssetsImage.fourImage,
      text: 'Bearish\n\n\nPraise the name of your Lord, the Most High',
    ),
    OnboardingPage(
      logo: AssetsImage.islamiLogo,
      image:AssetsImage.fiveImage,
      text: 'Holy Quran Radio\n\n\n Listen to the Holy Quran Radio for free',
    ),
  ];

  void _nextPage() {
    if (_currentPage < pages.length - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      // لما يضغط Finish
      print("Finish pressed!");
    }
  }

  void _backPage() {
    if (_currentPage > 0) {
      _controller.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  Widget _buildDots() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        pages.length,
            (index) => AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          height: 10,
          width: _currentPage == index ? 24 : 10,
          decoration: BoxDecoration(
            color: _currentPage == index ? ColorManager.gold : Colors.grey,
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          // الصفحات
          Expanded(
            child: PageView(
              controller: _controller,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              children: pages,
            ),
          ),

          // Dots Indicators
          _buildDots(),
          const SizedBox(height: 20),

          // الأزرار تحت
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Back
                ElevatedButton(
                  onPressed: _currentPage > 0 ? _backPage : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey,
                  ),
                  child: const Text("Back"),
                ),

                // Next / Finish
                ElevatedButton(
                  onPressed: () {
                    if (_currentPage == pages.length - 1) {
                      // لما يضغط Finish
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const MainLayout(),
                        ),
                      );
                    } else {
                      _nextPage(); // لو لسه مش آخر صفحة يروح للصفحة اللي بعدها
                    }
                  },
                  child: Text(
                    _currentPage == pages.length - 1 ? "Finish" : "Next",
                  ),
                ),

              ],
            ),
          ),
        ],
      ),
    );
  }
}