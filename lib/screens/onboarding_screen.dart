import 'package:flutter/material.dart';
import '../models/onboarding_data.dart';
import '../utils/app_colors.dart';
import '../utils/app_styles.dart';
import '../widgets/custom_curve_painter.dart';
import 'home_screen.dart';
import '../widgets/animated_transition.dart';
import '../widgets/animated_entry.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({Key? key}) : super(key: key);

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isLastPage = _currentIndex == onboardingData.length - 1;

    return Scaffold(
      backgroundColor: AppColors.backgroundNavy,
      body: Stack(
        children: [
          // 1. Page Content
          PageView.builder(
            controller: _controller,
            onPageChanged: (index) => setState(() => _currentIndex = index),
            itemCount: onboardingData.length,
            itemBuilder: (context, index) {
              final content = onboardingData[index];
              return Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 24.0, vertical: 60),
                child: Column(
                  children: [
                    AnimatedEntry(
                      delay: const Duration(milliseconds: 60),
                      offset: const Offset(0, 18),
                      child: Text(content.title, style: AppStyles.header),
                    ),
                    const SizedBox(height: 8),
                    AnimatedEntry(
                      delay: const Duration(milliseconds: 140),
                      offset: const Offset(0, 14),
                      child: Text(content.subTitle, style: AppStyles.subHeader),
                    ),
                    const SizedBox(height: 40),
                    AnimatedEntry(
                      delay: const Duration(milliseconds: 220),
                      offset: const Offset(0, 12),
                      child: Text(
                        content.description,
                        textAlign: TextAlign.center,
                        style: AppStyles.body,
                      ),
                    ),
                    const Spacer(),
                    AnimatedEntry(
                      delay: const Duration(milliseconds: 320),
                      offset: const Offset(0, 18),
                      child: SizedBox(
                        height: 250,
                        child: Image.asset(
                          content.imagePath,
                          fit: BoxFit.contain,
                          errorBuilder: (c, o, s) => const Icon(
                              Icons.image_not_supported,
                              size: 100,
                              color: Colors.white24),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    AnimatedEntry(
                      delay: const Duration(milliseconds: 420),
                      offset: const Offset(0, 10),
                      child: Text(
                        content.characterName,
                        style: AppStyles.subHeader
                            .copyWith(fontSize: 18, color: Colors.white70),
                      ),
                    ),
                    const Spacer(flex: 2),
                  ],
                ),
              );
            },
          ),

          // 2. Bottom Navigation Area
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              height: isLastPage ? 120 : 100,
              child: Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  // Hill Curve
                  if (!isLastPage)
                    CustomPaint(
                      size: Size(size.width, 100),
                      painter: CustomCurvePainter(),
                    ),

                  // Buttons
                  Positioned(
                    bottom: isLastPage ? 40 : 35,
                    child: isLastPage
                        ? _buildGetStartedButton()
                        : _buildArrowButton(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildArrowButton() {
    return GestureDetector(
      onTap: () {
        _controller.nextPage(
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeInOut);
      },
      child: AnimatedEntry(
        delay: const Duration(milliseconds: 480),
        offset: const Offset(0, 20),
        child: Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: _currentIndex == 1 || _currentIndex == 2
                ? AppColors.accentBrown
                : AppColors.brightGreen,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 2),
            boxShadow: const [
              BoxShadow(
                  color: Colors.black26, blurRadius: 10, offset: Offset(0, 5))
            ],
          ),
          child: Icon(
            Icons.arrow_forward,
            color: _currentIndex == 1 || _currentIndex == 2
                ? Colors.white
                : Colors.black,
          ),
        ),
      ),
    );
  }

  Widget _buildGetStartedButton() {
    return AnimatedEntry(
      delay: const Duration(milliseconds: 520),
      offset: const Offset(0, 22),
      child: ElevatedButton(
        onPressed: () {
          Navigator.pushReplacement(
              context, RecordedPageRoute(page: const HomeScreen()));
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        ),
        child: const Text("Lets Get Started",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
      ),
    );
  }
}
