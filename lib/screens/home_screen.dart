import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../utils/app_colors.dart';
import '../utils/app_styles.dart';
import '../widgets/wave_animation.dart';
import '../widgets/animated_entry.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late AnimationController _boatController;
  late AnimationController _popController;

  @override
  void initState() {
    super.initState();

    // 1. Boat Bobbing (Continuous)
    _boatController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);

    // 2. Bubble Pop (Runs once on entry)
    _popController = AnimationController(
      vsync: this,
      duration:
          const Duration(milliseconds: 1200), // Slightly slower elastic pop
      lowerBound: 0.0,
      upperBound: 1.0,
    );

    // Start the pop animation immediately
    _popController.forward();
  }

  @override
  void dispose() {
    _boatController.dispose();
    _popController.dispose();
    super.dispose();
  }

  final List<String> languages = [
    "हिन्दी",
    "English",
    "मराठी",
    "தமிழ்",
    "اردو",
    "తెలుగు",
    "ಕನ್ನಡ",
    "മലയാളം",
    "English"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundNavy,
      body: Stack(
        children: [
          Column(
            children: [
              const SizedBox(height: 60),

              // Language Grid with staggered AnimatedEntry
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Wrap(
                  spacing: 24,
                  runSpacing: 24,
                  alignment: WrapAlignment.center,
                  children: List.generate(languages.length, (i) {
                    // stagger each language by 60ms
                    return AnimatedEntry(
                      delay: Duration(milliseconds: 80 + (i * 60)),
                      offset: const Offset(0, 18),
                      child: Text(
                        languages[i],
                        style: AppStyles.subHeader.copyWith(
                          color: Colors.white.withOpacity(0.6),
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    );
                  }),
                ),
              ),

              const Spacer(),

              // Speech Bubble with Pop Animation (keeps existing pop behavior)
              ScaleTransition(
                scale: CurvedAnimation(
                  parent: _popController,
                  curve: Curves.elasticOut, // The "Pop" effect
                ),
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 20, right: 40),
                  child: CustomPaint(
                    painter: SpeechBubblePainter(),
                    child: Container(
                      width: 180,
                      height: 100,
                      alignment: Alignment.center,
                      child: AnimatedEntry(
                        // sub-element inside bubble (staggered small delay)
                        delay: const Duration(milliseconds: 120),
                        offset: const Offset(0, 6),
                        child: Text(
                          'Hi! Tap Continue',
                          style: AppStyles.body.copyWith(color: Colors.black87),
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 180),
            ],
          ),

          // Water & Boat Animation
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            height: 300,
            child: Stack(
              alignment: Alignment.bottomCenter,
              children: [
                // Back Wave
                const Positioned.fill(
                  child: WaveAnimation(
                    height: 140,
                    color: Color(0xFF1A2838),
                    speed: 5000,
                    offset: 0.0,
                  ),
                ),

                // Bobbing Boat
                AnimatedBuilder(
                  animation: _boatController,
                  builder: (context, child) {
                    return Positioned(
                      bottom: 60 + (_boatController.value * 20),
                      left: 40,
                      child: Transform.rotate(
                        angle: math.sin(_boatController.value * math.pi) * 0.05,
                        child: child!,
                      ),
                    );
                  },
                  child: SizedBox(
                    width: 160,
                    height: 160,
                    child: Image.asset(
                      'assets/images/boat_frog.png',
                      fit: BoxFit.contain,
                      errorBuilder: (c, o, s) => const Icon(Icons.sailing,
                          size: 100, color: Colors.brown),
                    ),
                  ),
                ),

                // Front Wave
                const Positioned.fill(
                  child: WaveAnimation(
                    height: 100,
                    color: Color(0xFF23364A),
                    speed: 3500,
                    offset: 3.0,
                  ),
                ),
              ],
            ),
          ),

          // Continue Button with entrance animation
          Positioned(
            bottom: 30,
            left: 20,
            right: 20,
            child: AnimatedEntry(
              delay: const Duration(milliseconds: 600),
              offset: const Offset(0, 24),
              child: SizedBox(
                height: 55,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.teal,
                    elevation: 5,
                    shadowColor: Colors.black45,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    "Continue",
                    style: AppStyles.buttonText
                        .copyWith(color: Colors.white, fontSize: 18),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class SpeechBubblePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFE0E0E0)
      ..style = PaintingStyle.fill;
    final path = Path();
    final r = 20.0;
    path.addRRect(RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, size.width, size.height), Radius.circular(r)));
    final tailPath = Path();
    tailPath.moveTo(size.width * 0.3, size.height);
    tailPath.lineTo(size.width * 0.2, size.height + 20);
    tailPath.lineTo(size.width * 0.45, size.height);
    tailPath.close();
    path.addPath(tailPath, Offset.zero);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
